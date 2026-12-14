"""Warehouse-shaped export schema (DESIGN §4, Q11)."""

from sqlalchemy import Enum, func, inspect, select
from sqlalchemy.orm import Session

from cam_testdata import db, warehouse
from cam_testdata.settings import get_settings
from dataset import build_dataset


def test_shape_mirrors_model_in_lowercase() -> None:
    pairs = warehouse.pairs()
    assert len(pairs) == len(db.registry_tables())
    for model, wh in pairs:
        assert wh.schema == get_settings().database.warehouse_schema
        assert wh.name == model.name.lower()
        assert [c.name for c in wh.columns] == [c.name.lower() for c in model.columns]
        assert [c.name for c in wh.primary_key] == [
            c.name.lower() for c in model.primary_key
        ]
        assert not wh.foreign_keys
        assert not [c for c in wh.columns if isinstance(c.type, Enum)]
    names = {wh.name for _, wh in pairs}
    assert {"study", "study_program", "demographics_race"} <= names
    assert "record_external_id" not in names


def test_populate_copies_every_row(session: Session) -> None:
    data = build_dataset()
    data.build.write(session)
    conn = session.connection()
    warehouse.populate(conn)

    schema = get_settings().database.warehouse_schema
    inspector = inspect(conn)
    assert sorted(inspector.get_table_names(schema=schema)) == sorted(
        t.name for t in warehouse.tables()
    )
    assert not [
        t
        for t in inspector.get_table_names(schema=schema)
        if inspector.get_foreign_keys(t, schema=schema)
    ]
    for model, wh in warehouse.pairs():
        count = select(func.count()).select_from
        assert (
            conn.execute(count(wh)).scalar_one()
            == conn.execute(count(model)).scalar_one()
        ), wh.name

    # native enum values (AccessPolicy.data_use_permission) arrive as their text
    model_ap = db.metadata().tables["AccessPolicy"]
    wh_ap = warehouse.metadata().tables[f"{schema}.accesspolicy"]
    key = data["ap"].access_policy_id
    expected = conn.execute(
        select(model_ap).where(model_ap.c.access_policy_id == key)
    ).one()
    got = conn.execute(select(wh_ap).where(wh_ap.c.access_policy_id == key)).one()
    assert isinstance(model_ap.c.data_use_permission.type, Enum)
    assert got.data_use_permission == expected.data_use_permission
    assert tuple(got) == tuple(expected)

    subject = warehouse.metadata().tables[f"{schema}.subject"]

    warehouse.populate(conn)  # rebuilds from scratch: no duplicates
    assert conn.execute(select(func.count()).select_from(subject)).scalar_one() == (
        conn.execute(
            select(func.count()).select_from(db.metadata().tables["Subject"])
        ).scalar_one()
    )
