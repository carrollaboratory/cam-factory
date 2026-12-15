"""Warehouse shape (DESIGN §4, Q11): the export schema the CSV and SQL come from.

The real warehouse is built by dbt from the-caddie's generated properties, so
it differs from the LinkML SQLAlchemy model we build in: lowercase table and
column names (`Study_study_id` -> `study_study_id`), enums stored as text, and
no foreign keys. car-utils' `warehouse_metadata` derives that shape from the
model (the same naming rule the-caddie uses). After a build passes validation,
`populate` copies every registry table into the warehouse schema with
`INSERT ... SELECT`, so the exported rows are exactly the validated rows.
"""

from functools import cache

from car_utils import warehouse_metadata, warehouse_name
from sqlalchemy import Connection, MetaData, Table, cast, insert, select, text

from cam_testdata import db
from cam_testdata.settings import Settings, get_settings


@cache
def _metadata(schema: str, excluded: tuple[str, ...]) -> MetaData:
    md: MetaData = warehouse_metadata(db.metadata(), schema=schema, exclude=excluded)
    return md


def metadata(settings: Settings | None = None) -> MetaData:
    settings = settings or get_settings()
    return _metadata(
        settings.database.warehouse_schema, tuple(sorted(settings.tables.exclude))
    )


def pairs(settings: Settings | None = None) -> list[tuple[Table, Table]]:
    """(model table, warehouse table) for every registry table, sorted by model name."""
    target = metadata(settings)
    return [
        (table, target.tables[f"{target.schema}.{warehouse_name(table.name)}"])
        for table in db.registry_tables(settings)
    ]


def tables(settings: Settings | None = None) -> list[Table]:
    """Warehouse tables, in the same order as the registry."""
    return [wh for _, wh in pairs(settings)]


def populate(conn: Connection, settings: Settings | None = None) -> None:
    """(Re)create the warehouse schema and copy every registry table into it.

    Runs in the caller's transaction. Columns line up by key (car-utils keeps
    the model's column keys); enum values are cast to text explicitly.
    """
    settings = settings or get_settings()
    schema = settings.database.warehouse_schema
    conn.execute(text(f'DROP SCHEMA IF EXISTS "{schema}" CASCADE'))
    conn.execute(text(f'CREATE SCHEMA "{schema}"'))
    metadata(settings).create_all(conn, tables=tables(settings))
    for source, target in pairs(settings):
        columns = [
            cast(source.c[col.key], col.type)
            if type(source.c[col.key].type) is not type(col.type)
            else source.c[col.key]
            for col in target.columns
        ]
        conn.execute(insert(target).from_select(list(target.columns), select(*columns)))
