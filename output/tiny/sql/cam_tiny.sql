--
-- PostgreSQL database dump
--

\restrict camtestdata

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.6 (Debian 18.6-1.pgdg13+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: cam; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA cam;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: accesspolicy; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.accesspolicy (
    access_policy_id text NOT NULL,
    data_use_accession text,
    data_use_permission text NOT NULL,
    disease_limitation_source_code text,
    disease_limitation_source_text text,
    disease_limitation_concept text,
    access_description text,
    website text
);


--
-- Name: accesspolicy_data_use_modifier; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.accesspolicy_data_use_modifier (
    accesspolicy_access_policy_id text CONSTRAINT accesspolicy_data_use_modif_accesspolicy_access_policy_not_null NOT NULL,
    data_use_modifier text NOT NULL
);


--
-- Name: activitydefinition; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.activitydefinition (
    activity_definition_id text NOT NULL,
    name text,
    description text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: activitydefinition_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.activitydefinition_external_id (
    activitydefinition_activity_definition_id text CONSTRAINT activitydefinition_external_activitydefinition_activit_not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: aliquot; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.aliquot (
    aliquot_id text NOT NULL,
    sample_id text NOT NULL,
    availability_status text,
    quantity_number double precision,
    quantity_unit text,
    concentration_number double precision,
    concentration_unit text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: aliquot_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.aliquot_external_id (
    aliquot_aliquot_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: assay; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.assay (
    assay_id text NOT NULL,
    assay_type text NOT NULL,
    assay_source text,
    activity_definition_id text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: assay_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.assay_external_id (
    assay_assay_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: assay_file_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.assay_file_id (
    assay_assay_id text NOT NULL,
    file_id_file_id text NOT NULL
);


--
-- Name: assay_sample_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.assay_sample_id (
    assay_assay_id text NOT NULL,
    sample_id_sample_id text NOT NULL
);


--
-- Name: assay_subject_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.assay_subject_id (
    assay_assay_id text NOT NULL,
    subject_id_subject_id text NOT NULL
);


--
-- Name: biospecimencollection; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.biospecimencollection (
    biospecimen_collection_id text NOT NULL,
    age_at_collection double precision,
    method text,
    site text,
    spatial_qualifier text,
    laterality text,
    encounter_id text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: biospecimencollection_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.biospecimencollection_external_id (
    biospecimencollection_biospecimen_collection_id text CONSTRAINT biospecimencollection_exter_biospecimencollection_bios_not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: concept; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.concept (
    concept_curie text NOT NULL,
    concept_id integer,
    vocabulary_prefix text,
    concept_code text NOT NULL,
    display text,
    definition text
);


--
-- Name: conceptrelationship; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.conceptrelationship (
    id integer NOT NULL,
    concept_curie text,
    target_concept_curie text,
    relationship_curie text
);


--
-- Name: dataset; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.dataset (
    dataset_id text NOT NULL,
    name text,
    description text,
    do_id text,
    data_collection_start text,
    data_collection_end text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: dataset_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.dataset_external_id (
    dataset_dataset_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: dataset_file_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.dataset_file_id (
    dataset_dataset_id text NOT NULL,
    file_id_file_id text NOT NULL
);


--
-- Name: dataset_publication; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.dataset_publication (
    dataset_dataset_id text NOT NULL,
    publication_id integer NOT NULL
);


--
-- Name: demographics; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.demographics (
    subject_id text NOT NULL,
    sex text NOT NULL,
    ethnicity text NOT NULL,
    age_at_last_vital_status integer,
    vital_status text,
    age_at_first_engagement integer,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: demographics_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.demographics_external_id (
    demographics_subject_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: demographics_race; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.demographics_race (
    demographics_subject_id text NOT NULL,
    race_concept_curie text NOT NULL
);


--
-- Name: deprecatedconcept; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.deprecatedconcept (
    id integer NOT NULL,
    concept_curie text,
    deprecation_type text,
    replacement_curie text
);


--
-- Name: doi; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.doi (
    do_id text NOT NULL,
    bibliographic_reference text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: doi_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.doi_external_id (
    doi_do_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: encounter; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.encounter (
    encounter_id text NOT NULL,
    subject_id text NOT NULL,
    encounter_definition_id text,
    age_at_event integer,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: encounter_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.encounter_external_id (
    encounter_encounter_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: encounterdefinition; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.encounterdefinition (
    encounter_definition_id text NOT NULL,
    name text,
    description text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: encounterdefinition_activity_definition_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.encounterdefinition_activity_definition_id (
    encounterdefinition_encounter_definition_id text CONSTRAINT encounterdefinition_activit_encounterdefinition_encoun_not_null NOT NULL,
    activity_definition_id_activity_definition_id text CONSTRAINT encounterdefinition_activit_activity_definition_id_act_not_null NOT NULL
);


--
-- Name: encounterdefinition_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.encounterdefinition_external_id (
    encounterdefinition_encounter_definition_id text CONSTRAINT encounterdefinition_externa_encounterdefinition_encoun_not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: family; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.family (
    family_id text NOT NULL,
    family_type text,
    family_description text,
    consanguinity text,
    family_study_focus text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: family_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.family_external_id (
    family_family_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: familymembership; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.familymembership (
    family_membership_id text NOT NULL,
    family_id text NOT NULL,
    subject_id text NOT NULL,
    family_role text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: familymembership_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.familymembership_external_id (
    familymembership_family_membership_id text CONSTRAINT familymembership_external_i_familymembership_family_me_not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: familyrelationship; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.familyrelationship (
    family_relationship_id text NOT NULL,
    family_member_id text NOT NULL,
    relation text NOT NULL,
    subject_id text NOT NULL,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: familyrelationship_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.familyrelationship_external_id (
    familyrelationship_family_relationship_id text CONSTRAINT familyrelationship_external_familyrelationship_family__not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: file; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.file (
    file_id text NOT NULL,
    file_content_access_policy_id text NOT NULL,
    filename text,
    file_extension text NOT NULL,
    data_category text,
    data_type text,
    format text,
    size integer,
    internal_uri text,
    release_uri text,
    drs_uri text,
    storage_class text,
    availability text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: file_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.file_external_id (
    file_file_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: file_hash; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.file_hash (
    file_file_id text NOT NULL,
    hash_id integer NOT NULL
);


--
-- Name: file_sample_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.file_sample_id (
    file_file_id text NOT NULL,
    sample_id_sample_id text NOT NULL
);


--
-- Name: file_subject_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.file_subject_id (
    file_file_id text NOT NULL,
    subject_id_subject_id text NOT NULL
);


--
-- Name: genomicsassay; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.genomicsassay (
    max_insert_size integer,
    mean_insert_size double precision,
    mean_depth double precision,
    mean_read_length integer,
    target_capture_kit text,
    library_name text,
    experiment_strategy text,
    is_paired_end boolean,
    platform text,
    instrument_model text,
    total_reads integer,
    is_adapter_trimmed boolean,
    adapter_sequencing text,
    quality_scale text,
    reference_genome text,
    workflow_type text,
    workflow_tool text,
    workflow_version text,
    workflow_endpoint text,
    flow_cell text,
    lane_number integer,
    sequencing_mode text,
    assay_id text NOT NULL,
    assay_type text NOT NULL,
    assay_source text,
    activity_definition_id text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: genomicsassay_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.genomicsassay_external_id (
    genomicsassay_assay_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: genomicsassay_file_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.genomicsassay_file_id (
    genomicsassay_assay_id text NOT NULL,
    file_id_file_id text NOT NULL
);


--
-- Name: genomicsassay_sample_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.genomicsassay_sample_id (
    genomicsassay_assay_id text NOT NULL,
    sample_id_sample_id text NOT NULL
);


--
-- Name: genomicsassay_subject_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.genomicsassay_subject_id (
    genomicsassay_assay_id text NOT NULL,
    subject_id_subject_id text NOT NULL
);


--
-- Name: hashdigest; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.hashdigest (
    id integer NOT NULL,
    hash_type text,
    hash_value text
);


--
-- Name: investigator; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.investigator (
    id integer NOT NULL,
    name text,
    institution text,
    investigator_title text,
    email text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: investigator_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.investigator_external_id (
    investigator_id integer NOT NULL,
    external_id text NOT NULL
);


--
-- Name: person; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.person (
    person_id text NOT NULL,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: person_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.person_external_id (
    person_person_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: person_subject_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.person_subject_id (
    person_person_id text NOT NULL,
    subject_id_subject_id text NOT NULL
);


--
-- Name: publication; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.publication (
    id integer NOT NULL,
    bibliographic_reference text,
    website text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: publication_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.publication_external_id (
    publication_id integer NOT NULL,
    external_id text NOT NULL
);


--
-- Name: sample; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sample (
    sample_id text NOT NULL,
    biospecimen_collection_id text,
    parent_sample_id text,
    sample_type text NOT NULL,
    subject_id text NOT NULL,
    availability_status text,
    quantity_number double precision,
    quantity_unit text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: sample_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sample_external_id (
    sample_sample_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: sample_processing; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sample_processing (
    sample_sample_id text NOT NULL,
    processing text NOT NULL
);


--
-- Name: sample_storage_method; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sample_storage_method (
    sample_sample_id text NOT NULL,
    storage_method text NOT NULL
);


--
-- Name: sequencingassay; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sequencingassay (
    library_name text,
    experiment_strategy text,
    is_paired_end boolean,
    platform text,
    instrument_model text,
    total_reads integer,
    is_adapter_trimmed boolean,
    adapter_sequencing text,
    quality_scale text,
    reference_genome text,
    workflow_type text,
    workflow_tool text,
    workflow_version text,
    workflow_endpoint text,
    flow_cell text,
    lane_number integer,
    sequencing_mode text,
    assay_id text NOT NULL,
    assay_type text NOT NULL,
    assay_source text,
    activity_definition_id text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: sequencingassay_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sequencingassay_external_id (
    sequencingassay_assay_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: sequencingassay_file_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sequencingassay_file_id (
    sequencingassay_assay_id text NOT NULL,
    file_id_file_id text NOT NULL
);


--
-- Name: sequencingassay_sample_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sequencingassay_sample_id (
    sequencingassay_assay_id text NOT NULL,
    sample_id_sample_id text NOT NULL
);


--
-- Name: sequencingassay_subject_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.sequencingassay_subject_id (
    sequencingassay_assay_id text NOT NULL,
    subject_id_subject_id text NOT NULL
);


--
-- Name: study; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.study (
    parent_study text,
    study_title text NOT NULL,
    study_code text NOT NULL,
    study_short_name text,
    study_description text NOT NULL,
    website text,
    acknowledgments text,
    citation_statement text,
    do_id text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: study_contact; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.study_contact (
    study_study_id text NOT NULL,
    contact_id integer NOT NULL
);


--
-- Name: study_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.study_external_id (
    study_study_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: study_funding_source; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.study_funding_source (
    study_study_id text NOT NULL,
    funding_source text NOT NULL
);


--
-- Name: study_principal_investigator; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.study_principal_investigator (
    study_study_id text NOT NULL,
    principal_investigator_id integer NOT NULL
);


--
-- Name: study_program; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.study_program (
    study_study_id text NOT NULL,
    program text NOT NULL
);


--
-- Name: study_publication; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.study_publication (
    study_study_id text NOT NULL,
    publication_id integer NOT NULL
);


--
-- Name: studymetadata; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.studymetadata (
    study_id text NOT NULL,
    selection_criteria text,
    vbr_id text,
    expected_number_of_participants integer NOT NULL,
    actual_number_of_participants integer NOT NULL,
    access_policy_id text NOT NULL
);


--
-- Name: studymetadata_clinical_data_source_type; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.studymetadata_clinical_data_source_type (
    studymetadata_study_id text CONSTRAINT studymetadata_clinical_data_sou_studymetadata_study_id_not_null NOT NULL,
    clinical_data_source_type text CONSTRAINT studymetadata_clinical_data__clinical_data_source_type_not_null NOT NULL
);


--
-- Name: studymetadata_data_category; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.studymetadata_data_category (
    studymetadata_study_id text NOT NULL,
    data_category_concept_curie text CONSTRAINT studymetadata_data_category_data_category_concept_curi_not_null NOT NULL
);


--
-- Name: studymetadata_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.studymetadata_external_id (
    studymetadata_study_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: studymetadata_participant_lifespan_stage; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.studymetadata_participant_lifespan_stage (
    studymetadata_study_id text CONSTRAINT studymetadata_participant_lifes_studymetadata_study_id_not_null NOT NULL,
    participant_lifespan_stage text CONSTRAINT studymetadata_participant_l_participant_lifespan_stage_not_null NOT NULL
);


--
-- Name: studymetadata_research_domain; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.studymetadata_research_domain (
    studymetadata_study_id text NOT NULL,
    research_domain_concept_curie text CONSTRAINT studymetadata_research_doma_research_domain_concept_cu_not_null NOT NULL
);


--
-- Name: studymetadata_study_design; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.studymetadata_study_design (
    studymetadata_study_id text NOT NULL,
    study_design_concept_curie text NOT NULL
);


--
-- Name: subject; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.subject (
    subject_id text NOT NULL,
    subject_type text NOT NULL,
    organism_type text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: subject_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.subject_external_id (
    subject_subject_id text NOT NULL,
    external_id text NOT NULL
);


--
-- Name: subjectassertion; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.subjectassertion (
    assertion_id text NOT NULL,
    subject_id text NOT NULL,
    encounter_id text,
    asserter_type text,
    assertion_source_type text,
    age_at_assertion integer,
    age_at_event integer,
    age_at_resolution integer,
    concept_source text,
    value_number double precision,
    value_source text,
    value_unit text,
    value_unit_source text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: subjectassertion_concept; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.subjectassertion_concept (
    subjectassertion_assertion_id text NOT NULL,
    concept_concept_curie text NOT NULL
);


--
-- Name: subjectassertion_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.subjectassertion_external_id (
    subjectassertion_assertion_id text CONSTRAINT subjectassertion_external_i_subjectassertion_assertion_not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: subjectassertion_value_concept; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.subjectassertion_value_concept (
    subjectassertion_assertion_id text CONSTRAINT subjectassertion_value_conc_subjectassertion_assertion_not_null NOT NULL,
    value_concept_concept_curie text CONSTRAINT subjectassertion_value_conc_value_concept_concept_curi_not_null NOT NULL
);


--
-- Name: synonym; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.synonym (
    id integer NOT NULL,
    concept_curie text,
    display text,
    display_type text,
    language text
);


--
-- Name: transcriptomicsassay; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.transcriptomicsassay (
    library_strand text,
    library_selection text,
    library_name text,
    experiment_strategy text,
    is_paired_end boolean,
    platform text,
    instrument_model text,
    total_reads integer,
    is_adapter_trimmed boolean,
    adapter_sequencing text,
    quality_scale text,
    reference_genome text,
    workflow_type text,
    workflow_tool text,
    workflow_version text,
    workflow_endpoint text,
    flow_cell text,
    lane_number integer,
    sequencing_mode text,
    assay_id text NOT NULL,
    assay_type text NOT NULL,
    assay_source text,
    activity_definition_id text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: transcriptomicsassay_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.transcriptomicsassay_external_id (
    transcriptomicsassay_assay_id text CONSTRAINT transcriptomicsassay_extern_transcriptomicsassay_assay_not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: transcriptomicsassay_file_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.transcriptomicsassay_file_id (
    transcriptomicsassay_assay_id text CONSTRAINT transcriptomicsassay_file_i_transcriptomicsassay_assay_not_null NOT NULL,
    file_id_file_id text NOT NULL
);


--
-- Name: transcriptomicsassay_sample_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.transcriptomicsassay_sample_id (
    transcriptomicsassay_assay_id text CONSTRAINT transcriptomicsassay_sample_transcriptomicsassay_assay_not_null NOT NULL,
    sample_id_sample_id text NOT NULL
);


--
-- Name: transcriptomicsassay_subject_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.transcriptomicsassay_subject_id (
    transcriptomicsassay_assay_id text CONSTRAINT transcriptomicsassay_subjec_transcriptomicsassay_assay_not_null NOT NULL,
    subject_id_subject_id text NOT NULL
);


--
-- Name: virtualbiorepository; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.virtualbiorepository (
    vbr_id text NOT NULL,
    name text,
    institution text,
    website text,
    vbr_readme text,
    access_policy_id text NOT NULL,
    study_id text NOT NULL
);


--
-- Name: virtualbiorepository_contact; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.virtualbiorepository_contact (
    virtualbiorepository_vbr_id text CONSTRAINT virtualbiorepository_contac_virtualbiorepository_vbr_i_not_null NOT NULL,
    contact_id integer NOT NULL
);


--
-- Name: virtualbiorepository_external_id; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.virtualbiorepository_external_id (
    virtualbiorepository_vbr_id text CONSTRAINT virtualbiorepository_extern_virtualbiorepository_vbr_i_not_null NOT NULL,
    external_id text NOT NULL
);


--
-- Name: vocabulary; Type: TABLE; Schema: cam; Owner: -
--

CREATE TABLE cam.vocabulary (
    vocabulary_prefix text NOT NULL,
    name text,
    vocabulary_uri text NOT NULL,
    vocabulary_id text,
    fhir_system text NOT NULL,
    description text,
    version text,
    vocabulary_source text
);


--
-- Data for Name: accesspolicy; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.accesspolicy (access_policy_id, data_use_accession, data_use_permission, disease_limitation_source_code, disease_limitation_source_text, disease_limitation_concept, access_description, website) FROM stdin;
co-ajdm9fyxxz	DBGAP:phs000000	DUO:0000007	DS-T21-IRB	Disease-specific research (trisomy 21), IRB approval required	MONDO:0008608	Use limited to studies of growth rate.	\N
co-puem3gdzaf	\N	DUO:0000042	\N	\N	\N	Data may be used for any research on anatine health.	\N
co-t869rg8xx6	\N	DUO:0000042	\N	\N	\N	Open to general research use; please credit the farm.	\N
\.


--
-- Data for Name: accesspolicy_data_use_modifier; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.accesspolicy_data_use_modifier (accesspolicy_access_policy_id, data_use_modifier) FROM stdin;
co-ajdm9fyxxz	DUO:0000021
co-t869rg8xx6	DUO:0000045
\.


--
-- Data for Name: activitydefinition; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) FROM stdin;
ad-9uamjmgmeq	Whole genome sequencing	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
ad-h4vzhilve0	Clinical assessment	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
ad-rcmx6wtmst	Blood draw	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: activitydefinition_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) FROM stdin;
ad-9uamjmgmeq	https://example.org/cam-testdata/tiny/ActivityDefinition/wgs
ad-h4vzhilve0	https://example.org/cam-testdata/tiny/ActivityDefinition/clinical-assessment
ad-rcmx6wtmst	https://example.org/cam-testdata/tiny/ActivityDefinition/blood-draw
\.


--
-- Data for Name: aliquot; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) FROM stdin;
alq-f18iqw2be0	bs-55cg5o8i0k	\N	0.1	ucum:ml	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
alq-fceeelww5m	bs-zkbwm6i1ez	snomedct:103328004	2	ucum:ml	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
alq-grqrv6jfp2	bs-x1o5ezuit1	\N	0.1	ucum:ml	52.5	ucum:ng/uL	co-ajdm9fyxxz	sd-7hwpqzc2yr
alq-nyzjx7514x	bs-x1o5ezuit1	\N	0.1	ucum:ml	48	ucum:ng/uL	co-ajdm9fyxxz	sd-7hwpqzc2yr
alq-qdsvqrfurt	bs-1zcz596f79	snomedct:103328004	2	ucum:ml	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
alq-tmb9u0qdvt	bs-dy45fxh8vr	\N	0.1	ucum:ml	61.2	ucum:ng/uL	co-ajdm9fyxxz	sd-7hwpqzc2yr
alq-w7hd0pnram	bs-9k9idinw9y	snomedct:103329007	2	ucum:ml	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: aliquot_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.aliquot_external_id (aliquot_aliquot_id, external_id) FROM stdin;
alq-f18iqw2be0	https://example.org/cam-testdata/tiny/Aliquot/trio1-father-dna-a1
alq-fceeelww5m	https://example.org/cam-testdata/tiny/Aliquot/trio1-mother-blood-a1
alq-grqrv6jfp2	https://example.org/cam-testdata/tiny/Aliquot/trio1-proband-dna-a1
alq-nyzjx7514x	https://example.org/cam-testdata/tiny/Aliquot/trio1-proband-dna-a2
alq-qdsvqrfurt	https://example.org/cam-testdata/tiny/Aliquot/trio1-proband-blood-a1
alq-tmb9u0qdvt	https://example.org/cam-testdata/tiny/Aliquot/trio1-mother-dna-a1
alq-w7hd0pnram	https://example.org/cam-testdata/tiny/Aliquot/trio1-father-blood-a1
\.


--
-- Data for Name: assay; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) FROM stdin;
di-amesoaj6zl	OBI:0002031	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: assay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_external_id (assay_assay_id, external_id) FROM stdin;
di-amesoaj6zl	https://example.org/cam-testdata/tiny/Assay/trio1-proband-snp-array
\.


--
-- Data for Name: assay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_file_id (assay_assay_id, file_id_file_id) FROM stdin;
\.


--
-- Data for Name: assay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_sample_id (assay_assay_id, sample_id_sample_id) FROM stdin;
di-amesoaj6zl	bs-x1o5ezuit1
\.


--
-- Data for Name: assay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_subject_id (assay_assay_id, subject_id_subject_id) FROM stdin;
di-amesoaj6zl	pt-0u4gl52nuc
\.


--
-- Data for Name: biospecimencollection; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) FROM stdin;
bsc-8bf58h4x9t	33.98	snomedct:82078001	\N	\N	\N	en-03iwm0w52x	co-ajdm9fyxxz	sd-7hwpqzc2yr
bsc-rbwuuy21ne	35.98	snomedct:82078001	\N	\N	\N	en-p0i0xr3d3b	co-ajdm9fyxxz	sd-7hwpqzc2yr
bsc-v721ubzcsj	5	snomedct:82078001	\N	\N	\N	en-wbpon00qtl	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: biospecimencollection_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) FROM stdin;
bsc-8bf58h4x9t	https://example.org/cam-testdata/tiny/BiospecimenCollection/trio1-mother-blood-draw
bsc-rbwuuy21ne	https://example.org/cam-testdata/tiny/BiospecimenCollection/trio1-father-blood-draw
bsc-v721ubzcsj	https://example.org/cam-testdata/tiny/BiospecimenCollection/trio1-proband-blood-draw
\.


--
-- Data for Name: concept; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) FROM stdin;
CAMO:0000005	\N	CAMO	0000005	Trio+	This family study includes at a minimum two parents of one affected child and at least one other child.
CAMO:0000010	\N	CAMO	0000010	Survey	Data obtained from a survey or questionnaire given to a participant or their representative.
CAMO:0000011	\N	CAMO	0000011	Research Assessment	Data obtained by research staff for the study.
CAMO:0000014	\N	CAMO	0000014	Electronic Health Record	Data obtained directly from an Electronic Health Record.
CAMO:0000017	\N	CAMO	0000017	Healthcare Asserted	Assertion documented by a healthcare system or provider.
CAMO:0000019	\N	CAMO	0000019	Participant Asserted	Assertion made by a study participant.
CAMO:0000024	\N	CAMO	0000024	Participant	Study participant with consent, assent, or waiver of consent.
CAMO:0000025	\N	CAMO	0000025	Non-Participant	An individual not directly participating in a study, eg, the subject of a reported family history.
CAMO:0000030	\N	CAMO	0000030	Circular Consensus Sequencing (CCS)	Multi-pass reads of libraries with shorter DNA inserts (10kb-30kb).
CDCREC:2054-5	\N	CDCREC	2054-5	Black or African American	\N
CDCREC:2106-3	\N	CDCREC	2106-3	White	\N
CDCREC:2135-2	\N	CDCREC	2135-2	Hispanic or Latino	\N
CDCREC:2186-5	\N	CDCREC	2186-5	Not Hispanic or Latino	\N
DUO:0000007	\N	DUO	0000007	disease specific research	This data use permission indicates that use is allowed provided it is related to the specified disease.
DUO:0000021	\N	DUO	0000021	ethics approval required	This data use modifier indicates that the requestor must provide documentation of local IRB/ERB approval.
DUO:0000042	\N	DUO	0000042	general research use	This data use permission indicates that use is allowed for general research use for any research purpose.
DUO:0000045	\N	DUO	0000045	not for profit organisation use only	This data use modifier indicates that use of the data is limited to not-for-profit organizations.
HP:0000821	\N	HP	0000821	Hypothyroidism	\N
HP:0001252	\N	HP	0001252	Hypotonia	\N
HP:0001629	\N	HP	0001629	Ventricular septal defect	\N
HP:0001631	\N	HP	0001631	Atrial septal defect	\N
HP:0006695	\N	HP	0006695	Atrioventricular canal defect	\N
HP:0012834	\N	HP	0012834	Right	Being located on the right side of the body.
HP:0012835	\N	HP	0012835	Left	Being located on the left side of the body.
HP:0030148	\N	HP	0030148	Heart murmur	\N
KIN:007	\N	KIN	007	isBiologicalSiblingOf	A relation between two people that have one or both biological parents in common.
KIN:008	\N	KIN	008	isFullsiblingOf	A relation between two people that have both biological parents in common.
KIN:009	\N	KIN	009	isMultipleBirthSiblingOf	A relation between two people born at the same birth.
KIN:012	\N	KIN	012	isHalfSiblingOf	A relation between two people that have a single biological parent in common.
KIN:013	\N	KIN	013	isParentalSiblingOf	A relation that indicates that a person is the sibling of a parent of another person.
KIN:014	\N	KIN	014	isCousinOf	A relation between a person and a child of that person's uncle or aunt.
KIN:017	\N	KIN	017	isGrandparentOf	A relation between a person and a child of that person's child.
KIN:024	\N	KIN	024	isSiblingFigureOf	A relation between two people that has all or some of the characteristics of a sibling relationship.
KIN:025	\N	KIN	025	isStepSiblingOf	A relation between children born of two different families who have been joined by marriage, defacto or otherwise, of at least one of their respective parents.
KIN:027	\N	KIN	027	isBiologicalMotherOf	A relation that indicates that a person is the biological mother of another person.
KIN:028	\N	KIN	028	isBiologicalFatherOf	A relation that indicates that a person is the biological father of another person.
KIN:032	\N	KIN	032	isBiologicalChildOf	A relation that indicates that a person is the biological child of another person.
KIN:036	\N	KIN	036	isGrandchildOf	A relation between a person and a parent of that person's parent.
MONDO:0002070	\N	MONDO	0002070	ventricular septal defect	\N
MONDO:0008608	\N	MONDO	0008608	Down syndrome	\N
MS:1000568	\N	MS	1000568	MD5	MD5 (Message-Digest algorithm 5) is a (now deprecated) cryptographic hash function with a 128-bit hash value used to check the integrity of files.
MS:1000569	\N	MS	1000569	SHA-1	SHA-1 (Secure Hash Algorithm-1) is a cryptographic hash function designed by the National Security Agency (NSA). It is also used to verify file integrity. Since 2011 it has been deprecated by the NIST as a U. S. government standard.
NCBITaxon:9606	\N	NCBITaxon	9606	Homo sapiens	\N
NCIT:C101294	\N	NCIT	C101294	Whole Genome Sequencing	A procedure that can determine the DNA sequence for nearly the entire genome of an individual.
NCIT:C146817	\N	NCIT	C146817	Illumina Sequencing	Illumina Sequencing
NCIT:C146819	\N	NCIT	C146819	SMRT Sequencing	SMRT Sequencing
NCIT:C150428	\N	NCIT	C150428	First-strand Library Sequencing	Directional sequencing, where the first read (or the only read in case of single end reads) is from the complement strand.
NCIT:C163988	\N	NCIT	C163988	Poly-A Enriched Genomic Library	A genomic library where the sample has been subjected to enrichment via binding to immobilized poly-T oligonucleotides, which will preferentially isolate polyadenylated (poly-A) RNAs.
NCIT:C192768	\N	NCIT	C192768	RNA Sequence Analysis	The determination of the sequence of purines and pyrimidines in a sample containing ribonucleic acid (RNA).
NCIT:C199314	\N	NCIT	C199314	Adulthood	A time period in the human lifespan when full physical and intellectual maturity have been attained, which generally follows adolescence.
NCIT:C89345	\N	NCIT	C89345	Childhood	A time period that begins at the beginning of the human embryonic stage and continues until the end of adolescence.
OBI:0000257	\N	OBI	0000257	DNA extraction	A DNA extraction is a nucleic acid extraction where the desired output material is DNA.
OBI:0000626	\N	OBI	0000626	DNA sequencing assay	A sequencing assay which determines information on the sequence of a DNA molecule.
OBI:0000819	\N	OBI	0000819	anticoagulant tube storage of blood specimen	Storage of a blood specimen in a tube with anticoagulant
OBI:0000915	\N	OBI	0000915	freezing storage	A storage process in temperature that maintenance the frozen status of the stored entities.
OBI:0001051	\N	OBI	0001051	DNA extract	The output of an extraction process in which DNA molecules are purified in order to exclude DNA from organellas.
OBI:0002031	\N	OBI	0002031	genotyping by SNP array assay	A genotyping by array assay that uses SNP array technology.
OBI:0002117	\N	OBI	0002117	whole genome sequencing assay	A DNA sequencing assay that intends to provide information about the sequence of an entire genome of an organism.
OBI:0002129	\N	OBI	0002129	Illumina HiSeq X Ten	A DNA sequencer that consists of a set of 10 HiSeq X Sequencing Systems.
OBI:0003090	\N	OBI	0003090	bulk RNA-seq assay	A transcription profiling by RNA sequencing assay in which the sample that is sequenced is derived from a collection of cells, such as a tissue sample or entire cell culture, and therefore provides results representative of the aggregate of sample cells.
UBERON:0000178	\N	UBERON	0000178	blood	A fluid that is composed of blood plasma and erythrocytes.
edam:data_0863	\N	edam	data_0863	Sequence alignment	Alignment of multiple molecular sequences.
edam:data_3498	\N	edam	data_3498	Sequence variations	Data on gene sequence variations resulting large-scale genotyping and DNA sequencing projects.
edam:format_3016	\N	edam	format_3016	VCF	Variant Call Format (VCF) is tabular format for storing genomic sequence variations.
edam:format_3462	\N	edam	format_3462	CRAM	Reference-based compression of alignment format.
edam:format_3475	\N	edam	format_3475	TSV	Tabular data represented as tab-separated values in a text file.
edam:topic_0199	\N	edam	topic_0199	Genetic variation	Stable, naturally occurring mutations in a nucleotide sequence including alleles, naturally occurring mutations such as single base nucleotide substitutions, deletions and insertions, RFLPs and other polymorphisms.
edam:topic_0625	\N	edam	topic_0625	Genotype and phenotype	The study of genetic constitution of a living entity, such as an individual, and organism, a cell and so on, typically with respect to a particular observable phenotypic traits, or resources concerning such traits, which might be an aspect of biochemistry, physiology, morphology, anatomy, development and so on.
edam:topic_2885	\N	edam	topic_2885	DNA polymorphism	DNA polymorphism.
edam:topic_3168	\N	edam	topic_3168	Sequencing	The determination of complete (typically nucleotide) sequences, including those of genomes (full genome sequencing, de novo sequencing and resequencing), amplicons and transcriptomes.
edam:topic_3170	\N	edam	topic_3170	RNA-Seq	A topic concerning high-throughput sequencing of cDNA to measure the RNA content (transcriptome) of a sample, for example, to investigate how different alleles of a gene are expressed, detect post-transcriptional mutations or identify gene fusions.
edam:topic_3173	\N	edam	topic_3173	Epigenomics	The study of the epigenetic modifications of a whole cell, tissue, organism etc.
edam:topic_3673	\N	edam	topic_3673	Whole genome sequencing	Laboratory technique to sequence the complete DNA sequence of an organism's genome at a single time.
loinc:29463-7	\N	loinc	29463-7	Body Weight	\N
loinc:39156-5	\N	loinc	39156-5	Body Mass Index	\N
loinc:8302-2	\N	loinc	8302-2	Body Height	\N
loinc:LA26806-2	\N	loinc	LA26806-2	GRCh38	\N
mesh:D001520	\N	mesh	D001520	Behavior and Behavior Mechanisms	\N
mesh:D003430	\N	mesh	D003430	Cross-Sectional Studies	Studies in which the presence or absence of disease or other health-related variables are determined in each member of the study population or in a representative sample at one particular time. This contrasts with LONGITUDINAL STUDIES which are followed over a period of time.
mesh:D006330	\N	mesh	D006330	Congenital Heart Defects	\N
mesh:D007154	\N	mesh	D007154	Immune System Diseases	\N
mesh:D008137	\N	mesh	D008137	Longitudinal Studies	Studies in which variables relating to an individual or group of individuals are assessed over a period of time.
mesh:D013568	\N	mesh	D013568	All Co-occurring Conditions	\N
mesh:D015331	\N	mesh	D015331	Cohort Studies	Studies in which subsets of a defined population are identified. These groups may or may not be exposed to factors hypothesized to influence the probability of the occurrence of a particular disease or other outcome. Cohorts are defined populations which, as a whole, are followed in an attempt to determine distinguishing subgroup characteristics.
mesh:D016022	\N	mesh	D016022	Case-Control Studies	Comparisons that start with the identification of persons with the disease or outcome of interest and a control (comparison, referent) group without the disease or outcome of interest. The relationship of an attribute is examined by comparing both groups with regard to the frequency or levels of outcome over time.
snomedct:103328004	\N	snomedct	103328004	Available	The item is available to users, authorization/request permitting.
snomedct:103329007	\N	snomedct	103329007	Unavailable	The item is not available to users.
snomedct:24028007	\N	snomedct	24028007	Right	\N
snomedct:248152002	\N	snomedct	248152002	Female	\N
snomedct:248153007	\N	snomedct	248153007	Male	\N
snomedct:261665006	\N	snomedct	261665006	Unknown	\N
snomedct:410515003	\N	snomedct	410515003	Known present	\N
snomedct:410516002	\N	snomedct	410516002	Known absent	\N
snomedct:419099009	\N	snomedct	419099009	Dead	\N
snomedct:438949009	\N	snomedct	438949009	Alive	\N
snomedct:72705000	\N	snomedct	72705000	Mother	\N
snomedct:7771000	\N	snomedct	7771000	Left	\N
snomedct:82078001	\N	snomedct	82078001	Collection of blood specimen for laboratory	\N
snomedct:85900004	\N	snomedct	85900004	Proband	\N
ucum:cm	\N	ucum	cm	cm	\N
ucum:kg	\N	ucum	kg	Kilograms	\N
ucum:kg/m2	\N	ucum	kg/m2	kg/m2	\N
ucum:ml	\N	ucum	ml	ml	\N
ucum:ng/uL	\N	ucum	ng/uL	nanogram per microliter	\N
\.


--
-- Data for Name: conceptrelationship; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.conceptrelationship (id, concept_curie, target_concept_curie, relationship_curie) FROM stdin;
\.


--
-- Data for Name: dataset; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.dataset (dataset_id, name, description, do_id, data_collection_start, data_collection_end, access_policy_id, study_id) FROM stdin;
ls-h7rc1m2nvw	M00M00 release 1	\N	https://doi.org/10.5072/cam-testdata.bc5dx08a	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: dataset_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.dataset_external_id (dataset_dataset_id, external_id) FROM stdin;
ls-h7rc1m2nvw	https://example.org/cam-testdata/tiny/Dataset/s1-release-1
\.


--
-- Data for Name: dataset_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.dataset_file_id (dataset_dataset_id, file_id_file_id) FROM stdin;
ls-h7rc1m2nvw	dr-88uhd8kdda
ls-h7rc1m2nvw	dr-8racu3r89t
ls-h7rc1m2nvw	dr-bpfgefc86h
ls-h7rc1m2nvw	dr-mabd0lfbmq
ls-h7rc1m2nvw	dr-njl7vp2sz9
\.


--
-- Data for Name: dataset_publication; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.dataset_publication (dataset_dataset_id, publication_id) FROM stdin;
ls-h7rc1m2nvw	1445226289
\.


--
-- Data for Name: demographics; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) FROM stdin;
pt-0u4gl52nuc	snomedct:248152002	CDCREC:2186-5	2190	snomedct:438949009	1826	co-ajdm9fyxxz	sd-7hwpqzc2yr
pt-lahn13sl6m	snomedct:261665006	CDCREC:2135-2	25550	snomedct:419099009	\N	co-t869rg8xx6	sd-upp74psk4k
pt-nlpxyndlla	snomedct:248152002	CDCREC:2186-5	\N	\N	12410	co-ajdm9fyxxz	sd-7hwpqzc2yr
pt-r4rv0bzkwc	snomedct:248153007	snomedct:261665006	\N	\N	13140	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: demographics_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.demographics_external_id (demographics_subject_id, external_id) FROM stdin;
pt-0u4gl52nuc	https://example.org/cam-testdata/tiny/Demographics/trio1-proband
pt-lahn13sl6m	https://example.org/cam-testdata/tiny/Demographics/s2-p1
pt-nlpxyndlla	https://example.org/cam-testdata/tiny/Demographics/trio1-mother
pt-r4rv0bzkwc	https://example.org/cam-testdata/tiny/Demographics/trio1-father
\.


--
-- Data for Name: demographics_race; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.demographics_race (demographics_subject_id, race_concept_curie) FROM stdin;
pt-0u4gl52nuc	CDCREC:2054-5
pt-0u4gl52nuc	CDCREC:2106-3
pt-lahn13sl6m	snomedct:261665006
pt-nlpxyndlla	CDCREC:2106-3
pt-r4rv0bzkwc	CDCREC:2054-5
\.


--
-- Data for Name: deprecatedconcept; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.deprecatedconcept (id, concept_curie, deprecation_type, replacement_curie) FROM stdin;
\.


--
-- Data for Name: doi; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.doi (do_id, bibliographic_reference, access_policy_id, study_id) FROM stdin;
https://doi.org/10.5072/cam-testdata.bc5dx08a	Hum D, Oink W, Oink K. Early development in ducks changes with age. Ann Hayloft Genet. 2017;4(7):212-217.	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: doi_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.doi_external_id (doi_do_id, external_id) FROM stdin;
https://doi.org/10.5072/cam-testdata.bc5dx08a	https://example.org/cam-testdata/tiny/DOI/s1-doi
\.


--
-- Data for Name: encounter; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) FROM stdin;
en-03iwm0w52x	pt-nlpxyndlla	pd-n6cib0z6yi	12410	co-ajdm9fyxxz	sd-7hwpqzc2yr
en-5qdf0jtojy	pt-lahn13sl6m	\N	25000	co-t869rg8xx6	sd-upp74psk4k
en-doxuilm0y1	pt-0u4gl52nuc	pd-crs8941hkh	2190	co-ajdm9fyxxz	sd-7hwpqzc2yr
en-p0i0xr3d3b	pt-r4rv0bzkwc	pd-n6cib0z6yi	13140	co-ajdm9fyxxz	sd-7hwpqzc2yr
en-wbpon00qtl	pt-0u4gl52nuc	pd-n6cib0z6yi	1826	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: encounter_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounter_external_id (encounter_encounter_id, external_id) FROM stdin;
en-03iwm0w52x	https://example.org/cam-testdata/tiny/Encounter/trio1-mother-baseline
en-5qdf0jtojy	https://example.org/cam-testdata/tiny/Encounter/s2-p1-visit
en-doxuilm0y1	https://example.org/cam-testdata/tiny/Encounter/trio1-proband-follow-up
en-p0i0xr3d3b	https://example.org/cam-testdata/tiny/Encounter/trio1-father-baseline
en-wbpon00qtl	https://example.org/cam-testdata/tiny/Encounter/trio1-proband-baseline
\.


--
-- Data for Name: encounterdefinition; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounterdefinition (encounter_definition_id, name, description, access_policy_id, study_id) FROM stdin;
pd-crs8941hkh	Follow-up visit	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
pd-n6cib0z6yi	Baseline visit	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: encounterdefinition_activity_definition_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) FROM stdin;
pd-crs8941hkh	ad-h4vzhilve0
pd-n6cib0z6yi	ad-h4vzhilve0
pd-n6cib0z6yi	ad-rcmx6wtmst
\.


--
-- Data for Name: encounterdefinition_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounterdefinition_external_id (encounterdefinition_encounter_definition_id, external_id) FROM stdin;
pd-crs8941hkh	https://example.org/cam-testdata/tiny/EncounterDefinition/follow-up
pd-n6cib0z6yi	https://example.org/cam-testdata/tiny/EncounterDefinition/baseline
\.


--
-- Data for Name: family; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) FROM stdin;
gr-gm96zwr6qd	CAMO:0000005	\N	snomedct:410516002	MONDO:0008608	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: family_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.family_external_id (family_family_id, external_id) FROM stdin;
gr-gm96zwr6qd	https://example.org/cam-testdata/tiny/Family/trio1
\.


--
-- Data for Name: familymembership; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) FROM stdin;
fmb-e6elokv6qd	gr-gm96zwr6qd	pt-r4rv0bzkwc	KIN:028	co-ajdm9fyxxz	sd-7hwpqzc2yr
fmb-uctgvkptt8	gr-gm96zwr6qd	pt-0u4gl52nuc	snomedct:85900004	co-ajdm9fyxxz	sd-7hwpqzc2yr
fmb-v0q32cilqq	gr-gm96zwr6qd	pt-at6m2ta7nf	KIN:007	co-ajdm9fyxxz	sd-7hwpqzc2yr
fmb-w5q92avw3s	gr-gm96zwr6qd	pt-nlpxyndlla	KIN:027	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: familymembership_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familymembership_external_id (familymembership_family_membership_id, external_id) FROM stdin;
fmb-e6elokv6qd	https://example.org/cam-testdata/tiny/FamilyMembership/trio1-father
fmb-uctgvkptt8	https://example.org/cam-testdata/tiny/FamilyMembership/trio1-proband
fmb-v0q32cilqq	https://example.org/cam-testdata/tiny/FamilyMembership/trio1-sibling
fmb-w5q92avw3s	https://example.org/cam-testdata/tiny/FamilyMembership/trio1-mother
\.


--
-- Data for Name: familyrelationship; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) FROM stdin;
fm-7n5m7c64u3	pt-at6m2ta7nf	KIN:007	pt-0u4gl52nuc	co-ajdm9fyxxz	sd-7hwpqzc2yr
fm-jqonemtrwc	pt-nlpxyndlla	KIN:027	pt-0u4gl52nuc	co-ajdm9fyxxz	sd-7hwpqzc2yr
fm-m9v33c0t9z	pt-r4rv0bzkwc	KIN:028	pt-0u4gl52nuc	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: familyrelationship_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) FROM stdin;
fm-7n5m7c64u3	https://example.org/cam-testdata/tiny/FamilyRelationship/sibling-of-proband
fm-jqonemtrwc	https://example.org/cam-testdata/tiny/FamilyRelationship/mother-of-proband
fm-m9v33c0t9z	https://example.org/cam-testdata/tiny/FamilyRelationship/father-of-proband
\.


--
-- Data for Name: file; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) FROM stdin;
dr-88uhd8kdda	co-ajdm9fyxxz	TRIO1.joint.vcf.gz	.vcf.gz	edam:topic_0199	edam:data_3498	edam:format_3016	362905217	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
dr-8racu3r89t	co-ajdm9fyxxz	TRIO1-M.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	2074521186	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
dr-bpfgefc86h	co-ajdm9fyxxz	TRIO1-F.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	924768134	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
dr-mabd0lfbmq	co-ajdm9fyxxz	TRIO1-P.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	149975627	\N	\N	\N	\N	snomedct:103328004	co-ajdm9fyxxz	sd-7hwpqzc2yr
dr-njl7vp2sz9	co-ajdm9fyxxz	TRIO1.clinical.tsv	.tsv	edam:topic_0625	\N	edam:format_3475	618663582	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: file_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_external_id (file_file_id, external_id) FROM stdin;
dr-88uhd8kdda	https://example.org/cam-testdata/tiny/File/trio1-joint-vcf
dr-8racu3r89t	https://example.org/cam-testdata/tiny/File/trio1-mother-cram
dr-bpfgefc86h	https://example.org/cam-testdata/tiny/File/trio1-father-cram
dr-mabd0lfbmq	https://example.org/cam-testdata/tiny/File/trio1-proband-cram
dr-njl7vp2sz9	https://example.org/cam-testdata/tiny/File/trio1-clinical-tsv
\.


--
-- Data for Name: file_hash; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_hash (file_file_id, hash_id) FROM stdin;
dr-88uhd8kdda	859858000
dr-8racu3r89t	185892121
dr-bpfgefc86h	1301407259
dr-mabd0lfbmq	752654469
dr-mabd0lfbmq	94578652
dr-njl7vp2sz9	2065724274
\.


--
-- Data for Name: file_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_sample_id (file_file_id, sample_id_sample_id) FROM stdin;
dr-88uhd8kdda	bs-55cg5o8i0k
dr-88uhd8kdda	bs-dy45fxh8vr
dr-88uhd8kdda	bs-x1o5ezuit1
dr-8racu3r89t	bs-dy45fxh8vr
dr-bpfgefc86h	bs-55cg5o8i0k
dr-mabd0lfbmq	bs-x1o5ezuit1
\.


--
-- Data for Name: file_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_subject_id (file_file_id, subject_id_subject_id) FROM stdin;
dr-88uhd8kdda	pt-0u4gl52nuc
dr-88uhd8kdda	pt-nlpxyndlla
dr-88uhd8kdda	pt-r4rv0bzkwc
dr-8racu3r89t	pt-nlpxyndlla
dr-bpfgefc86h	pt-r4rv0bzkwc
dr-mabd0lfbmq	pt-0u4gl52nuc
dr-njl7vp2sz9	pt-0u4gl52nuc
dr-njl7vp2sz9	pt-nlpxyndlla
dr-njl7vp2sz9	pt-r4rv0bzkwc
\.


--
-- Data for Name: genomicsassay; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) FROM stdin;
1098	384.9	44.32	150	\N	LIB-TRIO1-MOTHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	596653993	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	\N	\N	\N	di-891qkzc59i	OBI:0002117	\N	ad-9uamjmgmeq	co-ajdm9fyxxz	sd-7hwpqzc2yr
1097	407.2	34.01	150	\N	LIB-TRIO1-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	530610896	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	\N	\N	\N	di-itp7fw71qy	OBI:0002117	\N	ad-9uamjmgmeq	co-ajdm9fyxxz	sd-7hwpqzc2yr
1165	437.8	32.6	150	\N	LIB-TRIO1-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	706707032	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HCLW3DSXY	2	\N	di-ymmoyu5ukx	OBI:0002117	\N	ad-9uamjmgmeq	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: genomicsassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) FROM stdin;
di-891qkzc59i	https://example.org/cam-testdata/tiny/GenomicsAssay/trio1-mother-wgs
di-itp7fw71qy	https://example.org/cam-testdata/tiny/GenomicsAssay/trio1-proband-wgs
di-ymmoyu5ukx	https://example.org/cam-testdata/tiny/GenomicsAssay/trio1-father-wgs
\.


--
-- Data for Name: genomicsassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) FROM stdin;
di-891qkzc59i	dr-8racu3r89t
di-itp7fw71qy	dr-mabd0lfbmq
di-ymmoyu5ukx	dr-bpfgefc86h
\.


--
-- Data for Name: genomicsassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) FROM stdin;
di-891qkzc59i	bs-dy45fxh8vr
di-itp7fw71qy	bs-x1o5ezuit1
di-ymmoyu5ukx	bs-55cg5o8i0k
\.


--
-- Data for Name: genomicsassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) FROM stdin;
di-891qkzc59i	pt-nlpxyndlla
di-itp7fw71qy	pt-0u4gl52nuc
di-ymmoyu5ukx	pt-r4rv0bzkwc
\.


--
-- Data for Name: hashdigest; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.hashdigest (id, hash_type, hash_value) FROM stdin;
1301407259	MS:1000568	51e255e86f0d56cb3239cb8c439df409
185892121	MS:1000568	144e5d3e9bb36a31447bdc75f06cb788
2065724274	MS:1000568	2d8121f30d249b5ef8f7cfece6131d9d
752654469	MS:1000569	4c07873ebc37f29c366a63b288c386f8c2b780d1
859858000	MS:1000568	0ac96d1b3e18024fe2f36ce17807c80a
94578652	MS:1000568	1f5c7ef9879fd88fe66b79a340dedfc5
\.


--
-- Data for Name: investigator; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.investigator (id, name, institution, investigator_title, email, access_policy_id, study_id) FROM stdin;
184571446	Austin Bowen	Pasture Point Center for Galline Genomics	Study Coordinator	austin.bowen@example.org	co-ajdm9fyxxz	sd-7hwpqzc2yr
1874742071	Nancy Ewing	Sunny Acres School of Barnyard Sciences	Principal Investigator	nancy.ewing@example.org	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: investigator_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.investigator_external_id (investigator_id, external_id) FROM stdin;
184571446	https://example.org/cam-testdata/tiny/Investigator/s1-contact
1874742071	https://example.org/cam-testdata/tiny/Investigator/s1-pi
\.


--
-- Data for Name: person; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.person (person_id, access_policy_id, study_id) FROM stdin;
pn-qhhalhdrfd	co-puem3gdzaf	sd-8kurbmb04j
\.


--
-- Data for Name: person_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.person_external_id (person_person_id, external_id) FROM stdin;
pn-qhhalhdrfd	https://example.org/cam-testdata/tiny/Person/trio1-proband
\.


--
-- Data for Name: person_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.person_subject_id (person_person_id, subject_id_subject_id) FROM stdin;
pn-qhhalhdrfd	pt-0u4gl52nuc
\.


--
-- Data for Name: publication; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.publication (id, bibliographic_reference, website, access_policy_id, study_id) FROM stdin;
1445226289	Quack F, Meow N, Meow E, Meow A. Social behavior in goats is mostly unremarkable. Ann Hayloft Genet. 2017;24(12):283-289.	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: publication_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.publication_external_id (publication_id, external_id) FROM stdin;
1445226289	https://example.org/cam-testdata/tiny/Publication/s1-pub1
\.


--
-- Data for Name: sample; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) FROM stdin;
bs-1zcz596f79	bsc-v721ubzcsj	\N	UBERON:0000178	pt-0u4gl52nuc	snomedct:103328004	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
bs-9k9idinw9y	bsc-rbwuuy21ne	\N	UBERON:0000178	pt-r4rv0bzkwc	snomedct:103328004	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
bs-55cg5o8i0k	bsc-rbwuuy21ne	bs-9k9idinw9y	OBI:0001051	pt-r4rv0bzkwc	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
bs-zkbwm6i1ez	bsc-8bf58h4x9t	\N	UBERON:0000178	pt-nlpxyndlla	snomedct:103328004	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
bs-dy45fxh8vr	bsc-8bf58h4x9t	bs-zkbwm6i1ez	OBI:0001051	pt-nlpxyndlla	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
bs-x1o5ezuit1	bsc-v721ubzcsj	bs-1zcz596f79	OBI:0001051	pt-0u4gl52nuc	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: sample_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample_external_id (sample_sample_id, external_id) FROM stdin;
bs-1zcz596f79	https://example.org/cam-testdata/tiny/Sample/trio1-proband-blood
bs-55cg5o8i0k	https://example.org/cam-testdata/tiny/Sample/trio1-father-dna
bs-9k9idinw9y	https://example.org/cam-testdata/tiny/Sample/trio1-father-blood
bs-dy45fxh8vr	https://example.org/cam-testdata/tiny/Sample/trio1-mother-dna
bs-x1o5ezuit1	https://example.org/cam-testdata/tiny/Sample/trio1-proband-dna
bs-zkbwm6i1ez	https://example.org/cam-testdata/tiny/Sample/trio1-mother-blood
\.


--
-- Data for Name: sample_processing; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample_processing (sample_sample_id, processing) FROM stdin;
bs-55cg5o8i0k	OBI:0000257
bs-dy45fxh8vr	OBI:0000257
bs-x1o5ezuit1	OBI:0000257
\.


--
-- Data for Name: sample_storage_method; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample_storage_method (sample_sample_id, storage_method) FROM stdin;
bs-1zcz596f79	OBI:0000819
bs-x1o5ezuit1	OBI:0000915
\.


--
-- Data for Name: sequencingassay; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay (library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) FROM stdin;
LIB-TRIO1-MOTHER-HIFI	\N	f	NCIT:C146819	\N	4500000	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	\N	\N	CAMO:0000030	di-dx75tcacyi	OBI:0000626	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: sequencingassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_external_id (sequencingassay_assay_id, external_id) FROM stdin;
di-dx75tcacyi	https://example.org/cam-testdata/tiny/SequencingAssay/trio1-mother-hifi
\.


--
-- Data for Name: sequencingassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_file_id (sequencingassay_assay_id, file_id_file_id) FROM stdin;
\.


--
-- Data for Name: sequencingassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_sample_id (sequencingassay_assay_id, sample_id_sample_id) FROM stdin;
di-dx75tcacyi	bs-dy45fxh8vr
\.


--
-- Data for Name: sequencingassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_subject_id (sequencingassay_assay_id, subject_id_subject_id) FROM stdin;
di-dx75tcacyi	pt-nlpxyndlla
\.


--
-- Data for Name: study; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study (parent_study, study_title, study_code, study_short_name, study_description, website, acknowledgments, citation_statement, do_id, access_policy_id, study_id) FROM stdin;
\N	Old MacDonald's Farm	FARM	\N	Umbrella record for Person links across the farm's studies. Holds no subjects of its own.	\N	\N	\N	\N	co-puem3gdzaf	sd-8kurbmb04j
sd-7hwpqzc2yr	Tiny Follow-on Study	TINY-S2	\N	Minimal child study of S1 with one open-access participant.	\N	\N	\N	\N	co-t869rg8xx6	sd-upp74psk4k
\N	Madamoiselle Moo's Marvelous Research Study	M00M00	M00M00 Study	Synthetic trio study used to exercise every CAM table and FHIR mapping path. All people and data are fictional.	\N	\N	\N	https://doi.org/10.5072/cam-testdata.bc5dx08a	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: study_contact; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_contact (study_study_id, contact_id) FROM stdin;
sd-7hwpqzc2yr	184571446
sd-8kurbmb04j	184571446
sd-upp74psk4k	184571446
\.


--
-- Data for Name: study_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_external_id (study_study_id, external_id) FROM stdin;
sd-7hwpqzc2yr	https://studies.cows-come-home.gov/cud?id=M00M00-01
sd-7hwpqzc2yr	https://www.ncbi.nlm.nih.gov/projects/gap/cgi-bin/study.cgi?study_id=phs000000
sd-8kurbmb04j	https://example.org/cam-testdata/tiny/Study/farm
sd-upp74psk4k	https://example.org/cam-testdata/tiny/Study/s2
\.


--
-- Data for Name: study_funding_source; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_funding_source (study_study_id, funding_source) FROM stdin;
sd-7hwpqzc2yr	Fictional Foundation for Test Data
\.


--
-- Data for Name: study_principal_investigator; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_principal_investigator (study_study_id, principal_investigator_id) FROM stdin;
sd-7hwpqzc2yr	1874742071
sd-8kurbmb04j	1874742071
sd-upp74psk4k	1874742071
\.


--
-- Data for Name: study_program; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_program (study_study_id, program) FROM stdin;
sd-7hwpqzc2yr	https://www.nih.gov/include-project
sd-8kurbmb04j	https://www.nih.gov/include-project
sd-upp74psk4k	https://www.nih.gov/include-project
\.


--
-- Data for Name: study_publication; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_publication (study_study_id, publication_id) FROM stdin;
sd-7hwpqzc2yr	1445226289
\.


--
-- Data for Name: studymetadata; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata (study_id, selection_criteria, vbr_id, expected_number_of_participants, actual_number_of_participants, access_policy_id) FROM stdin;
sd-7hwpqzc2yr	\N	or-t6jcy1rgzy	4	3	co-ajdm9fyxxz
sd-8kurbmb04j	\N	\N	0	0	co-puem3gdzaf
sd-upp74psk4k	\N	\N	1	1	co-t869rg8xx6
\.


--
-- Data for Name: studymetadata_clinical_data_source_type; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_clinical_data_source_type (studymetadata_study_id, clinical_data_source_type) FROM stdin;
sd-7hwpqzc2yr	CAMO:0000011
sd-7hwpqzc2yr	CAMO:0000014
sd-8kurbmb04j	CAMO:0000011
sd-upp74psk4k	CAMO:0000010
\.


--
-- Data for Name: studymetadata_data_category; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_data_category (studymetadata_study_id, data_category_concept_curie) FROM stdin;
sd-7hwpqzc2yr	edam:topic_0625
sd-7hwpqzc2yr	edam:topic_3673
sd-8kurbmb04j	edam:topic_0625
sd-upp74psk4k	edam:topic_0625
\.


--
-- Data for Name: studymetadata_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_external_id (studymetadata_study_id, external_id) FROM stdin;
sd-7hwpqzc2yr	https://example.org/cam-testdata/tiny/StudyMetadata/s1
sd-8kurbmb04j	https://example.org/cam-testdata/tiny/StudyMetadata/farm
sd-upp74psk4k	https://example.org/cam-testdata/tiny/StudyMetadata/s2
\.


--
-- Data for Name: studymetadata_participant_lifespan_stage; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_participant_lifespan_stage (studymetadata_study_id, participant_lifespan_stage) FROM stdin;
sd-7hwpqzc2yr	NCIT:C199314
sd-7hwpqzc2yr	NCIT:C89345
sd-8kurbmb04j	NCIT:C199314
sd-upp74psk4k	NCIT:C199314
\.


--
-- Data for Name: studymetadata_research_domain; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_research_domain (studymetadata_study_id, research_domain_concept_curie) FROM stdin;
sd-7hwpqzc2yr	mesh:D006330
sd-8kurbmb04j	mesh:D013568
sd-upp74psk4k	mesh:D013568
\.


--
-- Data for Name: studymetadata_study_design; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_study_design (studymetadata_study_id, study_design_concept_curie) FROM stdin;
sd-7hwpqzc2yr	mesh:D008137
sd-7hwpqzc2yr	mesh:D015331
sd-8kurbmb04j	mesh:D015331
sd-upp74psk4k	mesh:D003430
\.


--
-- Data for Name: subject; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) FROM stdin;
pt-0u4gl52nuc	CAMO:0000024	NCBITaxon:9606	co-ajdm9fyxxz	sd-7hwpqzc2yr
pt-at6m2ta7nf	CAMO:0000025	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
pt-lahn13sl6m	CAMO:0000024	\N	co-t869rg8xx6	sd-upp74psk4k
pt-nlpxyndlla	CAMO:0000024	NCBITaxon:9606	co-ajdm9fyxxz	sd-7hwpqzc2yr
pt-r4rv0bzkwc	CAMO:0000024	NCBITaxon:9606	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: subject_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subject_external_id (subject_subject_id, external_id) FROM stdin;
pt-0u4gl52nuc	https://example.org/cam-testdata/tiny/Subject/trio1-proband
pt-at6m2ta7nf	https://example.org/cam-testdata/tiny/Subject/trio1-sibling
pt-lahn13sl6m	https://example.org/cam-testdata/tiny/Subject/s2-p1
pt-nlpxyndlla	https://example.org/cam-testdata/tiny/Subject/trio1-mother
pt-r4rv0bzkwc	https://example.org/cam-testdata/tiny/Subject/trio1-father
\.


--
-- Data for Name: subjectassertion; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) FROM stdin;
ob-48tbqcc1jp	pt-0u4gl52nuc	en-wbpon00qtl	\N	\N	1826	0	\N	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
ob-5h0mfs0vx9	pt-0u4gl52nuc	en-doxuilm0y1	\N	\N	\N	2190	\N	\N	109.2	\N	ucum:cm	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
ob-bul4oi10uq	pt-0u4gl52nuc	en-wbpon00qtl	\N	\N	1826	\N	\N	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
ob-og6bcws64z	pt-lahn13sl6m	en-5qdf0jtojy	\N	\N	\N	18250	20075	\N	\N	\N	\N	\N	co-t869rg8xx6	sd-upp74psk4k
ob-ru9q09b4ju	pt-nlpxyndlla	\N	CAMO:0000019	CAMO:0000010	\N	9125	\N	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
ob-sczo3hb6fu	pt-0u4gl52nuc	en-wbpon00qtl	CAMO:0000017	CAMO:0000014	1826	0	\N	\N	\N	\N	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: subjectassertion_concept; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) FROM stdin;
ob-48tbqcc1jp	HP:0006695
ob-5h0mfs0vx9	loinc:8302-2
ob-bul4oi10uq	HP:0000821
ob-og6bcws64z	HP:0030148
ob-ru9q09b4ju	HP:0000821
ob-sczo3hb6fu	MONDO:0008608
\.


--
-- Data for Name: subjectassertion_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) FROM stdin;
ob-48tbqcc1jp	https://example.org/cam-testdata/tiny/SubjectAssertion/trio1-proband-avsd
ob-5h0mfs0vx9	https://example.org/cam-testdata/tiny/SubjectAssertion/trio1-proband-height
ob-bul4oi10uq	https://example.org/cam-testdata/tiny/SubjectAssertion/trio1-proband-hypothyroid-absent
ob-og6bcws64z	https://example.org/cam-testdata/tiny/SubjectAssertion/s2-p1-murmur-resolved
ob-ru9q09b4ju	https://example.org/cam-testdata/tiny/SubjectAssertion/trio1-mother-hypothyroid
ob-sczo3hb6fu	https://example.org/cam-testdata/tiny/SubjectAssertion/trio1-proband-ds
\.


--
-- Data for Name: subjectassertion_value_concept; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) FROM stdin;
ob-48tbqcc1jp	snomedct:410515003
ob-bul4oi10uq	snomedct:410516002
ob-og6bcws64z	snomedct:410515003
ob-ru9q09b4ju	snomedct:410515003
ob-sczo3hb6fu	snomedct:410515003
\.


--
-- Data for Name: synonym; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.synonym (id, concept_curie, display, display_type, language) FROM stdin;
\.


--
-- Data for Name: transcriptomicsassay; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) FROM stdin;
NCIT:C150428	NCIT:C163988	LIB-TRIO1-PROBAND-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	97548288	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	\N	\N	\N	di-rpcv9tvqwj	OBI:0003090	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: transcriptomicsassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) FROM stdin;
di-rpcv9tvqwj	https://example.org/cam-testdata/tiny/TranscriptomicsAssay/trio1-proband-rnaseq
\.


--
-- Data for Name: transcriptomicsassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) FROM stdin;
\.


--
-- Data for Name: transcriptomicsassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) FROM stdin;
di-rpcv9tvqwj	bs-1zcz596f79
\.


--
-- Data for Name: transcriptomicsassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) FROM stdin;
di-rpcv9tvqwj	pt-0u4gl52nuc
\.


--
-- Data for Name: virtualbiorepository; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.virtualbiorepository (vbr_id, name, institution, website, vbr_readme, access_policy_id, study_id) FROM stdin;
or-t6jcy1rgzy	Oakpaddock Specimen Barn	Millpond School of Barnyard Sciences	\N	\N	co-ajdm9fyxxz	sd-7hwpqzc2yr
\.


--
-- Data for Name: virtualbiorepository_contact; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.virtualbiorepository_contact (virtualbiorepository_vbr_id, contact_id) FROM stdin;
or-t6jcy1rgzy	184571446
\.


--
-- Data for Name: virtualbiorepository_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.virtualbiorepository_external_id (virtualbiorepository_vbr_id, external_id) FROM stdin;
or-t6jcy1rgzy	https://example.org/cam-testdata/tiny/VirtualBiorepository/s1-vbr
\.


--
-- Data for Name: vocabulary; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) FROM stdin;
CAMO	Common Access Model Ontology	http://purl.obolibrary.org/obo/CAMO_	\N	http://purl.obolibrary.org/obo/CAMO	Organized terms in support of a shared data model.	\N	\N
CDCREC	CDC Rec	https://cdc.gov#	\N	urn:oid:2.16.840.1.113883.6.238	The U.S. Centers for Disease Control and Prevention (CDC) has prepared a code set for use in coding race and ethnicity data. This code set is based on current federal standards for classifying data on race and ethnicity, specifically the minimum race and ethnicity categories defined by the U.S. Office of Management and Budget (OMB) and a more detailed set of race and ethnicity categories maintained by the U.S. Bureau of the Census (BC).	\N	\N
DUO	Data Use Ontology	http://purl.obolibrary.org/obo/DUO_	\N	http://purl.obolibrary.org/obo/duo.owl	DUO is an ontology which represent data use conditions.	\N	\N
HP	Human Phenotype Ontology	http://purl.obolibrary.org/obo/HP_	\N	http://purl.obolibrary.org/obo/hp.owl	The Human Phenotype Ontology (HPO) aims to provide a standardized vocabulary of phenotypic abnormalities encountered in human disease. Each term in the HPO describes a phenotypic abnormality, such as atrial septal defect. The HPO is currently being developed using the medical literature, Orphanet, DECIPHER, and OMIM.	\N	\N
KIN	KIN - The Family History Relations Ontology	http://purl.org/ga4gh/kin.owl#KIN_	\N	http://purl.org/ga4gh/kin.owl	KIN is a family relations ontology developed as part of the Global Alliance for Genomics and Health Pedigree Standard project. It allows using an OWL reasoner to automatically validate a family history graph and infer new relations.	\N	\N
MONDO	Mondo Disease Ontology	http://purl.obolibrary.org/obo/MONDO_	\N	http://purl.obolibrary.org/obo/mondo.owl	The Mondo Disease Ontology (Mondo) aims to harmonize disease definitions across the world.	\N	\N
MS	Mass spectrometry ontology	http://purl.obolibrary.org/obo/MS_	\N	http://purl.obolibrary.org/obo/ms.owl	The PSI-Mass Spectrometry (MS) CV contains all the terms used in the PSI MS-related data standards. The CV contains a logical hierarchical structure to ensure ease of maintenance and the development of software that makes use of complex semantics. The CV contains terms required for a complete description of an MS analysis pipeline used in proteomics, including sample labeling, digestion enzymes, instrumentation parts and parameters, software used for identification and quantification of peptides/proteins and the parameters and scores used to determine their significance.	\N	\N
NCBITaxon	NCBI Taxonomy	http://purl.obolibrary.org/obo/NCBITaxon_	\N	http://purl.obolibrary.org/obo/ncbitaxon.owl	The taxonomy contains the relationships between all living forms for which nucleic acid or protein sequence have been determined.	\N	\N
NCIT	National Cancer Institute Thesaurus	http://purl.obolibrary.org/obo/NCIT_	\N	http://purl.obolibrary.org/obo/ncit.owl	NCI Thesaurus (NCIt) provides reference terminology covering vocabulary for clinical care, translational and basic research, and public information and administrative activities, providing a stable and unique identification code.	\N	\N
OBI	Ontology for Biomedical Investigations	http://purl.obolibrary.org/obo/OBI_	\N	http://purl.obolibrary.org/obo/obi.owl	The Ontology for Biomedical Investigations (OBI) project is developing an integrated ontology for the description of biological and clinical investigations. The ontology will represent the design of an investigation, the protocols and instrumentation used, the material used, the data generated and the type analysis performed on it. Currently OBI is being built under the Basic Formal Ontology (BFO).	\N	\N
UBERON	Uber Anatomy Ontology	http://purl.obolibrary.org/obo/UBERON_	\N	http://purl.obolibrary.org/obo/uberon.owl	Uberon is an integrated cross-species anatomy ontology representing a variety of entities classified according to traditional anatomical criteria such as structure, function and developmental lineage. The ontology includes comprehensive relationships to taxon-specific anatomical ontologies, allowing integration of functional, phenotype and expression data.	\N	\N
edam	EDAM Ontology	http://edamontology.org/	\N	http://edamontology.org/	EDAM is an ontology of general bioinformatics concepts, including topics, data types, formats, identifiers and operations. EDAM provides a controlled vocabulary for the description, in semantic terms, of things such as: web services (e.g. WSDL files), applications, tool collections and packages, work-benches and workflow software, databases and ontologies, XSD data schema and data objects, data syntax and file formats, web portals and pages, resource catalogues and documents (such as scientific publications).	\N	\N
loinc	Logical Observation Identifiers Names and Codes	https://loinc.org/rdf/	\N	http://loinc.org	The international standard for identifying health measurements, observations, and documents.	\N	\N
mesh	Medical Subject Headings	http://id.nlm.nih.gov/mesh/	\N	http://terminology.hl7.org/CodeSystem/MSH	MeSH (Medical Subject Headings) is the National Library of Medicine's controlled vocabulary thesaurus. It consists of sets of terms naming descriptors in a hierarchical structure that permits searching at various levels of specificity. This thesaurus is used by NLM for indexing articles from biomedical journals, cataloguing of books, documents, etc.	\N	\N
snomedct	Systematized Nomenclature of Medicine - Clinical Terms	http://snomed.info/id/	\N	http://snomed.info/sct	SNOMED CT (Systematized Nomenclature of Medicine -- Clinical Terms), is a systematically organized computer processable collection of medical terminology covering most areas of clinical information such as diseases, findings, procedures, microorganisms, pharmaceuticals, etc.	\N	\N
ucum	Unified Code for Units of Measure	https://units-of-measurement.org/	\N	http://unitsofmeasure.org	Unified Code for Units of Measure (UCUM) is a code system intended to include all units of measures being contemporarily used in international science, engineering, and business.	\N	\N
\.


--
-- Name: accesspolicy_data_use_modifier accesspolicy_data_use_modifier_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.accesspolicy_data_use_modifier
    ADD CONSTRAINT accesspolicy_data_use_modifier_pkey PRIMARY KEY (accesspolicy_access_policy_id, data_use_modifier);


--
-- Name: accesspolicy accesspolicy_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.accesspolicy
    ADD CONSTRAINT accesspolicy_pkey PRIMARY KEY (access_policy_id);


--
-- Name: activitydefinition_external_id activitydefinition_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.activitydefinition_external_id
    ADD CONSTRAINT activitydefinition_external_id_pkey PRIMARY KEY (activitydefinition_activity_definition_id, external_id);


--
-- Name: activitydefinition activitydefinition_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.activitydefinition
    ADD CONSTRAINT activitydefinition_pkey PRIMARY KEY (activity_definition_id);


--
-- Name: aliquot_external_id aliquot_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.aliquot_external_id
    ADD CONSTRAINT aliquot_external_id_pkey PRIMARY KEY (aliquot_aliquot_id, external_id);


--
-- Name: aliquot aliquot_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.aliquot
    ADD CONSTRAINT aliquot_pkey PRIMARY KEY (aliquot_id);


--
-- Name: assay_external_id assay_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.assay_external_id
    ADD CONSTRAINT assay_external_id_pkey PRIMARY KEY (assay_assay_id, external_id);


--
-- Name: assay_file_id assay_file_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.assay_file_id
    ADD CONSTRAINT assay_file_id_pkey PRIMARY KEY (assay_assay_id, file_id_file_id);


--
-- Name: assay assay_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.assay
    ADD CONSTRAINT assay_pkey PRIMARY KEY (assay_id);


--
-- Name: assay_sample_id assay_sample_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.assay_sample_id
    ADD CONSTRAINT assay_sample_id_pkey PRIMARY KEY (assay_assay_id, sample_id_sample_id);


--
-- Name: assay_subject_id assay_subject_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.assay_subject_id
    ADD CONSTRAINT assay_subject_id_pkey PRIMARY KEY (assay_assay_id, subject_id_subject_id);


--
-- Name: biospecimencollection_external_id biospecimencollection_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.biospecimencollection_external_id
    ADD CONSTRAINT biospecimencollection_external_id_pkey PRIMARY KEY (biospecimencollection_biospecimen_collection_id, external_id);


--
-- Name: biospecimencollection biospecimencollection_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.biospecimencollection
    ADD CONSTRAINT biospecimencollection_pkey PRIMARY KEY (biospecimen_collection_id);


--
-- Name: concept concept_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.concept
    ADD CONSTRAINT concept_pkey PRIMARY KEY (concept_curie);


--
-- Name: conceptrelationship conceptrelationship_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.conceptrelationship
    ADD CONSTRAINT conceptrelationship_pkey PRIMARY KEY (id);


--
-- Name: dataset_external_id dataset_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.dataset_external_id
    ADD CONSTRAINT dataset_external_id_pkey PRIMARY KEY (dataset_dataset_id, external_id);


--
-- Name: dataset_file_id dataset_file_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.dataset_file_id
    ADD CONSTRAINT dataset_file_id_pkey PRIMARY KEY (dataset_dataset_id, file_id_file_id);


--
-- Name: dataset dataset_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.dataset
    ADD CONSTRAINT dataset_pkey PRIMARY KEY (dataset_id);


--
-- Name: dataset_publication dataset_publication_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.dataset_publication
    ADD CONSTRAINT dataset_publication_pkey PRIMARY KEY (dataset_dataset_id, publication_id);


--
-- Name: demographics_external_id demographics_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.demographics_external_id
    ADD CONSTRAINT demographics_external_id_pkey PRIMARY KEY (demographics_subject_id, external_id);


--
-- Name: demographics demographics_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.demographics
    ADD CONSTRAINT demographics_pkey PRIMARY KEY (subject_id);


--
-- Name: demographics_race demographics_race_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.demographics_race
    ADD CONSTRAINT demographics_race_pkey PRIMARY KEY (demographics_subject_id, race_concept_curie);


--
-- Name: deprecatedconcept deprecatedconcept_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.deprecatedconcept
    ADD CONSTRAINT deprecatedconcept_pkey PRIMARY KEY (id);


--
-- Name: doi_external_id doi_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.doi_external_id
    ADD CONSTRAINT doi_external_id_pkey PRIMARY KEY (doi_do_id, external_id);


--
-- Name: doi doi_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.doi
    ADD CONSTRAINT doi_pkey PRIMARY KEY (do_id);


--
-- Name: encounter_external_id encounter_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.encounter_external_id
    ADD CONSTRAINT encounter_external_id_pkey PRIMARY KEY (encounter_encounter_id, external_id);


--
-- Name: encounter encounter_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.encounter
    ADD CONSTRAINT encounter_pkey PRIMARY KEY (encounter_id);


--
-- Name: encounterdefinition_activity_definition_id encounterdefinition_activity_definition_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.encounterdefinition_activity_definition_id
    ADD CONSTRAINT encounterdefinition_activity_definition_id_pkey PRIMARY KEY (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id);


--
-- Name: encounterdefinition_external_id encounterdefinition_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.encounterdefinition_external_id
    ADD CONSTRAINT encounterdefinition_external_id_pkey PRIMARY KEY (encounterdefinition_encounter_definition_id, external_id);


--
-- Name: encounterdefinition encounterdefinition_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.encounterdefinition
    ADD CONSTRAINT encounterdefinition_pkey PRIMARY KEY (encounter_definition_id);


--
-- Name: family_external_id family_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.family_external_id
    ADD CONSTRAINT family_external_id_pkey PRIMARY KEY (family_family_id, external_id);


--
-- Name: family family_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.family
    ADD CONSTRAINT family_pkey PRIMARY KEY (family_id);


--
-- Name: familymembership_external_id familymembership_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.familymembership_external_id
    ADD CONSTRAINT familymembership_external_id_pkey PRIMARY KEY (familymembership_family_membership_id, external_id);


--
-- Name: familymembership familymembership_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.familymembership
    ADD CONSTRAINT familymembership_pkey PRIMARY KEY (family_membership_id);


--
-- Name: familyrelationship_external_id familyrelationship_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.familyrelationship_external_id
    ADD CONSTRAINT familyrelationship_external_id_pkey PRIMARY KEY (familyrelationship_family_relationship_id, external_id);


--
-- Name: familyrelationship familyrelationship_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.familyrelationship
    ADD CONSTRAINT familyrelationship_pkey PRIMARY KEY (family_relationship_id);


--
-- Name: file_external_id file_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.file_external_id
    ADD CONSTRAINT file_external_id_pkey PRIMARY KEY (file_file_id, external_id);


--
-- Name: file_hash file_hash_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.file_hash
    ADD CONSTRAINT file_hash_pkey PRIMARY KEY (file_file_id, hash_id);


--
-- Name: file file_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.file
    ADD CONSTRAINT file_pkey PRIMARY KEY (file_id);


--
-- Name: file_sample_id file_sample_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.file_sample_id
    ADD CONSTRAINT file_sample_id_pkey PRIMARY KEY (file_file_id, sample_id_sample_id);


--
-- Name: file_subject_id file_subject_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.file_subject_id
    ADD CONSTRAINT file_subject_id_pkey PRIMARY KEY (file_file_id, subject_id_subject_id);


--
-- Name: genomicsassay_external_id genomicsassay_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.genomicsassay_external_id
    ADD CONSTRAINT genomicsassay_external_id_pkey PRIMARY KEY (genomicsassay_assay_id, external_id);


--
-- Name: genomicsassay_file_id genomicsassay_file_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.genomicsassay_file_id
    ADD CONSTRAINT genomicsassay_file_id_pkey PRIMARY KEY (genomicsassay_assay_id, file_id_file_id);


--
-- Name: genomicsassay genomicsassay_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.genomicsassay
    ADD CONSTRAINT genomicsassay_pkey PRIMARY KEY (assay_id);


--
-- Name: genomicsassay_sample_id genomicsassay_sample_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.genomicsassay_sample_id
    ADD CONSTRAINT genomicsassay_sample_id_pkey PRIMARY KEY (genomicsassay_assay_id, sample_id_sample_id);


--
-- Name: genomicsassay_subject_id genomicsassay_subject_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.genomicsassay_subject_id
    ADD CONSTRAINT genomicsassay_subject_id_pkey PRIMARY KEY (genomicsassay_assay_id, subject_id_subject_id);


--
-- Name: hashdigest hashdigest_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.hashdigest
    ADD CONSTRAINT hashdigest_pkey PRIMARY KEY (id);


--
-- Name: investigator_external_id investigator_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.investigator_external_id
    ADD CONSTRAINT investigator_external_id_pkey PRIMARY KEY (investigator_id, external_id);


--
-- Name: investigator investigator_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.investigator
    ADD CONSTRAINT investigator_pkey PRIMARY KEY (id);


--
-- Name: person_external_id person_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.person_external_id
    ADD CONSTRAINT person_external_id_pkey PRIMARY KEY (person_person_id, external_id);


--
-- Name: person person_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.person
    ADD CONSTRAINT person_pkey PRIMARY KEY (person_id);


--
-- Name: person_subject_id person_subject_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.person_subject_id
    ADD CONSTRAINT person_subject_id_pkey PRIMARY KEY (person_person_id, subject_id_subject_id);


--
-- Name: publication_external_id publication_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.publication_external_id
    ADD CONSTRAINT publication_external_id_pkey PRIMARY KEY (publication_id, external_id);


--
-- Name: publication publication_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.publication
    ADD CONSTRAINT publication_pkey PRIMARY KEY (id);


--
-- Name: sample_external_id sample_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sample_external_id
    ADD CONSTRAINT sample_external_id_pkey PRIMARY KEY (sample_sample_id, external_id);


--
-- Name: sample sample_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sample
    ADD CONSTRAINT sample_pkey PRIMARY KEY (sample_id);


--
-- Name: sample_processing sample_processing_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sample_processing
    ADD CONSTRAINT sample_processing_pkey PRIMARY KEY (sample_sample_id, processing);


--
-- Name: sample_storage_method sample_storage_method_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sample_storage_method
    ADD CONSTRAINT sample_storage_method_pkey PRIMARY KEY (sample_sample_id, storage_method);


--
-- Name: sequencingassay_external_id sequencingassay_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sequencingassay_external_id
    ADD CONSTRAINT sequencingassay_external_id_pkey PRIMARY KEY (sequencingassay_assay_id, external_id);


--
-- Name: sequencingassay_file_id sequencingassay_file_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sequencingassay_file_id
    ADD CONSTRAINT sequencingassay_file_id_pkey PRIMARY KEY (sequencingassay_assay_id, file_id_file_id);


--
-- Name: sequencingassay sequencingassay_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sequencingassay
    ADD CONSTRAINT sequencingassay_pkey PRIMARY KEY (assay_id);


--
-- Name: sequencingassay_sample_id sequencingassay_sample_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sequencingassay_sample_id
    ADD CONSTRAINT sequencingassay_sample_id_pkey PRIMARY KEY (sequencingassay_assay_id, sample_id_sample_id);


--
-- Name: sequencingassay_subject_id sequencingassay_subject_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.sequencingassay_subject_id
    ADD CONSTRAINT sequencingassay_subject_id_pkey PRIMARY KEY (sequencingassay_assay_id, subject_id_subject_id);


--
-- Name: study_contact study_contact_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.study_contact
    ADD CONSTRAINT study_contact_pkey PRIMARY KEY (study_study_id, contact_id);


--
-- Name: study_external_id study_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.study_external_id
    ADD CONSTRAINT study_external_id_pkey PRIMARY KEY (study_study_id, external_id);


--
-- Name: study_funding_source study_funding_source_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.study_funding_source
    ADD CONSTRAINT study_funding_source_pkey PRIMARY KEY (study_study_id, funding_source);


--
-- Name: study study_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.study
    ADD CONSTRAINT study_pkey PRIMARY KEY (study_id);


--
-- Name: study_principal_investigator study_principal_investigator_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.study_principal_investigator
    ADD CONSTRAINT study_principal_investigator_pkey PRIMARY KEY (study_study_id, principal_investigator_id);


--
-- Name: study_program study_program_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.study_program
    ADD CONSTRAINT study_program_pkey PRIMARY KEY (study_study_id, program);


--
-- Name: study_publication study_publication_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.study_publication
    ADD CONSTRAINT study_publication_pkey PRIMARY KEY (study_study_id, publication_id);


--
-- Name: studymetadata_clinical_data_source_type studymetadata_clinical_data_source_type_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.studymetadata_clinical_data_source_type
    ADD CONSTRAINT studymetadata_clinical_data_source_type_pkey PRIMARY KEY (studymetadata_study_id, clinical_data_source_type);


--
-- Name: studymetadata_data_category studymetadata_data_category_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.studymetadata_data_category
    ADD CONSTRAINT studymetadata_data_category_pkey PRIMARY KEY (studymetadata_study_id, data_category_concept_curie);


--
-- Name: studymetadata_external_id studymetadata_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.studymetadata_external_id
    ADD CONSTRAINT studymetadata_external_id_pkey PRIMARY KEY (studymetadata_study_id, external_id);


--
-- Name: studymetadata_participant_lifespan_stage studymetadata_participant_lifespan_stage_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.studymetadata_participant_lifespan_stage
    ADD CONSTRAINT studymetadata_participant_lifespan_stage_pkey PRIMARY KEY (studymetadata_study_id, participant_lifespan_stage);


--
-- Name: studymetadata studymetadata_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.studymetadata
    ADD CONSTRAINT studymetadata_pkey PRIMARY KEY (study_id);


--
-- Name: studymetadata_research_domain studymetadata_research_domain_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.studymetadata_research_domain
    ADD CONSTRAINT studymetadata_research_domain_pkey PRIMARY KEY (studymetadata_study_id, research_domain_concept_curie);


--
-- Name: studymetadata_study_design studymetadata_study_design_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.studymetadata_study_design
    ADD CONSTRAINT studymetadata_study_design_pkey PRIMARY KEY (studymetadata_study_id, study_design_concept_curie);


--
-- Name: subject_external_id subject_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.subject_external_id
    ADD CONSTRAINT subject_external_id_pkey PRIMARY KEY (subject_subject_id, external_id);


--
-- Name: subject subject_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.subject
    ADD CONSTRAINT subject_pkey PRIMARY KEY (subject_id);


--
-- Name: subjectassertion_concept subjectassertion_concept_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.subjectassertion_concept
    ADD CONSTRAINT subjectassertion_concept_pkey PRIMARY KEY (subjectassertion_assertion_id, concept_concept_curie);


--
-- Name: subjectassertion_external_id subjectassertion_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.subjectassertion_external_id
    ADD CONSTRAINT subjectassertion_external_id_pkey PRIMARY KEY (subjectassertion_assertion_id, external_id);


--
-- Name: subjectassertion subjectassertion_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.subjectassertion
    ADD CONSTRAINT subjectassertion_pkey PRIMARY KEY (assertion_id);


--
-- Name: subjectassertion_value_concept subjectassertion_value_concept_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.subjectassertion_value_concept
    ADD CONSTRAINT subjectassertion_value_concept_pkey PRIMARY KEY (subjectassertion_assertion_id, value_concept_concept_curie);


--
-- Name: synonym synonym_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.synonym
    ADD CONSTRAINT synonym_pkey PRIMARY KEY (id);


--
-- Name: transcriptomicsassay_external_id transcriptomicsassay_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.transcriptomicsassay_external_id
    ADD CONSTRAINT transcriptomicsassay_external_id_pkey PRIMARY KEY (transcriptomicsassay_assay_id, external_id);


--
-- Name: transcriptomicsassay_file_id transcriptomicsassay_file_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.transcriptomicsassay_file_id
    ADD CONSTRAINT transcriptomicsassay_file_id_pkey PRIMARY KEY (transcriptomicsassay_assay_id, file_id_file_id);


--
-- Name: transcriptomicsassay transcriptomicsassay_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.transcriptomicsassay
    ADD CONSTRAINT transcriptomicsassay_pkey PRIMARY KEY (assay_id);


--
-- Name: transcriptomicsassay_sample_id transcriptomicsassay_sample_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.transcriptomicsassay_sample_id
    ADD CONSTRAINT transcriptomicsassay_sample_id_pkey PRIMARY KEY (transcriptomicsassay_assay_id, sample_id_sample_id);


--
-- Name: transcriptomicsassay_subject_id transcriptomicsassay_subject_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.transcriptomicsassay_subject_id
    ADD CONSTRAINT transcriptomicsassay_subject_id_pkey PRIMARY KEY (transcriptomicsassay_assay_id, subject_id_subject_id);


--
-- Name: virtualbiorepository_contact virtualbiorepository_contact_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.virtualbiorepository_contact
    ADD CONSTRAINT virtualbiorepository_contact_pkey PRIMARY KEY (virtualbiorepository_vbr_id, contact_id);


--
-- Name: virtualbiorepository_external_id virtualbiorepository_external_id_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.virtualbiorepository_external_id
    ADD CONSTRAINT virtualbiorepository_external_id_pkey PRIMARY KEY (virtualbiorepository_vbr_id, external_id);


--
-- Name: virtualbiorepository virtualbiorepository_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.virtualbiorepository
    ADD CONSTRAINT virtualbiorepository_pkey PRIMARY KEY (vbr_id);


--
-- Name: vocabulary vocabulary_pkey; Type: CONSTRAINT; Schema: cam; Owner: -
--

ALTER TABLE ONLY cam.vocabulary
    ADD CONSTRAINT vocabulary_pkey PRIMARY KEY (vocabulary_prefix);


--
-- PostgreSQL database dump complete
--

\unrestrict camtestdata

