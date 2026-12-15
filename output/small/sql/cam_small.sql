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
co-4rbnrtd218	\N	DUO:0000042	\N	\N	\N	Open to general research use; please credit the farm.	\N
co-tam2ciyi45	\N	DUO:0000007	DS-T21-IRB	Disease-specific research (trisomy 21), IRB approval required	MONDO:0008608	Data may be used for any research on feline health.	\N
co-yly4xno8c0	\N	DUO:0000042	\N	\N	\N	Use limited to studies of sleep quality.	\N
\.


--
-- Data for Name: accesspolicy_data_use_modifier; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.accesspolicy_data_use_modifier (accesspolicy_access_policy_id, data_use_modifier) FROM stdin;
co-tam2ciyi45	DUO:0000021
co-yly4xno8c0	DUO:0000045
\.


--
-- Data for Name: activitydefinition; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) FROM stdin;
ad-1yrfxczm23	RNA sequencing	\N	co-yly4xno8c0	sd-2lx98atcp0
ad-4b1di32cvz	Whole genome sequencing	\N	co-yly4xno8c0	sd-2lx98atcp0
ad-9xi4otnkl6	Whole genome sequencing	\N	co-tam2ciyi45	sd-3s8wpdnf71
ad-azluglneak	Blood draw	\N	co-yly4xno8c0	sd-2lx98atcp0
ad-it89pg9x4j	Clinical assessment	\N	co-yly4xno8c0	sd-2lx98atcp0
ad-ml3u7ib0d9	Long-read sequencing	\N	co-yly4xno8c0	sd-2lx98atcp0
ad-r1t90t7s00	SNP genotyping array	\N	co-yly4xno8c0	sd-2lx98atcp0
ad-rnprvso173	Clinical assessment	\N	co-tam2ciyi45	sd-3s8wpdnf71
ad-scd0u18qye	Blood draw	\N	co-tam2ciyi45	sd-3s8wpdnf71
ad-stpfly5fo7	SNP genotyping array	\N	co-tam2ciyi45	sd-3s8wpdnf71
ad-x5ubww6slu	RNA sequencing	\N	co-tam2ciyi45	sd-3s8wpdnf71
ad-zurd182jco	Long-read sequencing	\N	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: activitydefinition_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) FROM stdin;
ad-1yrfxczm23	https://example.org/cam-testdata/small/ActivityDefinition/s02-rnaseq
ad-4b1di32cvz	https://example.org/cam-testdata/small/ActivityDefinition/s02-wgs
ad-9xi4otnkl6	https://example.org/cam-testdata/small/ActivityDefinition/s01-wgs
ad-azluglneak	https://example.org/cam-testdata/small/ActivityDefinition/s02-blood
ad-it89pg9x4j	https://example.org/cam-testdata/small/ActivityDefinition/s02-clinical
ad-ml3u7ib0d9	https://example.org/cam-testdata/small/ActivityDefinition/s02-long_read
ad-r1t90t7s00	https://example.org/cam-testdata/small/ActivityDefinition/s02-snp_array
ad-rnprvso173	https://example.org/cam-testdata/small/ActivityDefinition/s01-clinical
ad-scd0u18qye	https://example.org/cam-testdata/small/ActivityDefinition/s01-blood
ad-stpfly5fo7	https://example.org/cam-testdata/small/ActivityDefinition/s01-snp_array
ad-x5ubww6slu	https://example.org/cam-testdata/small/ActivityDefinition/s01-rnaseq
ad-zurd182jco	https://example.org/cam-testdata/small/ActivityDefinition/s01-long_read
\.


--
-- Data for Name: aliquot; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) FROM stdin;
alq-0ngmouuyp2	bs-x12ulavrim	snomedct:103328004	0.1	ucum:ml	26.9	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-0viwbof506	bs-3cqvhqxu4b	snomedct:103328004	0.1	ucum:ml	13.5	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-16ss9qo29h	bs-ownnxjyr9y	snomedct:103328004	0.1	ucum:ml	92.5	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-1v4p1q2610	bs-fryz5wjfh3	snomedct:103328004	1.1	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-22f1jtgs35	bs-8oa86ma9ot	snomedct:103328004	0.1	ucum:ml	60	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-2gjrrrb8tb	bs-p6nwre1wat	snomedct:103328004	1	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-3dy3ay2j15	bs-xtttky72oh	snomedct:103328004	0.1	ucum:ml	72.4	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-3o7ca8raq9	bs-4ez6za4vnj	snomedct:103328004	0.1	ucum:ml	62.8	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-3pyyvmsble	bs-xl9a6llxio	snomedct:103328004	0.1	ucum:ml	19	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-3rbmj3ugmz	bs-aq1hmsfl13	snomedct:103329007	0.1	ucum:ml	119.8	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-3rrahxyjz4	bs-bm46zush6y	snomedct:103328004	0.1	ucum:ml	107	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-48z5i88lm8	bs-bm46zush6y	snomedct:103328004	0.1	ucum:ml	102.2	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-4ka871rsb3	bs-4b9ztjfcp5	snomedct:103329007	1.7	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-4m39ggckfz	bs-9c1grrlh6a	snomedct:103328004	1.9	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-4s96krmxka	bs-5yjg25ca69	snomedct:103328004	1.7	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-4ts63cwefo	bs-21qpxwci7x	snomedct:103328004	0.1	ucum:ml	74.6	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-4vlwadvloh	bs-mff31jzxtq	snomedct:103328004	1	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-54m59kizhx	bs-wjfv7ftvkq	snomedct:103328004	1.8	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-5aksfh520m	bs-gv857swx92	snomedct:103328004	1.5	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-5t3k3oo1sw	bs-79nfayxcy4	snomedct:103328004	1.5	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-6ce6wcr8zh	bs-2lujybqhao	snomedct:103328004	0.1	ucum:ml	96.5	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-6e15rf2ieb	bs-mkwfg60t6o	snomedct:103328004	0.1	ucum:ml	34.3	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-6mmjmii4ho	bs-be24j2t4up	snomedct:103328004	1.1	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-6p6orj1hj6	bs-6jmtt7z870	snomedct:103328004	1.2	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-6tvyfdwcl7	bs-zznq3y70wq	snomedct:103328004	0.1	ucum:ml	92.6	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-73pcfoqtv2	bs-0qv6n0y2td	snomedct:103328004	0.8	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-7hqcr45z83	bs-bm46zush6y	snomedct:103328004	0.1	ucum:ml	34.1	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-7i1b5lo0on	bs-qm0dlp7ik5	snomedct:103328004	0.1	ucum:ml	106.7	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-7i70mzj7g9	bs-z08ja02mb2	snomedct:103328004	1.2	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-7juoebkay0	bs-zgjm1sylgy	snomedct:103328004	1.8	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-7w2rt8vhz1	bs-fgxpylqpw2	snomedct:103329007	1.7	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-8gqqmbk8hp	bs-fgxpylqpw2	snomedct:103328004	1.2	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-8ry2fl26z9	bs-88e72vfn35	snomedct:103329007	1	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-8ybofpdgen	bs-v2lr3u155f	snomedct:103328004	1.8	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-991tvgauiw	bs-5yjg25ca69	snomedct:103328004	1.6	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-9eq4zqc3mf	bs-lvyp2a2swe	snomedct:103328004	1.7	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-9puo6belsz	bs-po7nbit95v	snomedct:103328004	0.1	ucum:ml	15.2	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-9uzqtyrsvu	bs-wjfv7ftvkq	snomedct:103329007	2	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-aadaga8h97	bs-x12ulavrim	snomedct:103328004	0.1	ucum:ml	50.3	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-arpe53aayw	bs-8yrxmmgyc3	snomedct:103328004	2	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-ayj7gr8rp3	bs-lvyp2a2swe	snomedct:103328004	1.8	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-bd6xzcdx4r	bs-c9m3animcq	snomedct:103328004	0.1	ucum:ml	29.6	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-c6s7xuve79	bs-8yrxmmgyc3	snomedct:103328004	0.6	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-cch6bose9l	bs-pu48nhp9on	snomedct:103328004	0.1	ucum:ml	119.9	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-ckgbuhekax	bs-7i4ai02qm7	snomedct:103328004	0.1	ucum:ml	36.3	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-csde1c1rba	bs-fpd4arpkia	snomedct:103328004	0.1	ucum:ml	43.7	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-detgv1pb6p	bs-mff31jzxtq	snomedct:103328004	0.6	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-dob0skdoec	bs-79nfayxcy4	snomedct:103328004	0.5	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-e6qhz5ddqr	bs-2lujybqhao	snomedct:103328004	0.1	ucum:ml	12.3	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-ee86mv5s1t	bs-8w1pmyml8t	snomedct:103328004	2	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-egx5qy4h9p	bs-3d9plqby6e	snomedct:103328004	0.7	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-fdcq5iaip7	bs-o1smndjojs	snomedct:103329007	0.1	ucum:ml	54.3	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-fwrgs4wu8d	bs-q5a6b9u1zn	snomedct:103329007	0.7	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-hc3ioefb7x	bs-8ki6aqj1ye	snomedct:103328004	1.2	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-hn7dsco6xr	bs-n0rtotub0w	snomedct:103328004	1.7	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-i6k3kz2iak	bs-xfa4h8iruu	snomedct:103328004	1.2	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-iowiiy9xyr	bs-y341t447ov	snomedct:103328004	0.1	ucum:ml	13.5	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-iv3y9bs92j	bs-k29u6tlui0	snomedct:103328004	0.1	ucum:ml	16.8	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-iyac1w9chu	bs-4b9ztjfcp5	snomedct:103328004	0.6	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-j3fqerx577	bs-z08ja02mb2	snomedct:103328004	0.7	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-j8x2f2ygci	bs-zgjm1sylgy	snomedct:103328004	1.7	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-jno52fis77	bs-qfaoo63s3j	snomedct:103328004	0.1	ucum:ml	27.7	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-juco6gnq33	bs-njlq69izu4	snomedct:103328004	1.5	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-k7506enf1m	bs-4738chr6tm	snomedct:103328004	0.1	ucum:ml	53.1	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-ka6plzqqjy	bs-q5a6b9u1zn	snomedct:103328004	1.6	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-kbabfoc0a9	bs-debyobor67	snomedct:103328004	0.1	ucum:ml	33.9	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-keq75yq67k	bs-pu48nhp9on	snomedct:103328004	0.1	ucum:ml	94	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-lcygmslqol	bs-20483amku9	snomedct:103328004	0.1	ucum:ml	41.7	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-lm0gv02h5s	bs-raisncggcv	snomedct:103328004	1.5	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-lq6vx9d429	bs-08dyug60bv	snomedct:103328004	0.1	ucum:ml	29.9	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-luol49lz1y	bs-4b9ztjfcp5	snomedct:103328004	1.7	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-mcafjfurzc	bs-q2nqh2kir8	snomedct:103328004	1	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-mnehcxtvrh	bs-20483amku9	snomedct:103328004	0.1	ucum:ml	115.8	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-o82q4cwrsj	bs-debyobor67	snomedct:103328004	0.1	ucum:ml	84.8	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-oexq8qttsc	bs-xfa4h8iruu	snomedct:103328004	0.8	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-ond1ck4zr4	bs-v2lr3u155f	snomedct:103328004	1.4	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-orb283bdkq	bs-v2rl9yqchx	snomedct:103328004	1.8	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-p2c9rb37ns	bs-4738chr6tm	snomedct:103328004	0.1	ucum:ml	30.4	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-p6c15wqedq	bs-i68v99tbwy	snomedct:103328004	0.1	ucum:ml	109.8	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-pqrghpnqej	bs-mmwh4u6xgb	snomedct:103328004	2	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-q2geubhg7u	bs-ienhf20njw	snomedct:103328004	0.1	ucum:ml	80.3	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-q3vhbt21vn	bs-qfaoo63s3j	snomedct:103328004	0.1	ucum:ml	26.4	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-qsqrck1rcp	bs-i68v99tbwy	snomedct:103328004	0.1	ucum:ml	95.5	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-qvunau8fl1	bs-tx6bnw1a0x	snomedct:103328004	0.1	ucum:ml	103.5	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-s87pmz6f5l	bs-o1smndjojs	snomedct:103328004	0.1	ucum:ml	105.3	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-sozfhus5kf	bs-fryz5wjfh3	snomedct:103328004	0.7	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-sy5uejza11	bs-5rgzjle102	snomedct:103328004	0.1	ucum:ml	110.7	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-trdwry25pk	bs-y8mi9al2z2	snomedct:103328004	1.6	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-u5g50hnjly	bs-08dyug60bv	snomedct:103328004	0.1	ucum:ml	82.2	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-ug4ys71w65	bs-puia6w6tod	snomedct:103328004	0.8	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-ukrk0ov3t0	bs-xl9a6llxio	snomedct:103328004	0.1	ucum:ml	13.4	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-uv1ynqpbai	bs-zznq3y70wq	snomedct:103329007	0.1	ucum:ml	66.1	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-uw6xb9ube5	bs-debyobor67	snomedct:103328004	0.1	ucum:ml	13.1	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-vacfuvfvkn	bs-8r09gjn2f4	snomedct:103328004	0.9	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-wq4nrrmnpd	bs-9tgznswrol	snomedct:103328004	1.1	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-wtsdrbtu27	bs-8w1pmyml8t	snomedct:103328004	1	ucum:ml	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
alq-xh6ugxwur7	bs-m8xj37twhd	snomedct:103329007	1.5	ucum:ml	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
alq-xs9kbtawn7	bs-21qpxwci7x	snomedct:103328004	0.1	ucum:ml	44.5	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-y6hqmjvafq	bs-mkwfg60t6o	snomedct:103328004	0.1	ucum:ml	106.6	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-yegrxjetsk	bs-20483amku9	snomedct:103328004	0.1	ucum:ml	112.9	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-ylp55fyary	bs-2lujybqhao	snomedct:103328004	0.1	ucum:ml	18.3	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
alq-yq50qpmmwx	bs-4ez6za4vnj	snomedct:103328004	0.1	ucum:ml	54.1	ucum:ng/uL	co-tam2ciyi45	sd-3s8wpdnf71
alq-zcp4avhohv	bs-pzhds8cdc8	snomedct:103328004	0.1	ucum:ml	56.1	ucum:ng/uL	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: aliquot_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.aliquot_external_id (aliquot_aliquot_id, external_id) FROM stdin;
alq-0ngmouuyp2	https://example.org/cam-testdata/small/Aliquot/s02-f0011-father-dna-a1
alq-0viwbof506	https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-dna-a1
alq-16ss9qo29h	https://example.org/cam-testdata/small/Aliquot/s02-f0001-proband-dna-a1
alq-1v4p1q2610	https://example.org/cam-testdata/small/Aliquot/s01-f0010-mother-blood-a1
alq-22f1jtgs35	https://example.org/cam-testdata/small/Aliquot/s02-f0003-father-dna-a1
alq-2gjrrrb8tb	https://example.org/cam-testdata/small/Aliquot/s02-f0008-proband-blood-a1
alq-3dy3ay2j15	https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0011-proband-dna-a1
alq-3o7ca8raq9	https://example.org/cam-testdata/small/Aliquot/s01-f0004-proband-dna-a1
alq-3pyyvmsble	https://example.org/cam-testdata/small/Aliquot/s02-f0002-proband-dna-a2
alq-3rbmj3ugmz	https://example.org/cam-testdata/small/Aliquot/s02-f0002-mother-dna-a1
alq-3rrahxyjz4	https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-dna-a1
alq-48z5i88lm8	https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-dna-a2
alq-4ka871rsb3	https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-blood-a2
alq-4m39ggckfz	https://example.org/cam-testdata/small/Aliquot/s02-f0005-proband-blood-a1
alq-4s96krmxka	https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-blood-a2
alq-4ts63cwefo	https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-dna-a2
alq-4vlwadvloh	https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-blood-a2
alq-54m59kizhx	https://example.org/cam-testdata/small/Aliquot/s02-f0011-proband-blood-a2
alq-5aksfh520m	https://example.org/cam-testdata/small/Aliquot/s01-f0002-mother-blood-a1
alq-5t3k3oo1sw	https://example.org/cam-testdata/small/Aliquot/s02-f0001-proband-blood-a1
alq-6ce6wcr8zh	https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-dna-a3
alq-6e15rf2ieb	https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-dna-a1
alq-6mmjmii4ho	https://example.org/cam-testdata/small/Aliquot/s01-f0011-father-blood-a1
alq-6p6orj1hj6	https://example.org/cam-testdata/small/Aliquot/s02-f0009-father-blood-a1
alq-6tvyfdwcl7	https://example.org/cam-testdata/small/Aliquot/s02-f0002-father-dna-a2
alq-73pcfoqtv2	https://example.org/cam-testdata/small/Aliquot/s02-f0011-father-blood-a1
alq-7hqcr45z83	https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-dna-a3
alq-7i1b5lo0on	https://example.org/cam-testdata/small/Aliquot/s02-f0010-proband-dna-a1
alq-7i70mzj7g9	https://example.org/cam-testdata/small/Aliquot/s02-f0003-mother-blood-a1
alq-7juoebkay0	https://example.org/cam-testdata/small/Aliquot/s02-f0002-mother-blood-a2
alq-7w2rt8vhz1	https://example.org/cam-testdata/small/Aliquot/s02-f0010-proband-blood-a1
alq-8gqqmbk8hp	https://example.org/cam-testdata/small/Aliquot/s02-f0010-proband-blood-a2
alq-8ry2fl26z9	https://example.org/cam-testdata/small/Aliquot/s01-f0004-father-blood-a1
alq-8ybofpdgen	https://example.org/cam-testdata/small/Aliquot/s01-f0009-proband-blood-a2
alq-991tvgauiw	https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-blood-a1
alq-9eq4zqc3mf	https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-blood-a1
alq-9puo6belsz	https://example.org/cam-testdata/small/Aliquot/s01-f0006-father-dna-a1
alq-9uzqtyrsvu	https://example.org/cam-testdata/small/Aliquot/s02-f0011-proband-blood-a1
alq-aadaga8h97	https://example.org/cam-testdata/small/Aliquot/s02-f0011-father-dna-a2
alq-arpe53aayw	https://example.org/cam-testdata/small/Aliquot/s02-f0003-proband-blood-a2
alq-ayj7gr8rp3	https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-blood-a2
alq-bd6xzcdx4r	https://example.org/cam-testdata/small/Aliquot/s02-f0012-father-dna-a1
alq-c6s7xuve79	https://example.org/cam-testdata/small/Aliquot/s02-f0003-proband-blood-a1
alq-cch6bose9l	https://example.org/cam-testdata/small/Aliquot/s02-f0008-proband-dna-a2
alq-ckgbuhekax	https://example.org/cam-testdata/small/Aliquot/s02-f0003-proband-dna-a1
alq-csde1c1rba	https://example.org/cam-testdata/small/Aliquot/s01-f0002-mother-dna-a1
alq-detgv1pb6p	https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-blood-a1
alq-dob0skdoec	https://example.org/cam-testdata/small/Aliquot/s02-f0001-proband-blood-a2
alq-e6qhz5ddqr	https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-dna-a1
alq-ee86mv5s1t	https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-blood-a2
alq-egx5qy4h9p	https://example.org/cam-testdata/small/Aliquot/s01-f0011-proband-blood-a1
alq-fdcq5iaip7	https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-dna-a1
alq-fwrgs4wu8d	https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-blood-a1
alq-hc3ioefb7x	https://example.org/cam-testdata/small/Aliquot/s02-f0012-proband-blood-a1
alq-hn7dsco6xr	https://example.org/cam-testdata/small/Aliquot/s02-f0002-father-blood-a1
alq-i6k3kz2iak	https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-blood-a2
alq-iowiiy9xyr	https://example.org/cam-testdata/small/Aliquot/s01-f0011-father-dna-a1
alq-iv3y9bs92j	https://example.org/cam-testdata/small/Aliquot/s02-f0009-father-dna-a1
alq-iyac1w9chu	https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-blood-a1
alq-j3fqerx577	https://example.org/cam-testdata/small/Aliquot/s02-f0003-mother-blood-a2
alq-j8x2f2ygci	https://example.org/cam-testdata/small/Aliquot/s02-f0002-mother-blood-a1
alq-jno52fis77	https://example.org/cam-testdata/small/Aliquot/s02-f0012-proband-dna-a1
alq-juco6gnq33	https://example.org/cam-testdata/small/Aliquot/s01-f0006-proband-blood-a1
alq-k7506enf1m	https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-dna-a1
alq-ka6plzqqjy	https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-blood-a2
alq-kbabfoc0a9	https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-dna-a1
alq-keq75yq67k	https://example.org/cam-testdata/small/Aliquot/s02-f0008-proband-dna-a1
alq-lcygmslqol	https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-dna-a2
alq-lm0gv02h5s	https://example.org/cam-testdata/small/Aliquot/s02-f0003-father-blood-a1
alq-lq6vx9d429	https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-dna-a2
alq-luol49lz1y	https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-blood-a3
alq-mcafjfurzc	https://example.org/cam-testdata/small/Aliquot/s02-f0012-father-blood-a1
alq-mnehcxtvrh	https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-dna-a3
alq-o82q4cwrsj	https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-dna-a3
alq-oexq8qttsc	https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-blood-a1
alq-ond1ck4zr4	https://example.org/cam-testdata/small/Aliquot/s01-f0009-proband-blood-a1
alq-orb283bdkq	https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-blood-a1
alq-p2c9rb37ns	https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-dna-a2
alq-p6c15wqedq	https://example.org/cam-testdata/small/Aliquot/s01-f0011-proband-dna-a2
alq-pqrghpnqej	https://example.org/cam-testdata/small/Aliquot/s01-f0006-father-blood-a1
alq-q2geubhg7u	https://example.org/cam-testdata/small/Aliquot/s01-f0009-proband-dna-a1
alq-q3vhbt21vn	https://example.org/cam-testdata/small/Aliquot/s02-f0012-proband-dna-a2
alq-qsqrck1rcp	https://example.org/cam-testdata/small/Aliquot/s01-f0011-proband-dna-a1
alq-qvunau8fl1	https://example.org/cam-testdata/small/Aliquot/s02-f0011-proband-dna-a1
alq-s87pmz6f5l	https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-dna-a2
alq-sozfhus5kf	https://example.org/cam-testdata/small/Aliquot/s01-f0010-mother-blood-a2
alq-sy5uejza11	https://example.org/cam-testdata/small/Aliquot/s02-f0005-proband-dna-a1
alq-trdwry25pk	https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-blood-a1
alq-u5g50hnjly	https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-dna-a1
alq-ug4ys71w65	https://example.org/cam-testdata/small/Aliquot/s01-f0004-proband-blood-a1
alq-ukrk0ov3t0	https://example.org/cam-testdata/small/Aliquot/s02-f0002-proband-dna-a1
alq-uv1ynqpbai	https://example.org/cam-testdata/small/Aliquot/s02-f0002-father-dna-a1
alq-uw6xb9ube5	https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-dna-a2
alq-vacfuvfvkn	https://example.org/cam-testdata/small/Aliquot/s02-f0002-proband-blood-a1
alq-wq4nrrmnpd	https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-blood-a1
alq-wtsdrbtu27	https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-blood-a1
alq-xh6ugxwur7	https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0011-proband-blood-a1
alq-xs9kbtawn7	https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-dna-a1
alq-y6hqmjvafq	https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-dna-a2
alq-yegrxjetsk	https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-dna-a1
alq-ylp55fyary	https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-dna-a2
alq-yq50qpmmwx	https://example.org/cam-testdata/small/Aliquot/s01-f0004-proband-dna-a2
alq-zcp4avhohv	https://example.org/cam-testdata/small/Aliquot/s02-f0003-mother-dna-a1
\.


--
-- Data for Name: assay; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) FROM stdin;
di-b7dqapbbit	OBI:0002031	\N	ad-stpfly5fo7	co-tam2ciyi45	sd-3s8wpdnf71
di-emmbkaxklg	OBI:0002031	\N	ad-r1t90t7s00	co-yly4xno8c0	sd-2lx98atcp0
di-h3gjoejca1	OBI:0002031	\N	ad-stpfly5fo7	co-tam2ciyi45	sd-3s8wpdnf71
di-k720dcuxxe	OBI:0002031	\N	ad-r1t90t7s00	co-yly4xno8c0	sd-2lx98atcp0
di-orygaajj2v	OBI:0002031	\N	ad-r1t90t7s00	co-yly4xno8c0	sd-2lx98atcp0
di-rbzbiezzk7	OBI:0002031	\N	ad-stpfly5fo7	co-tam2ciyi45	sd-3s8wpdnf71
di-s2zvdak7k9	OBI:0002031	\N	ad-r1t90t7s00	co-yly4xno8c0	sd-2lx98atcp0
di-wbukuxg5eg	OBI:0002031	\N	ad-stpfly5fo7	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: assay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_external_id (assay_assay_id, external_id) FROM stdin;
di-b7dqapbbit	https://example.org/cam-testdata/small/Assay/s01-f0011-mother-snp-array
di-emmbkaxklg	https://example.org/cam-testdata/small/Assay/s02-returning-s01-f0011-proband-snp-array
di-h3gjoejca1	https://example.org/cam-testdata/small/Assay/s01-f0002-proband-snp-array
di-k720dcuxxe	https://example.org/cam-testdata/small/Assay/s02-f0012-father-snp-array
di-orygaajj2v	https://example.org/cam-testdata/small/Assay/s02-f0001-proband-snp-array
di-rbzbiezzk7	https://example.org/cam-testdata/small/Assay/s01-f0012-proband-snp-array
di-s2zvdak7k9	https://example.org/cam-testdata/small/Assay/s02-f0004-proband-snp-array
di-wbukuxg5eg	https://example.org/cam-testdata/small/Assay/s01-f0004-proband-snp-array
\.


--
-- Data for Name: assay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_file_id (assay_assay_id, file_id_file_id) FROM stdin;
di-b7dqapbbit	dr-4x0djz0v9g
di-emmbkaxklg	dr-s6g0aglj4v
di-h3gjoejca1	dr-yquublihfe
di-k720dcuxxe	dr-bwpj4xsv97
di-orygaajj2v	dr-da1l8qnc4u
di-rbzbiezzk7	dr-h3cznz0cii
di-s2zvdak7k9	dr-lfd2ffwz7e
di-wbukuxg5eg	dr-m3hvhbjfcp
\.


--
-- Data for Name: assay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_sample_id (assay_assay_id, sample_id_sample_id) FROM stdin;
di-b7dqapbbit	bs-21qpxwci7x
di-emmbkaxklg	bs-xtttky72oh
di-h3gjoejca1	bs-mkwfg60t6o
di-k720dcuxxe	bs-c9m3animcq
di-orygaajj2v	bs-ownnxjyr9y
di-rbzbiezzk7	bs-20483amku9
di-s2zvdak7k9	bs-08dyug60bv
di-wbukuxg5eg	bs-4ez6za4vnj
\.


--
-- Data for Name: assay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.assay_subject_id (assay_assay_id, subject_id_subject_id) FROM stdin;
di-b7dqapbbit	pt-455yp3stzr
di-emmbkaxklg	pt-ljkuzx3y8h
di-h3gjoejca1	pt-p8lz6kia0j
di-k720dcuxxe	pt-j86rjc1yiy
di-orygaajj2v	pt-r22hejnzwv
di-rbzbiezzk7	pt-z07ixekmp1
di-s2zvdak7k9	pt-tyk26seuny
di-wbukuxg5eg	pt-x2oc43ni3s
\.


--
-- Data for Name: biospecimencollection; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) FROM stdin;
bsc-0fdgkol1qm	10.53	snomedct:82078001	\N	\N	\N	en-re5c9kzl4g	co-yly4xno8c0	sd-2lx98atcp0
bsc-0p2uztsm0k	32.14	snomedct:82078001	\N	\N	\N	en-9anqudvpb6	co-yly4xno8c0	sd-2lx98atcp0
bsc-4aflfyecd3	23.69	snomedct:82078001	\N	\N	\N	en-xjnxwoy1n5	co-tam2ciyi45	sd-3s8wpdnf71
bsc-576p85idzp	16.92	snomedct:82078001	\N	\N	\N	en-ectdqj2grd	co-tam2ciyi45	sd-3s8wpdnf71
bsc-5ycxjt04v0	27.67	snomedct:82078001	\N	\N	\N	en-wk37ruji9h	co-yly4xno8c0	sd-2lx98atcp0
bsc-7ppgj6m09d	16.24	snomedct:82078001	\N	\N	\N	en-2e0c9af4hv	co-yly4xno8c0	sd-2lx98atcp0
bsc-7x4j5lg88l	33.94	snomedct:82078001	\N	\N	\N	en-4ftj1wn9eu	co-tam2ciyi45	sd-3s8wpdnf71
bsc-81rxkuftog	2.96	snomedct:82078001	\N	\N	\N	en-t9bwyprx5q	co-yly4xno8c0	sd-2lx98atcp0
bsc-92e3t0yuwr	12.03	snomedct:82078001	\N	\N	\N	en-8k56b91q99	co-yly4xno8c0	sd-2lx98atcp0
bsc-9cetpr0y47	33.36	snomedct:82078001	\N	\N	\N	en-462rqvpjnl	co-yly4xno8c0	sd-2lx98atcp0
bsc-ahm7zmwt16	44.01	snomedct:82078001	\N	\N	\N	en-5rb4xuwxbw	co-tam2ciyi45	sd-3s8wpdnf71
bsc-aiptm14ear	21.28	snomedct:82078001	\N	\N	\N	en-u91g5noeql	co-tam2ciyi45	sd-3s8wpdnf71
bsc-ax86yg2qis	5.52	snomedct:82078001	\N	\N	\N	en-h0f37za8k9	co-yly4xno8c0	sd-2lx98atcp0
bsc-b7q94aowax	34.2	snomedct:82078001	\N	\N	\N	en-3r27knw98z	co-tam2ciyi45	sd-3s8wpdnf71
bsc-ebp5r1lgor	21.52	snomedct:82078001	\N	\N	\N	en-ac3zkhkoea	co-tam2ciyi45	sd-3s8wpdnf71
bsc-fkqy2ieno2	2.14	snomedct:82078001	\N	\N	\N	en-snfsdthc3l	co-tam2ciyi45	sd-3s8wpdnf71
bsc-fpnhjdh9mn	15.69	snomedct:82078001	\N	\N	\N	en-p7bwjxjr89	co-tam2ciyi45	sd-3s8wpdnf71
bsc-fwfvwlq7ea	31.44	snomedct:82078001	\N	\N	\N	en-nv2jnkrhov	co-yly4xno8c0	sd-2lx98atcp0
bsc-gqstqesa4i	31.95	snomedct:82078001	\N	\N	\N	en-43d39bonyc	co-yly4xno8c0	sd-2lx98atcp0
bsc-h2t6mxqssl	44.47	snomedct:82078001	\N	\N	\N	en-fffupimvbd	co-yly4xno8c0	sd-2lx98atcp0
bsc-iw86raqc18	1.39	snomedct:82078001	\N	\N	\N	en-ianln70jil	co-yly4xno8c0	sd-2lx98atcp0
bsc-lcx5u85hto	13.38	snomedct:82078001	\N	\N	\N	en-33pjcj2zyr	co-yly4xno8c0	sd-2lx98atcp0
bsc-m4df3fz6lt	2.63	snomedct:82078001	\N	\N	\N	en-fhc4rsoon8	co-yly4xno8c0	sd-2lx98atcp0
bsc-qge59vsp9x	49.16	snomedct:82078001	\N	\N	\N	en-m9b9fyjc49	co-yly4xno8c0	sd-2lx98atcp0
bsc-r6rxtowdgg	17.92	snomedct:82078001	\N	\N	\N	en-evajlznqjs	co-yly4xno8c0	sd-2lx98atcp0
bsc-rwwy83axy6	12.5	snomedct:82078001	\N	\N	\N	en-iuq1y5pok6	co-yly4xno8c0	sd-2lx98atcp0
bsc-s4kdcpj958	8.89	snomedct:82078001	\N	\N	\N	en-7fmm7lgyl3	co-yly4xno8c0	sd-2lx98atcp0
bsc-t2k6bwj9eg	29.2	snomedct:82078001	\N	\N	\N	en-psdcahprqw	co-yly4xno8c0	sd-2lx98atcp0
bsc-w1a2uebbvu	14.09	snomedct:82078001	\N	\N	\N	en-hty32ttirv	co-tam2ciyi45	sd-3s8wpdnf71
bsc-xe1t4yz07s	3.97	snomedct:82078001	\N	\N	\N	en-bnamypeobm	co-yly4xno8c0	sd-2lx98atcp0
bsc-xmvx574ulv	13.55	snomedct:82078001	\N	\N	\N	en-uy3d597ur6	co-tam2ciyi45	sd-3s8wpdnf71
bsc-xoiqgmao8y	38.22	snomedct:82078001	\N	\N	\N	en-0yzxa17due	co-yly4xno8c0	sd-2lx98atcp0
bsc-ybue3pod7g	15.44	snomedct:82078001	\N	\N	\N	en-70d572s02w	co-tam2ciyi45	sd-3s8wpdnf71
bsc-ych91dvz45	12.97	snomedct:82078001	\N	\N	\N	en-3w3yqj345a	co-tam2ciyi45	sd-3s8wpdnf71
bsc-zma9347umx	8.99	snomedct:82078001	\N	\N	\N	en-fzvv6gtysy	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: biospecimencollection_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) FROM stdin;
bsc-0fdgkol1qm	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0011-proband-blood-draw
bsc-0p2uztsm0k	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0009-father-blood-draw
bsc-4aflfyecd3	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0011-mother-blood-draw
bsc-576p85idzp	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0012-proband-blood-draw
bsc-5ycxjt04v0	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0003-father-blood-draw
bsc-7ppgj6m09d	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0006-proband-blood-draw
bsc-7x4j5lg88l	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0004-father-blood-draw
bsc-81rxkuftog	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0003-proband-blood-draw
bsc-92e3t0yuwr	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0010-proband-blood-draw
bsc-9cetpr0y47	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0004-father-blood-draw
bsc-ahm7zmwt16	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0002-mother-blood-draw
bsc-aiptm14ear	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0006-father-blood-draw
bsc-ax86yg2qis	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0002-proband-blood-draw
bsc-b7q94aowax	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0011-father-blood-draw
bsc-ebp5r1lgor	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0010-mother-blood-draw
bsc-fkqy2ieno2	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0002-proband-blood-draw
bsc-fpnhjdh9mn	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0009-proband-blood-draw
bsc-fwfvwlq7ea	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0012-mother-blood-draw
bsc-gqstqesa4i	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0012-father-blood-draw
bsc-h2t6mxqssl	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0011-father-blood-draw
bsc-iw86raqc18	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0012-proband-blood-draw
bsc-lcx5u85hto	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0004-proband-blood-draw
bsc-m4df3fz6lt	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0008-proband-blood-draw
bsc-qge59vsp9x	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0003-mother-blood-draw
bsc-r6rxtowdgg	https://example.org/cam-testdata/small/BiospecimenCollection/s02-returning-s01-f0011-proband-blood-draw
bsc-rwwy83axy6	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0005-proband-blood-draw
bsc-s4kdcpj958	https://example.org/cam-testdata/small/BiospecimenCollection/s02-returning-s01-f0005-proband-blood-draw
bsc-t2k6bwj9eg	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0002-father-blood-draw
bsc-w1a2uebbvu	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0003-proband-blood-draw
bsc-xe1t4yz07s	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0001-proband-blood-draw
bsc-xmvx574ulv	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0011-proband-blood-draw
bsc-xoiqgmao8y	https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0002-mother-blood-draw
bsc-ybue3pod7g	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0006-proband-blood-draw
bsc-ych91dvz45	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0008-proband-blood-draw
bsc-zma9347umx	https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0004-proband-blood-draw
\.


--
-- Data for Name: concept; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) FROM stdin;
CAMO:0000003	\N	CAMO	0000003	Duo	This family study includes at a minimum one parent and one affected child.
CAMO:0000004	\N	CAMO	0000004	Trio	This family study includes at a minimum two parents of one affected child.
CAMO:0000007	\N	CAMO	0000007	Proband Only	\N
CAMO:0000010	\N	CAMO	0000010	Survey	Data obtained from a survey or questionnaire given to a participant or their representative.
CAMO:0000011	\N	CAMO	0000011	Research Assessment	Data obtained by research staff for the study.
CAMO:0000014	\N	CAMO	0000014	Electronic Health Record	Data obtained directly from an Electronic Health Record.
CAMO:0000016	\N	CAMO	0000016	Research Staff Asserted	Assertion made by research staff.
CAMO:0000017	\N	CAMO	0000017	Healthcare Asserted	Assertion documented by a healthcare system or provider.
CAMO:0000019	\N	CAMO	0000019	Participant Asserted	Assertion made by a study participant.
CAMO:0000024	\N	CAMO	0000024	Participant	Study participant with consent, assent, or waiver of consent.
CAMO:0000025	\N	CAMO	0000025	Non-Participant	An individual not directly participating in a study, eg, the subject of a reported family history.
CAMO:0000030	\N	CAMO	0000030	Circular Consensus Sequencing (CCS)	Multi-pass reads of libraries with shorter DNA inserts (10kb-30kb).
CDCREC:1002-5	\N	CDCREC	1002-5	American Indian or Alaska Native	\N
CDCREC:2028-9	\N	CDCREC	2028-9	Asian	\N
CDCREC:2054-5	\N	CDCREC	2054-5	Black or African American	\N
CDCREC:2076-8	\N	CDCREC	2076-8	Native Hawaiian or Other Pacific Islander	\N
CDCREC:2106-3	\N	CDCREC	2106-3	White	\N
CDCREC:2118-8	\N	CDCREC	2118-8	Middle Eastern or North African	\N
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
NCIT:C101294	\N	NCIT	C101294	Whole Genome Sequencing	A procedure that can determine the DNA sequence for nearly the entire genome of an individual.
NCIT:C146817	\N	NCIT	C146817	Illumina Sequencing	Illumina Sequencing
NCIT:C146819	\N	NCIT	C146819	SMRT Sequencing	SMRT Sequencing
NCIT:C150428	\N	NCIT	C150428	First-strand Library Sequencing	Directional sequencing, where the first read (or the only read in case of single end reads) is from the complement strand.
NCIT:C163988	\N	NCIT	C163988	Poly-A Enriched Genomic Library	A genomic library where the sample has been subjected to enrichment via binding to immobilized poly-T oligonucleotides, which will preferentially isolate polyadenylated (poly-A) RNAs.
NCIT:C192768	\N	NCIT	C192768	RNA Sequence Analysis	The determination of the sequence of purines and pyrimidines in a sample containing ribonucleic acid (RNA).
NCIT:C199314	\N	NCIT	C199314	Adulthood	A time period in the human lifespan when full physical and intellectual maturity have been attained, which generally follows adolescence.
NCIT:C89345	\N	NCIT	C89345	Childhood	A time period that begins at the beginning of the human embryonic stage and continues until the end of adolescence.
NCIT:C89889	\N	NCIT	C89889	Infancy	A human life stage that begins at birth and continues until twelve complete months of age.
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
edam:data_3110	\N	edam	data_3110	Raw microarray data	Raw data (typically MIAME-compliant) for hybridisations from a microarray experiment.
edam:data_3494	\N	edam	data_3494	DNA sequence	A DNA sequence.
edam:data_3498	\N	edam	data_3498	Sequence variations	Data on gene sequence variations resulting large-scale genotyping and DNA sequencing projects.
edam:format_2572	\N	edam	format_2572	BAM	BAM format, the binary, BGZF-formatted compressed version of SAM format for alignment of nucleotide sequences (e.g. sequencing reads) to (a) reference sequence(s). May contain base-call and alignment qualities and other data.
edam:format_3016	\N	edam	format_3016	VCF	Variant Call Format (VCF) is tabular format for storing genomic sequence variations.
edam:format_3462	\N	edam	format_3462	CRAM	Reference-based compression of alignment format.
edam:format_3475	\N	edam	format_3475	TSV	Tabular data represented as tab-separated values in a text file.
edam:format_3578	\N	edam	format_3578	IDAT	Proprietary file format for (raw) BeadArray data used by genomewide profiling platforms from Illumina Inc. This format is output directly from the scanner and stores summary intensities for each probe-type on an array.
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
ls-1154czjcje	NeighNeigh Equine data release 5	\N	https://doi.org/10.5072/cam-testdata.grdggrel	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ls-ba4m1f3o7k	MaaMaa Caprine data release 1	\N	https://doi.org/10.5072/cam-testdata.jiktz896	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: dataset_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.dataset_external_id (dataset_dataset_id, external_id) FROM stdin;
ls-1154czjcje	https://example.org/cam-testdata/small/Dataset/s02-release-1
ls-ba4m1f3o7k	https://example.org/cam-testdata/small/Dataset/s01-release-1
\.


--
-- Data for Name: dataset_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.dataset_file_id (dataset_dataset_id, file_id_file_id) FROM stdin;
ls-1154czjcje	dr-1edr5zycs7
ls-1154czjcje	dr-57nzhcprk0
ls-1154czjcje	dr-6rz35r1dcn
ls-1154czjcje	dr-7cmrrchrb2
ls-1154czjcje	dr-9gn7m31rwj
ls-1154czjcje	dr-a646k39w4v
ls-1154czjcje	dr-am7lr2y8ef
ls-1154czjcje	dr-bwpj4xsv97
ls-1154czjcje	dr-czqmekc4k9
ls-1154czjcje	dr-da1l8qnc4u
ls-1154czjcje	dr-dv899gzt40
ls-1154czjcje	dr-fb5r2gqpkq
ls-1154czjcje	dr-gfqyfal0g4
ls-1154czjcje	dr-i5ngklk1au
ls-1154czjcje	dr-jttmffjdeu
ls-1154czjcje	dr-ko8n1f4o85
ls-1154czjcje	dr-kxejd1xust
ls-1154czjcje	dr-l4caxcumdx
ls-1154czjcje	dr-lb7czn3uvn
ls-1154czjcje	dr-lfd2ffwz7e
ls-1154czjcje	dr-lix3bceyj5
ls-1154czjcje	dr-mkn4epe5c0
ls-1154czjcje	dr-nt2q04ykzv
ls-1154czjcje	dr-pl4h7luiyj
ls-1154czjcje	dr-q8dppwlx74
ls-1154czjcje	dr-rthti3h8qh
ls-1154czjcje	dr-s6g0aglj4v
ls-1154czjcje	dr-u9la8l8rae
ls-1154czjcje	dr-vqp87va56v
ls-1154czjcje	dr-wjooqqfn1g
ls-1154czjcje	dr-wyy6htjq29
ls-1154czjcje	dr-yayajfc9i6
ls-1154czjcje	dr-yfikl8pkvb
ls-1154czjcje	dr-z2ep1dtny2
ls-1154czjcje	dr-zmk9npxmdg
ls-ba4m1f3o7k	dr-3ay88rjpq7
ls-ba4m1f3o7k	dr-4i1ocaghm9
ls-ba4m1f3o7k	dr-4x0djz0v9g
ls-ba4m1f3o7k	dr-5u4yj6t1qz
ls-ba4m1f3o7k	dr-a5t68p77a3
ls-ba4m1f3o7k	dr-ay99mw28h9
ls-ba4m1f3o7k	dr-fdxdtru8l2
ls-ba4m1f3o7k	dr-fpe7cm9118
ls-ba4m1f3o7k	dr-h3cznz0cii
ls-ba4m1f3o7k	dr-l2tutwpe1u
ls-ba4m1f3o7k	dr-m3hvhbjfcp
ls-ba4m1f3o7k	dr-p5qqgqi01e
ls-ba4m1f3o7k	dr-pasezan1az
ls-ba4m1f3o7k	dr-r0ne5bv7k4
ls-ba4m1f3o7k	dr-rqz27f28ok
ls-ba4m1f3o7k	dr-w6fcc1x2x3
ls-ba4m1f3o7k	dr-yquublihfe
\.


--
-- Data for Name: dataset_publication; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.dataset_publication (dataset_dataset_id, publication_id) FROM stdin;
ls-1154czjcje	1999918431
ls-ba4m1f3o7k	875054195
\.


--
-- Data for Name: demographics; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) FROM stdin;
pt-0mz8ptoiqy	snomedct:248152002	CDCREC:2135-2	17617	snomedct:438949009	17252	co-yly4xno8c0	sd-2lx98atcp0
pt-0y0gjl36rz	snomedct:248152002	CDCREC:2135-2	14106	snomedct:438949009	13960	co-yly4xno8c0	sd-2lx98atcp0
pt-0yxamgf21w	snomedct:248152002	CDCREC:2186-5	6212	snomedct:438949009	6212	co-yly4xno8c0	sd-2lx98atcp0
pt-1ohce2h4jo	snomedct:248152002	CDCREC:2135-2	19005	snomedct:419099009	17830	co-yly4xno8c0	sd-2lx98atcp0
pt-223dzfx7g4	snomedct:248153007	CDCREC:2135-2	17634	snomedct:438949009	17634	co-tam2ciyi45	sd-3s8wpdnf71
pt-2px245swmn	snomedct:248152002	CDCREC:2135-2	13303	snomedct:438949009	12448	co-yly4xno8c0	sd-2lx98atcp0
pt-2qhnztec9g	snomedct:248152002	CDCREC:2186-5	4395	snomedct:438949009	4395	co-yly4xno8c0	sd-2lx98atcp0
pt-2tcvf9d0mr	snomedct:248152002	CDCREC:2186-5	18758	snomedct:419099009	17957	co-yly4xno8c0	sd-2lx98atcp0
pt-3746e85sta	snomedct:248152002	CDCREC:2135-2	9809	snomedct:438949009	9809	co-tam2ciyi45	sd-3s8wpdnf71
pt-3heturwy6c	snomedct:248153007	CDCREC:2135-2	16383	snomedct:438949009	16242	co-yly4xno8c0	sd-2lx98atcp0
pt-455yp3stzr	snomedct:248152002	CDCREC:2135-2	9069	snomedct:438949009	8651	co-tam2ciyi45	sd-3s8wpdnf71
pt-54i7xpb3so	snomedct:248153007	CDCREC:2135-2	4715	snomedct:438949009	3847	co-yly4xno8c0	sd-2lx98atcp0
pt-6vj8yjqt9f	snomedct:248153007	CDCREC:2135-2	10108	snomedct:438949009	10108	co-yly4xno8c0	sd-2lx98atcp0
pt-72iwinqiw2	snomedct:248153007	CDCREC:2186-5	11013	snomedct:438949009	9857	co-tam2ciyi45	sd-3s8wpdnf71
pt-8737trkhec	snomedct:248152002	CDCREC:2186-5	10337	snomedct:438949009	9599	co-yly4xno8c0	sd-2lx98atcp0
pt-89rj8wzflm	snomedct:248153007	CDCREC:2186-5	4946	snomedct:438949009	4737	co-tam2ciyi45	sd-3s8wpdnf71
pt-9gk8jq9c8a	snomedct:248153007	CDCREC:2135-2	8882	snomedct:438949009	7774	co-tam2ciyi45	sd-3s8wpdnf71
pt-9mylk1ozmd	snomedct:248153007	CDCREC:2186-5	1556	snomedct:438949009	1082	co-yly4xno8c0	sd-2lx98atcp0
pt-a15eslmrz3	snomedct:248152002	CDCREC:2186-5	12656	snomedct:438949009	11982	co-tam2ciyi45	sd-3s8wpdnf71
pt-e1qowyg6qe	snomedct:248152002	CDCREC:2186-5	4950	snomedct:438949009	4950	co-tam2ciyi45	sd-3s8wpdnf71
pt-f39hc6n8dq	snomedct:248153007	CDCREC:2135-2	620	snomedct:438949009	509	co-yly4xno8c0	sd-2lx98atcp0
pt-fhfb8mfhx3	snomedct:248153007	CDCREC:2135-2	960	snomedct:438949009	960	co-yly4xno8c0	sd-2lx98atcp0
pt-g7k8bawahu	snomedct:261665006	CDCREC:2186-5	4104	snomedct:419099009	3247	co-yly4xno8c0	sd-2lx98atcp0
pt-hmejx0uz9s	snomedct:248153007	CDCREC:2186-5	2574	snomedct:419099009	1690	co-yly4xno8c0	sd-2lx98atcp0
pt-j86rjc1yiy	snomedct:248153007	CDCREC:2186-5	11671	snomedct:438949009	11671	co-yly4xno8c0	sd-2lx98atcp0
pt-ju11ude3rq	snomedct:261665006	CDCREC:2186-5	3284	snomedct:438949009	1914	co-tam2ciyi45	sd-3s8wpdnf71
pt-l98koluj11	snomedct:248153007	snomedct:261665006	2706	snomedct:438949009	2017	co-yly4xno8c0	sd-2lx98atcp0
pt-ljkuzx3y8h	snomedct:248152002	CDCREC:2186-5	7872	snomedct:438949009	6546	co-yly4xno8c0	sd-2lx98atcp0
pt-ljv5blx4vb	snomedct:248152002	snomedct:261665006	18232	snomedct:438949009	16546	co-yly4xno8c0	sd-2lx98atcp0
pt-lo3ubn20z3	snomedct:248152002	CDCREC:2135-2	4164	snomedct:438949009	3575	co-tam2ciyi45	sd-3s8wpdnf71
pt-m9q9s4y6en	snomedct:248152002	CDCREC:2135-2	8081	snomedct:438949009	7862	co-tam2ciyi45	sd-3s8wpdnf71
pt-oic36wj8i0	snomedct:248152002	CDCREC:2186-5	8368	snomedct:419099009	5641	co-tam2ciyi45	sd-3s8wpdnf71
pt-onkaogf9n1	snomedct:248152002	CDCREC:2186-5	4984	snomedct:438949009	4424	co-tam2ciyi45	sd-3s8wpdnf71
pt-p8lz6kia0j	snomedct:248153007	CDCREC:2186-5	1288	snomedct:438949009	782	co-tam2ciyi45	sd-3s8wpdnf71
pt-p9wydbuq5q	snomedct:248153007	CDCREC:2186-5	12492	snomedct:438949009	12492	co-tam2ciyi45	sd-3s8wpdnf71
pt-pkqb7v1zxd	snomedct:248152002	CDCREC:2186-5	7106	snomedct:438949009	5931	co-yly4xno8c0	sd-2lx98atcp0
pt-q5abjhzige	snomedct:248152002	CDCREC:2186-5	17160	snomedct:438949009	17160	co-yly4xno8c0	sd-2lx98atcp0
pt-r22hejnzwv	snomedct:248153007	snomedct:261665006	2078	snomedct:438949009	1450	co-yly4xno8c0	sd-2lx98atcp0
pt-r8x9pj0tys	snomedct:248153007	CDCREC:2135-2	13312	snomedct:438949009	11740	co-yly4xno8c0	sd-2lx98atcp0
pt-rxqwqab2pf	snomedct:248152002	CDCREC:2135-2	16527	snomedct:438949009	16073	co-tam2ciyi45	sd-3s8wpdnf71
pt-sdhpmoh9yq	snomedct:248153007	CDCREC:2186-5	12396	snomedct:438949009	12396	co-tam2ciyi45	sd-3s8wpdnf71
pt-sv38knyk22	snomedct:248152002	CDCREC:2135-2	2314	snomedct:438949009	1657	co-tam2ciyi45	sd-3s8wpdnf71
pt-t3ll8jhskm	snomedct:248153007	CDCREC:2186-5	11566	snomedct:438949009	11327	co-yly4xno8c0	sd-2lx98atcp0
pt-ti0pzgxycp	snomedct:248153007	snomedct:261665006	5732	snomedct:438949009	5732	co-tam2ciyi45	sd-3s8wpdnf71
pt-tyk26seuny	snomedct:248153007	CDCREC:2135-2	6009	snomedct:438949009	4886	co-yly4xno8c0	sd-2lx98atcp0
pt-undm70vrd3	snomedct:248153007	CDCREC:2186-5	12491	snomedct:438949009	10665	co-yly4xno8c0	sd-2lx98atcp0
pt-vvn9rj70ad	snomedct:248153007	CDCREC:2186-5	5212	snomedct:438949009	4567	co-yly4xno8c0	sd-2lx98atcp0
pt-wjcidufzz8	snomedct:248152002	CDCREC:2186-5	12371	snomedct:438949009	11482	co-yly4xno8c0	sd-2lx98atcp0
pt-x2oc43ni3s	snomedct:248152002	CDCREC:2135-2	3282	snomedct:438949009	3282	co-tam2ciyi45	sd-3s8wpdnf71
pt-xoyf6cflcc	snomedct:248153007	CDCREC:2186-5	5145	snomedct:438949009	5145	co-tam2ciyi45	sd-3s8wpdnf71
pt-yuolgzovn5	snomedct:248153007	CDCREC:2135-2	12718	snomedct:438949009	12183	co-yly4xno8c0	sd-2lx98atcp0
pt-z07ixekmp1	snomedct:248152002	snomedct:261665006	6455	snomedct:438949009	6181	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: demographics_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.demographics_external_id (demographics_subject_id, external_id) FROM stdin;
pt-0mz8ptoiqy	https://example.org/cam-testdata/small/Demographics/s02-f0004-mother
pt-0y0gjl36rz	https://example.org/cam-testdata/small/Demographics/s02-f0002-mother
pt-0yxamgf21w	https://example.org/cam-testdata/small/Demographics/s02-f0007-proband
pt-1ohce2h4jo	https://example.org/cam-testdata/small/Demographics/s02-f0009-mother
pt-223dzfx7g4	https://example.org/cam-testdata/small/Demographics/s01-f0002-father
pt-2px245swmn	https://example.org/cam-testdata/small/Demographics/s02-f0010-mother
pt-2qhnztec9g	https://example.org/cam-testdata/small/Demographics/s02-f0010-proband
pt-2tcvf9d0mr	https://example.org/cam-testdata/small/Demographics/s02-f0003-mother
pt-3746e85sta	https://example.org/cam-testdata/small/Demographics/s01-f0006-mother
pt-3heturwy6c	https://example.org/cam-testdata/small/Demographics/s02-f0011-father
pt-455yp3stzr	https://example.org/cam-testdata/small/Demographics/s01-f0011-mother
pt-54i7xpb3so	https://example.org/cam-testdata/small/Demographics/s02-f0011-proband
pt-6vj8yjqt9f	https://example.org/cam-testdata/small/Demographics/s02-f0003-father
pt-72iwinqiw2	https://example.org/cam-testdata/small/Demographics/s01-f0010-father
pt-8737trkhec	https://example.org/cam-testdata/small/Demographics/s02-f0011-mother
pt-89rj8wzflm	https://example.org/cam-testdata/small/Demographics/s01-f0008-proband
pt-9gk8jq9c8a	https://example.org/cam-testdata/small/Demographics/s01-f0006-father
pt-9mylk1ozmd	https://example.org/cam-testdata/small/Demographics/s02-f0003-proband
pt-a15eslmrz3	https://example.org/cam-testdata/small/Demographics/s01-f0004-mother
pt-e1qowyg6qe	https://example.org/cam-testdata/small/Demographics/s01-f0011-proband
pt-f39hc6n8dq	https://example.org/cam-testdata/small/Demographics/s02-f0012-proband
pt-fhfb8mfhx3	https://example.org/cam-testdata/small/Demographics/s02-f0008-proband
pt-g7k8bawahu	https://example.org/cam-testdata/small/Demographics/s02-returning-s01-f0005-proband
pt-hmejx0uz9s	https://example.org/cam-testdata/small/Demographics/s02-f0009-proband
pt-j86rjc1yiy	https://example.org/cam-testdata/small/Demographics/s02-f0012-father
pt-ju11ude3rq	https://example.org/cam-testdata/small/Demographics/s01-f0005-proband
pt-l98koluj11	https://example.org/cam-testdata/small/Demographics/s02-f0002-proband
pt-ljkuzx3y8h	https://example.org/cam-testdata/small/Demographics/s02-returning-s01-f0011-proband
pt-ljv5blx4vb	https://example.org/cam-testdata/small/Demographics/s02-f0006-mother
pt-lo3ubn20z3	https://example.org/cam-testdata/small/Demographics/s01-f0001-proband
pt-m9q9s4y6en	https://example.org/cam-testdata/small/Demographics/s01-f0010-mother
pt-oic36wj8i0	https://example.org/cam-testdata/small/Demographics/s01-f0006-proband
pt-onkaogf9n1	https://example.org/cam-testdata/small/Demographics/s01-f0010-proband
pt-p8lz6kia0j	https://example.org/cam-testdata/small/Demographics/s01-f0002-proband
pt-p9wydbuq5q	https://example.org/cam-testdata/small/Demographics/s01-f0011-father
pt-pkqb7v1zxd	https://example.org/cam-testdata/small/Demographics/s02-f0006-proband
pt-q5abjhzige	https://example.org/cam-testdata/small/Demographics/s02-f0001-mother
pt-r22hejnzwv	https://example.org/cam-testdata/small/Demographics/s02-f0001-proband
pt-r8x9pj0tys	https://example.org/cam-testdata/small/Demographics/s02-f0009-father
pt-rxqwqab2pf	https://example.org/cam-testdata/small/Demographics/s01-f0002-mother
pt-sdhpmoh9yq	https://example.org/cam-testdata/small/Demographics/s01-f0004-father
pt-sv38knyk22	https://example.org/cam-testdata/small/Demographics/s01-f0007-proband
pt-t3ll8jhskm	https://example.org/cam-testdata/small/Demographics/s02-f0001-father
pt-ti0pzgxycp	https://example.org/cam-testdata/small/Demographics/s01-f0009-proband
pt-tyk26seuny	https://example.org/cam-testdata/small/Demographics/s02-f0004-proband
pt-undm70vrd3	https://example.org/cam-testdata/small/Demographics/s02-f0002-father
pt-vvn9rj70ad	https://example.org/cam-testdata/small/Demographics/s02-f0005-proband
pt-wjcidufzz8	https://example.org/cam-testdata/small/Demographics/s02-f0012-mother
pt-x2oc43ni3s	https://example.org/cam-testdata/small/Demographics/s01-f0004-proband
pt-xoyf6cflcc	https://example.org/cam-testdata/small/Demographics/s01-f0003-proband
pt-yuolgzovn5	https://example.org/cam-testdata/small/Demographics/s02-f0004-father
pt-z07ixekmp1	https://example.org/cam-testdata/small/Demographics/s01-f0012-proband
\.


--
-- Data for Name: demographics_race; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.demographics_race (demographics_subject_id, race_concept_curie) FROM stdin;
pt-0mz8ptoiqy	CDCREC:2076-8
pt-0y0gjl36rz	CDCREC:2054-5
pt-0yxamgf21w	CDCREC:2076-8
pt-1ohce2h4jo	CDCREC:2076-8
pt-223dzfx7g4	CDCREC:2076-8
pt-2px245swmn	CDCREC:2054-5
pt-2qhnztec9g	CDCREC:2028-9
pt-2tcvf9d0mr	CDCREC:2028-9
pt-3746e85sta	CDCREC:1002-5
pt-3746e85sta	CDCREC:2028-9
pt-3heturwy6c	CDCREC:2028-9
pt-3heturwy6c	CDCREC:2076-8
pt-455yp3stzr	CDCREC:2054-5
pt-54i7xpb3so	CDCREC:1002-5
pt-6vj8yjqt9f	CDCREC:2076-8
pt-72iwinqiw2	CDCREC:2054-5
pt-8737trkhec	CDCREC:2106-3
pt-89rj8wzflm	CDCREC:2054-5
pt-9gk8jq9c8a	CDCREC:2118-8
pt-9mylk1ozmd	CDCREC:2076-8
pt-a15eslmrz3	CDCREC:2028-9
pt-e1qowyg6qe	CDCREC:2106-3
pt-f39hc6n8dq	CDCREC:2106-3
pt-fhfb8mfhx3	CDCREC:2118-8
pt-g7k8bawahu	CDCREC:2118-8
pt-hmejx0uz9s	CDCREC:2054-5
pt-j86rjc1yiy	CDCREC:2028-9
pt-j86rjc1yiy	CDCREC:2054-5
pt-ju11ude3rq	CDCREC:2118-8
pt-l98koluj11	CDCREC:1002-5
pt-ljkuzx3y8h	CDCREC:2106-3
pt-ljv5blx4vb	CDCREC:2076-8
pt-lo3ubn20z3	CDCREC:1002-5
pt-m9q9s4y6en	CDCREC:1002-5
pt-oic36wj8i0	CDCREC:2076-8
pt-onkaogf9n1	CDCREC:2054-5
pt-p8lz6kia0j	CDCREC:2106-3
pt-p9wydbuq5q	CDCREC:2118-8
pt-pkqb7v1zxd	CDCREC:2028-9
pt-q5abjhzige	CDCREC:2076-8
pt-r22hejnzwv	CDCREC:2118-8
pt-r8x9pj0tys	CDCREC:1002-5
pt-rxqwqab2pf	CDCREC:2054-5
pt-rxqwqab2pf	CDCREC:2076-8
pt-sdhpmoh9yq	CDCREC:2106-3
pt-sv38knyk22	CDCREC:2118-8
pt-t3ll8jhskm	CDCREC:2106-3
pt-ti0pzgxycp	CDCREC:2054-5
pt-tyk26seuny	CDCREC:2054-5
pt-tyk26seuny	CDCREC:2106-3
pt-undm70vrd3	CDCREC:1002-5
pt-vvn9rj70ad	CDCREC:2028-9
pt-wjcidufzz8	CDCREC:2106-3
pt-x2oc43ni3s	CDCREC:1002-5
pt-xoyf6cflcc	CDCREC:2054-5
pt-yuolgzovn5	CDCREC:2076-8
pt-z07ixekmp1	CDCREC:2054-5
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
https://doi.org/10.5072/cam-testdata.grdggrel	Baa R, Oink W. Litter size in ducks differs between farms. Ann Hayloft Genet. 2017;20(12):189-195.	co-yly4xno8c0	sd-2lx98atcp0
https://doi.org/10.5072/cam-testdata.jiktz896	Hum T, Meow T, Cluck K. Coat color in ducks changes with age. J Barnyard Sci. 2019;23(8):97-107.	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: doi_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.doi_external_id (doi_do_id, external_id) FROM stdin;
https://doi.org/10.5072/cam-testdata.grdggrel	https://example.org/cam-testdata/small/DOI/s02
https://doi.org/10.5072/cam-testdata.jiktz896	https://example.org/cam-testdata/small/DOI/s01
\.


--
-- Data for Name: encounter; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) FROM stdin;
en-0ajbzdihrl	pt-r8x9pj0tys	pd-1nasrhdjhv	13312	co-yly4xno8c0	sd-2lx98atcp0
en-0xoqinc7fd	pt-rxqwqab2pf	pd-58ok1sysct	16527	co-tam2ciyi45	sd-3s8wpdnf71
en-0yzxa17due	pt-0y0gjl36rz	pd-v5mqi1nr9t	13960	co-yly4xno8c0	sd-2lx98atcp0
en-19faoum56l	pt-9mylk1ozmd	pd-1nasrhdjhv	1556	co-yly4xno8c0	sd-2lx98atcp0
en-1oou4fyukz	pt-l98koluj11	pd-1nasrhdjhv	2580	co-yly4xno8c0	sd-2lx98atcp0
en-2dhre19xtm	pt-455yp3stzr	pd-58ok1sysct	8819	co-tam2ciyi45	sd-3s8wpdnf71
en-2e0c9af4hv	pt-pkqb7v1zxd	pd-v5mqi1nr9t	5931	co-yly4xno8c0	sd-2lx98atcp0
en-33pjcj2zyr	pt-tyk26seuny	pd-v5mqi1nr9t	4886	co-yly4xno8c0	sd-2lx98atcp0
en-37g7oszxev	pt-a15eslmrz3	pd-58ok1sysct	12656	co-tam2ciyi45	sd-3s8wpdnf71
en-3gzh6x06zc	pt-1ohce2h4jo	pd-1nasrhdjhv	18135	co-yly4xno8c0	sd-2lx98atcp0
en-3oxofw2ph8	pt-undm70vrd3	pd-1nasrhdjhv	12239	co-yly4xno8c0	sd-2lx98atcp0
en-3r27knw98z	pt-p9wydbuq5q	pd-1xae2rmewt	12492	co-tam2ciyi45	sd-3s8wpdnf71
en-3w3yqj345a	pt-89rj8wzflm	pd-1xae2rmewt	4737	co-tam2ciyi45	sd-3s8wpdnf71
en-43d39bonyc	pt-j86rjc1yiy	pd-v5mqi1nr9t	11671	co-yly4xno8c0	sd-2lx98atcp0
en-462rqvpjnl	pt-yuolgzovn5	pd-v5mqi1nr9t	12183	co-yly4xno8c0	sd-2lx98atcp0
en-4ftj1wn9eu	pt-sdhpmoh9yq	pd-1xae2rmewt	12396	co-tam2ciyi45	sd-3s8wpdnf71
en-4j90dvrcms	pt-yuolgzovn5	pd-1nasrhdjhv	12718	co-yly4xno8c0	sd-2lx98atcp0
en-54kdwrummy	pt-undm70vrd3	pd-1nasrhdjhv	11171	co-yly4xno8c0	sd-2lx98atcp0
en-5f1hpseun4	pt-ju11ude3rq	pd-58ok1sysct	2645	co-tam2ciyi45	sd-3s8wpdnf71
en-5rb4xuwxbw	pt-rxqwqab2pf	pd-1xae2rmewt	16073	co-tam2ciyi45	sd-3s8wpdnf71
en-7099746o3f	pt-2px245swmn	pd-1nasrhdjhv	13074	co-yly4xno8c0	sd-2lx98atcp0
en-70d572s02w	pt-oic36wj8i0	pd-1xae2rmewt	5641	co-tam2ciyi45	sd-3s8wpdnf71
en-71pdhbpci8	pt-sv38knyk22	pd-58ok1sysct	2314	co-tam2ciyi45	sd-3s8wpdnf71
en-7a001sfm8n	pt-z07ixekmp1	pd-58ok1sysct	6455	co-tam2ciyi45	sd-3s8wpdnf71
en-7b47r8p2wu	pt-r8x9pj0tys	pd-1nasrhdjhv	12183	co-yly4xno8c0	sd-2lx98atcp0
en-7fmm7lgyl3	pt-g7k8bawahu	pd-v5mqi1nr9t	3247	co-yly4xno8c0	sd-2lx98atcp0
en-7u8yj7j9a2	pt-pkqb7v1zxd	pd-1nasrhdjhv	6815	co-yly4xno8c0	sd-2lx98atcp0
en-8ex1k0x1j9	pt-vvn9rj70ad	pd-1nasrhdjhv	5212	co-yly4xno8c0	sd-2lx98atcp0
en-8hv34ena0p	pt-8737trkhec	pd-1nasrhdjhv	10337	co-yly4xno8c0	sd-2lx98atcp0
en-8jhpgyo16d	pt-1ohce2h4jo	pd-v5mqi1nr9t	17830	co-yly4xno8c0	sd-2lx98atcp0
en-8k56b91q99	pt-2qhnztec9g	pd-v5mqi1nr9t	4395	co-yly4xno8c0	sd-2lx98atcp0
en-8yqbmoe8nl	pt-ljv5blx4vb	pd-v5mqi1nr9t	16546	co-yly4xno8c0	sd-2lx98atcp0
en-8z9uz60f52	pt-t3ll8jhskm	pd-v5mqi1nr9t	11327	co-yly4xno8c0	sd-2lx98atcp0
en-9126cqyvgh	pt-oic36wj8i0	pd-58ok1sysct	6025	co-tam2ciyi45	sd-3s8wpdnf71
en-91kvzh5d63	pt-8737trkhec	pd-v5mqi1nr9t	9599	co-yly4xno8c0	sd-2lx98atcp0
en-93e6hmrh4c	pt-onkaogf9n1	pd-58ok1sysct	4984	co-tam2ciyi45	sd-3s8wpdnf71
en-99pgn5kovj	pt-undm70vrd3	pd-1nasrhdjhv	11868	co-yly4xno8c0	sd-2lx98atcp0
en-9anqudvpb6	pt-r8x9pj0tys	pd-v5mqi1nr9t	11740	co-yly4xno8c0	sd-2lx98atcp0
en-9fepya0v24	pt-p8lz6kia0j	pd-58ok1sysct	1288	co-tam2ciyi45	sd-3s8wpdnf71
en-ac3zkhkoea	pt-m9q9s4y6en	pd-1xae2rmewt	7862	co-tam2ciyi45	sd-3s8wpdnf71
en-aghkbl3d6d	pt-9gk8jq9c8a	pd-58ok1sysct	8882	co-tam2ciyi45	sd-3s8wpdnf71
en-aguhbqalry	pt-onkaogf9n1	pd-58ok1sysct	4694	co-tam2ciyi45	sd-3s8wpdnf71
en-apthh6nh01	pt-wjcidufzz8	pd-1nasrhdjhv	11937	co-yly4xno8c0	sd-2lx98atcp0
en-b1sc01ejvc	pt-72iwinqiw2	pd-58ok1sysct	10252	co-tam2ciyi45	sd-3s8wpdnf71
en-b8e014pn1b	pt-oic36wj8i0	pd-58ok1sysct	7470	co-tam2ciyi45	sd-3s8wpdnf71
en-b9c8kpg1fv	pt-2px245swmn	pd-v5mqi1nr9t	12448	co-yly4xno8c0	sd-2lx98atcp0
en-bnamypeobm	pt-r22hejnzwv	pd-v5mqi1nr9t	1450	co-yly4xno8c0	sd-2lx98atcp0
en-bpadpmgmn4	pt-89rj8wzflm	pd-58ok1sysct	4946	co-tam2ciyi45	sd-3s8wpdnf71
en-cmnfpzmxej	pt-g7k8bawahu	pd-1nasrhdjhv	3779	co-yly4xno8c0	sd-2lx98atcp0
en-cpskfds6y0	pt-0mz8ptoiqy	pd-v5mqi1nr9t	17252	co-yly4xno8c0	sd-2lx98atcp0
en-d324se3bz1	pt-oic36wj8i0	pd-58ok1sysct	6948	co-tam2ciyi45	sd-3s8wpdnf71
en-dnj7mbpxwy	pt-223dzfx7g4	pd-1xae2rmewt	17634	co-tam2ciyi45	sd-3s8wpdnf71
en-du9cflvbxm	pt-9gk8jq9c8a	pd-58ok1sysct	8452	co-tam2ciyi45	sd-3s8wpdnf71
en-ectdqj2grd	pt-z07ixekmp1	pd-1xae2rmewt	6181	co-tam2ciyi45	sd-3s8wpdnf71
en-eeg8biszms	pt-l98koluj11	pd-1nasrhdjhv	2706	co-yly4xno8c0	sd-2lx98atcp0
en-evajlznqjs	pt-ljkuzx3y8h	pd-v5mqi1nr9t	6546	co-yly4xno8c0	sd-2lx98atcp0
en-eyo6kevwnt	pt-m9q9s4y6en	pd-58ok1sysct	8081	co-tam2ciyi45	sd-3s8wpdnf71
en-fbi141a90w	pt-ju11ude3rq	pd-58ok1sysct	2065	co-tam2ciyi45	sd-3s8wpdnf71
en-fffupimvbd	pt-3heturwy6c	pd-v5mqi1nr9t	16242	co-yly4xno8c0	sd-2lx98atcp0
en-fh7yztzqz3	pt-onkaogf9n1	pd-1xae2rmewt	4424	co-tam2ciyi45	sd-3s8wpdnf71
en-fhc4rsoon8	pt-fhfb8mfhx3	pd-v5mqi1nr9t	960	co-yly4xno8c0	sd-2lx98atcp0
en-fllm9cpfrm	pt-q5abjhzige	pd-v5mqi1nr9t	17160	co-yly4xno8c0	sd-2lx98atcp0
en-fxlvq5v9oq	pt-t3ll8jhskm	pd-1nasrhdjhv	11566	co-yly4xno8c0	sd-2lx98atcp0
en-fzvv6gtysy	pt-x2oc43ni3s	pd-1xae2rmewt	3282	co-tam2ciyi45	sd-3s8wpdnf71
en-h0f37za8k9	pt-l98koluj11	pd-v5mqi1nr9t	2017	co-yly4xno8c0	sd-2lx98atcp0
en-h1gi961wve	pt-ljkuzx3y8h	pd-1nasrhdjhv	7185	co-yly4xno8c0	sd-2lx98atcp0
en-hgpl44qs2r	pt-g7k8bawahu	pd-1nasrhdjhv	3374	co-yly4xno8c0	sd-2lx98atcp0
en-hty32ttirv	pt-xoyf6cflcc	pd-1xae2rmewt	5145	co-tam2ciyi45	sd-3s8wpdnf71
en-ianln70jil	pt-f39hc6n8dq	pd-v5mqi1nr9t	509	co-yly4xno8c0	sd-2lx98atcp0
en-iuq1y5pok6	pt-vvn9rj70ad	pd-v5mqi1nr9t	4567	co-yly4xno8c0	sd-2lx98atcp0
en-j4tyrlcsdx	pt-2tcvf9d0mr	pd-1nasrhdjhv	18205	co-yly4xno8c0	sd-2lx98atcp0
en-jeiqsk3o75	pt-tyk26seuny	pd-1nasrhdjhv	6009	co-yly4xno8c0	sd-2lx98atcp0
en-jhi9nl200b	pt-oic36wj8i0	pd-58ok1sysct	7254	co-tam2ciyi45	sd-3s8wpdnf71
en-k1vlefv7sl	pt-oic36wj8i0	pd-58ok1sysct	6642	co-tam2ciyi45	sd-3s8wpdnf71
en-knrjk0a1gp	pt-ljkuzx3y8h	pd-1nasrhdjhv	7007	co-yly4xno8c0	sd-2lx98atcp0
en-l299mdx29i	pt-ljv5blx4vb	pd-1nasrhdjhv	17654	co-yly4xno8c0	sd-2lx98atcp0
en-m7srkh9qay	pt-r22hejnzwv	pd-1nasrhdjhv	2078	co-yly4xno8c0	sd-2lx98atcp0
en-m8g4iq6aze	pt-tyk26seuny	pd-1nasrhdjhv	5509	co-yly4xno8c0	sd-2lx98atcp0
en-m9b9fyjc49	pt-2tcvf9d0mr	pd-v5mqi1nr9t	17957	co-yly4xno8c0	sd-2lx98atcp0
en-n43dh26vft	pt-hmejx0uz9s	pd-1nasrhdjhv	2113	co-yly4xno8c0	sd-2lx98atcp0
en-n6qtvc8xne	pt-wjcidufzz8	pd-1nasrhdjhv	12371	co-yly4xno8c0	sd-2lx98atcp0
en-nv2jnkrhov	pt-wjcidufzz8	pd-v5mqi1nr9t	11482	co-yly4xno8c0	sd-2lx98atcp0
en-o3tc9y3r1e	pt-2px245swmn	pd-1nasrhdjhv	13303	co-yly4xno8c0	sd-2lx98atcp0
en-p09jfo6uyf	pt-hmejx0uz9s	pd-v5mqi1nr9t	1690	co-yly4xno8c0	sd-2lx98atcp0
en-p7bwjxjr89	pt-ti0pzgxycp	pd-1xae2rmewt	5732	co-tam2ciyi45	sd-3s8wpdnf71
en-piitsol95e	pt-undm70vrd3	pd-1nasrhdjhv	10869	co-yly4xno8c0	sd-2lx98atcp0
en-psdcahprqw	pt-undm70vrd3	pd-v5mqi1nr9t	10665	co-yly4xno8c0	sd-2lx98atcp0
en-q129c96jwm	pt-72iwinqiw2	pd-58ok1sysct	11013	co-tam2ciyi45	sd-3s8wpdnf71
en-q1egnr34ll	pt-pkqb7v1zxd	pd-1nasrhdjhv	7106	co-yly4xno8c0	sd-2lx98atcp0
en-qartmoyz85	pt-54i7xpb3so	pd-1nasrhdjhv	4715	co-yly4xno8c0	sd-2lx98atcp0
en-qaspjjc6xk	pt-3746e85sta	pd-1xae2rmewt	9809	co-tam2ciyi45	sd-3s8wpdnf71
en-r7bzto7yv0	pt-3heturwy6c	pd-1nasrhdjhv	16383	co-yly4xno8c0	sd-2lx98atcp0
en-r9jmff4gz5	pt-ljkuzx3y8h	pd-1nasrhdjhv	7872	co-yly4xno8c0	sd-2lx98atcp0
en-re5c9kzl4g	pt-54i7xpb3so	pd-v5mqi1nr9t	3847	co-yly4xno8c0	sd-2lx98atcp0
en-sihh36j4bo	pt-r8x9pj0tys	pd-1nasrhdjhv	12364	co-yly4xno8c0	sd-2lx98atcp0
en-snfsdthc3l	pt-p8lz6kia0j	pd-1xae2rmewt	782	co-tam2ciyi45	sd-3s8wpdnf71
en-spobtehzht	pt-0mz8ptoiqy	pd-1nasrhdjhv	17617	co-yly4xno8c0	sd-2lx98atcp0
en-t16w8ysicm	pt-ju11ude3rq	pd-58ok1sysct	2960	co-tam2ciyi45	sd-3s8wpdnf71
en-t9bwyprx5q	pt-9mylk1ozmd	pd-v5mqi1nr9t	1082	co-yly4xno8c0	sd-2lx98atcp0
en-tefw9pzcqd	pt-ju11ude3rq	pd-1xae2rmewt	1914	co-tam2ciyi45	sd-3s8wpdnf71
en-u7v47av9ah	pt-455yp3stzr	pd-58ok1sysct	9069	co-tam2ciyi45	sd-3s8wpdnf71
en-u91g5noeql	pt-9gk8jq9c8a	pd-1xae2rmewt	7774	co-tam2ciyi45	sd-3s8wpdnf71
en-u93vrde8oe	pt-0yxamgf21w	pd-v5mqi1nr9t	6212	co-yly4xno8c0	sd-2lx98atcp0
en-ulcinr5rwe	pt-72iwinqiw2	pd-58ok1sysct	10382	co-tam2ciyi45	sd-3s8wpdnf71
en-uoiadmev43	pt-hmejx0uz9s	pd-1nasrhdjhv	2504	co-yly4xno8c0	sd-2lx98atcp0
en-utdf30g4sz	pt-ju11ude3rq	pd-58ok1sysct	3284	co-tam2ciyi45	sd-3s8wpdnf71
en-uxkwnqdefb	pt-8737trkhec	pd-1nasrhdjhv	9871	co-yly4xno8c0	sd-2lx98atcp0
en-uy3d597ur6	pt-e1qowyg6qe	pd-1xae2rmewt	4950	co-tam2ciyi45	sd-3s8wpdnf71
en-vf2xqp0cgw	pt-72iwinqiw2	pd-58ok1sysct	10776	co-tam2ciyi45	sd-3s8wpdnf71
en-vj5z3vr1jp	pt-r8x9pj0tys	pd-1nasrhdjhv	12744	co-yly4xno8c0	sd-2lx98atcp0
en-vm322d7vf8	pt-0y0gjl36rz	pd-1nasrhdjhv	14106	co-yly4xno8c0	sd-2lx98atcp0
en-vnqmkjs6yh	pt-a15eslmrz3	pd-1xae2rmewt	11982	co-tam2ciyi45	sd-3s8wpdnf71
en-vw8088hbev	pt-f39hc6n8dq	pd-1nasrhdjhv	620	co-yly4xno8c0	sd-2lx98atcp0
en-vwr8pv583f	pt-72iwinqiw2	pd-1xae2rmewt	9857	co-tam2ciyi45	sd-3s8wpdnf71
en-wk37ruji9h	pt-6vj8yjqt9f	pd-v5mqi1nr9t	10108	co-yly4xno8c0	sd-2lx98atcp0
en-wmnvmcugkg	pt-sv38knyk22	pd-1xae2rmewt	1657	co-tam2ciyi45	sd-3s8wpdnf71
en-ww2ja9pj9i	pt-oic36wj8i0	pd-58ok1sysct	7577	co-tam2ciyi45	sd-3s8wpdnf71
en-x0thwtgjf6	pt-54i7xpb3so	pd-1nasrhdjhv	4144	co-yly4xno8c0	sd-2lx98atcp0
en-x285qbotal	pt-ljv5blx4vb	pd-1nasrhdjhv	18232	co-yly4xno8c0	sd-2lx98atcp0
en-xjnxwoy1n5	pt-455yp3stzr	pd-1xae2rmewt	8651	co-tam2ciyi45	sd-3s8wpdnf71
en-xz2hbgwzn6	pt-9gk8jq9c8a	pd-58ok1sysct	8612	co-tam2ciyi45	sd-3s8wpdnf71
en-xzzexxf6sl	pt-l98koluj11	pd-1nasrhdjhv	2331	co-yly4xno8c0	sd-2lx98atcp0
en-yy5va4j9ek	pt-lo3ubn20z3	pd-58ok1sysct	4164	co-tam2ciyi45	sd-3s8wpdnf71
en-z37eh1zbah	pt-2tcvf9d0mr	pd-1nasrhdjhv	18708	co-yly4xno8c0	sd-2lx98atcp0
en-zm09xauzpg	pt-lo3ubn20z3	pd-1xae2rmewt	3575	co-tam2ciyi45	sd-3s8wpdnf71
en-zpk2a5e9x0	pt-pkqb7v1zxd	pd-1nasrhdjhv	6618	co-yly4xno8c0	sd-2lx98atcp0
en-zso7zafqqb	pt-undm70vrd3	pd-1nasrhdjhv	12491	co-yly4xno8c0	sd-2lx98atcp0
en-zuhsbjz5wa	pt-ljv5blx4vb	pd-1nasrhdjhv	17035	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: encounter_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounter_external_id (encounter_encounter_id, external_id) FROM stdin;
en-0ajbzdihrl	https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e5
en-0xoqinc7fd	https://example.org/cam-testdata/small/Encounter/s01-f0002-mother-e2
en-0yzxa17due	https://example.org/cam-testdata/small/Encounter/s02-f0002-mother-e1
en-19faoum56l	https://example.org/cam-testdata/small/Encounter/s02-f0003-proband-e2
en-1oou4fyukz	https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e3
en-2dhre19xtm	https://example.org/cam-testdata/small/Encounter/s01-f0011-mother-e2
en-2e0c9af4hv	https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e1
en-33pjcj2zyr	https://example.org/cam-testdata/small/Encounter/s02-f0004-proband-e1
en-37g7oszxev	https://example.org/cam-testdata/small/Encounter/s01-f0004-mother-e2
en-3gzh6x06zc	https://example.org/cam-testdata/small/Encounter/s02-f0009-mother-e2
en-3oxofw2ph8	https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e5
en-3r27knw98z	https://example.org/cam-testdata/small/Encounter/s01-f0011-father-e1
en-3w3yqj345a	https://example.org/cam-testdata/small/Encounter/s01-f0008-proband-e1
en-43d39bonyc	https://example.org/cam-testdata/small/Encounter/s02-f0012-father-e1
en-462rqvpjnl	https://example.org/cam-testdata/small/Encounter/s02-f0004-father-e1
en-4ftj1wn9eu	https://example.org/cam-testdata/small/Encounter/s01-f0004-father-e1
en-4j90dvrcms	https://example.org/cam-testdata/small/Encounter/s02-f0004-father-e2
en-54kdwrummy	https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e3
en-5f1hpseun4	https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e3
en-5rb4xuwxbw	https://example.org/cam-testdata/small/Encounter/s01-f0002-mother-e1
en-7099746o3f	https://example.org/cam-testdata/small/Encounter/s02-f0010-mother-e2
en-70d572s02w	https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e1
en-71pdhbpci8	https://example.org/cam-testdata/small/Encounter/s01-f0007-proband-e2
en-7a001sfm8n	https://example.org/cam-testdata/small/Encounter/s01-f0012-proband-e2
en-7b47r8p2wu	https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e2
en-7fmm7lgyl3	https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0005-proband-e1
en-7u8yj7j9a2	https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e3
en-8ex1k0x1j9	https://example.org/cam-testdata/small/Encounter/s02-f0005-proband-e2
en-8hv34ena0p	https://example.org/cam-testdata/small/Encounter/s02-f0011-mother-e3
en-8jhpgyo16d	https://example.org/cam-testdata/small/Encounter/s02-f0009-mother-e1
en-8k56b91q99	https://example.org/cam-testdata/small/Encounter/s02-f0010-proband-e1
en-8yqbmoe8nl	https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e1
en-8z9uz60f52	https://example.org/cam-testdata/small/Encounter/s02-f0001-father-e1
en-9126cqyvgh	https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e2
en-91kvzh5d63	https://example.org/cam-testdata/small/Encounter/s02-f0011-mother-e1
en-93e6hmrh4c	https://example.org/cam-testdata/small/Encounter/s01-f0010-proband-e3
en-99pgn5kovj	https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e4
en-9anqudvpb6	https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e1
en-9fepya0v24	https://example.org/cam-testdata/small/Encounter/s01-f0002-proband-e2
en-ac3zkhkoea	https://example.org/cam-testdata/small/Encounter/s01-f0010-mother-e1
en-aghkbl3d6d	https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e4
en-aguhbqalry	https://example.org/cam-testdata/small/Encounter/s01-f0010-proband-e2
en-apthh6nh01	https://example.org/cam-testdata/small/Encounter/s02-f0012-mother-e2
en-b1sc01ejvc	https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e2
en-b8e014pn1b	https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e6
en-b9c8kpg1fv	https://example.org/cam-testdata/small/Encounter/s02-f0010-mother-e1
en-bnamypeobm	https://example.org/cam-testdata/small/Encounter/s02-f0001-proband-e1
en-bpadpmgmn4	https://example.org/cam-testdata/small/Encounter/s01-f0008-proband-e2
en-cmnfpzmxej	https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0005-proband-e3
en-cpskfds6y0	https://example.org/cam-testdata/small/Encounter/s02-f0004-mother-e1
en-d324se3bz1	https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e4
en-dnj7mbpxwy	https://example.org/cam-testdata/small/Encounter/s01-f0002-father-e1
en-du9cflvbxm	https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e2
en-ectdqj2grd	https://example.org/cam-testdata/small/Encounter/s01-f0012-proband-e1
en-eeg8biszms	https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e4
en-evajlznqjs	https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e1
en-eyo6kevwnt	https://example.org/cam-testdata/small/Encounter/s01-f0010-mother-e2
en-fbi141a90w	https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e2
en-fffupimvbd	https://example.org/cam-testdata/small/Encounter/s02-f0011-father-e1
en-fh7yztzqz3	https://example.org/cam-testdata/small/Encounter/s01-f0010-proband-e1
en-fhc4rsoon8	https://example.org/cam-testdata/small/Encounter/s02-f0008-proband-e1
en-fllm9cpfrm	https://example.org/cam-testdata/small/Encounter/s02-f0001-mother-e1
en-fxlvq5v9oq	https://example.org/cam-testdata/small/Encounter/s02-f0001-father-e2
en-fzvv6gtysy	https://example.org/cam-testdata/small/Encounter/s01-f0004-proband-e1
en-h0f37za8k9	https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e1
en-h1gi961wve	https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e3
en-hgpl44qs2r	https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0005-proband-e2
en-hty32ttirv	https://example.org/cam-testdata/small/Encounter/s01-f0003-proband-e1
en-ianln70jil	https://example.org/cam-testdata/small/Encounter/s02-f0012-proband-e1
en-iuq1y5pok6	https://example.org/cam-testdata/small/Encounter/s02-f0005-proband-e1
en-j4tyrlcsdx	https://example.org/cam-testdata/small/Encounter/s02-f0003-mother-e2
en-jeiqsk3o75	https://example.org/cam-testdata/small/Encounter/s02-f0004-proband-e3
en-jhi9nl200b	https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e5
en-k1vlefv7sl	https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e3
en-knrjk0a1gp	https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e2
en-l299mdx29i	https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e3
en-m7srkh9qay	https://example.org/cam-testdata/small/Encounter/s02-f0001-proband-e2
en-m8g4iq6aze	https://example.org/cam-testdata/small/Encounter/s02-f0004-proband-e2
en-m9b9fyjc49	https://example.org/cam-testdata/small/Encounter/s02-f0003-mother-e1
en-n43dh26vft	https://example.org/cam-testdata/small/Encounter/s02-f0009-proband-e2
en-n6qtvc8xne	https://example.org/cam-testdata/small/Encounter/s02-f0012-mother-e3
en-nv2jnkrhov	https://example.org/cam-testdata/small/Encounter/s02-f0012-mother-e1
en-o3tc9y3r1e	https://example.org/cam-testdata/small/Encounter/s02-f0010-mother-e3
en-p09jfo6uyf	https://example.org/cam-testdata/small/Encounter/s02-f0009-proband-e1
en-p7bwjxjr89	https://example.org/cam-testdata/small/Encounter/s01-f0009-proband-e1
en-piitsol95e	https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e2
en-psdcahprqw	https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e1
en-q129c96jwm	https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e5
en-q1egnr34ll	https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e4
en-qartmoyz85	https://example.org/cam-testdata/small/Encounter/s02-f0011-proband-e3
en-qaspjjc6xk	https://example.org/cam-testdata/small/Encounter/s01-f0006-mother-e1
en-r7bzto7yv0	https://example.org/cam-testdata/small/Encounter/s02-f0011-father-e2
en-r9jmff4gz5	https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e4
en-re5c9kzl4g	https://example.org/cam-testdata/small/Encounter/s02-f0011-proband-e1
en-sihh36j4bo	https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e3
en-snfsdthc3l	https://example.org/cam-testdata/small/Encounter/s01-f0002-proband-e1
en-spobtehzht	https://example.org/cam-testdata/small/Encounter/s02-f0004-mother-e2
en-t16w8ysicm	https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e4
en-t9bwyprx5q	https://example.org/cam-testdata/small/Encounter/s02-f0003-proband-e1
en-tefw9pzcqd	https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e1
en-u7v47av9ah	https://example.org/cam-testdata/small/Encounter/s01-f0011-mother-e3
en-u91g5noeql	https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e1
en-u93vrde8oe	https://example.org/cam-testdata/small/Encounter/s02-f0007-proband-e1
en-ulcinr5rwe	https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e3
en-uoiadmev43	https://example.org/cam-testdata/small/Encounter/s02-f0009-proband-e3
en-utdf30g4sz	https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e5
en-uxkwnqdefb	https://example.org/cam-testdata/small/Encounter/s02-f0011-mother-e2
en-uy3d597ur6	https://example.org/cam-testdata/small/Encounter/s01-f0011-proband-e1
en-vf2xqp0cgw	https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e4
en-vj5z3vr1jp	https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e4
en-vm322d7vf8	https://example.org/cam-testdata/small/Encounter/s02-f0002-mother-e2
en-vnqmkjs6yh	https://example.org/cam-testdata/small/Encounter/s01-f0004-mother-e1
en-vw8088hbev	https://example.org/cam-testdata/small/Encounter/s02-f0012-proband-e2
en-vwr8pv583f	https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e1
en-wk37ruji9h	https://example.org/cam-testdata/small/Encounter/s02-f0003-father-e1
en-wmnvmcugkg	https://example.org/cam-testdata/small/Encounter/s01-f0007-proband-e1
en-ww2ja9pj9i	https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e7
en-x0thwtgjf6	https://example.org/cam-testdata/small/Encounter/s02-f0011-proband-e2
en-x285qbotal	https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e4
en-xjnxwoy1n5	https://example.org/cam-testdata/small/Encounter/s01-f0011-mother-e1
en-xz2hbgwzn6	https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e3
en-xzzexxf6sl	https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e2
en-yy5va4j9ek	https://example.org/cam-testdata/small/Encounter/s01-f0001-proband-e2
en-z37eh1zbah	https://example.org/cam-testdata/small/Encounter/s02-f0003-mother-e3
en-zm09xauzpg	https://example.org/cam-testdata/small/Encounter/s01-f0001-proband-e1
en-zpk2a5e9x0	https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e2
en-zso7zafqqb	https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e6
en-zuhsbjz5wa	https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e2
\.


--
-- Data for Name: encounterdefinition; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounterdefinition (encounter_definition_id, name, description, access_policy_id, study_id) FROM stdin;
pd-1nasrhdjhv	Follow-up visit	\N	co-yly4xno8c0	sd-2lx98atcp0
pd-1xae2rmewt	Baseline visit	\N	co-tam2ciyi45	sd-3s8wpdnf71
pd-58ok1sysct	Follow-up visit	\N	co-tam2ciyi45	sd-3s8wpdnf71
pd-v5mqi1nr9t	Baseline visit	\N	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: encounterdefinition_activity_definition_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) FROM stdin;
pd-1nasrhdjhv	ad-it89pg9x4j
pd-1xae2rmewt	ad-rnprvso173
pd-1xae2rmewt	ad-scd0u18qye
pd-58ok1sysct	ad-rnprvso173
pd-v5mqi1nr9t	ad-azluglneak
pd-v5mqi1nr9t	ad-it89pg9x4j
\.


--
-- Data for Name: encounterdefinition_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.encounterdefinition_external_id (encounterdefinition_encounter_definition_id, external_id) FROM stdin;
pd-1nasrhdjhv	https://example.org/cam-testdata/small/EncounterDefinition/s02-follow-up
pd-1xae2rmewt	https://example.org/cam-testdata/small/EncounterDefinition/s01-baseline
pd-58ok1sysct	https://example.org/cam-testdata/small/EncounterDefinition/s01-follow-up
pd-v5mqi1nr9t	https://example.org/cam-testdata/small/EncounterDefinition/s02-baseline
\.


--
-- Data for Name: family; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) FROM stdin;
gr-16iokvr3dp	CAMO:0000007	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-712cogepvh	CAMO:0000007	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-7xapo2miv7	CAMO:0000003	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-87lzvahybi	CAMO:0000004	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-88gvp0xb9m	CAMO:0000004	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-8rtgm53791	CAMO:0000004	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-9dlpx8yoya	CAMO:0000007	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-a4jmkf3hmb	CAMO:0000007	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-ak7iyas6ix	CAMO:0000004	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-b4m81p6827	CAMO:0000007	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-be10ri4wkd	CAMO:0000007	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-dw1i7se19t	CAMO:0000003	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-fcybny88t1	CAMO:0000007	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-g3m1f955mo	CAMO:0000004	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-i1ue0qin9w	CAMO:0000004	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-lysgrb1kny	CAMO:0000004	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-pjg6syepak	CAMO:0000004	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-r88okq37o0	CAMO:0000007	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-v5ied6g1qi	CAMO:0000007	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-x8t1druio3	CAMO:0000007	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-xogbo0i77i	CAMO:0000004	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-y2o3d7nwvm	CAMO:0000004	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
gr-zf9y99gaje	CAMO:0000004	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
gr-znyuulhgxc	CAMO:0000004	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: family_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.family_external_id (family_family_id, external_id) FROM stdin;
gr-16iokvr3dp	https://example.org/cam-testdata/small/Family/s02-f0005
gr-712cogepvh	https://example.org/cam-testdata/small/Family/s01-f0009
gr-7xapo2miv7	https://example.org/cam-testdata/small/Family/s02-f0010
gr-87lzvahybi	https://example.org/cam-testdata/small/Family/s02-f0011
gr-88gvp0xb9m	https://example.org/cam-testdata/small/Family/s02-f0003
gr-8rtgm53791	https://example.org/cam-testdata/small/Family/s01-f0004
gr-9dlpx8yoya	https://example.org/cam-testdata/small/Family/s01-f0005
gr-a4jmkf3hmb	https://example.org/cam-testdata/small/Family/s01-f0001
gr-ak7iyas6ix	https://example.org/cam-testdata/small/Family/s01-f0006
gr-b4m81p6827	https://example.org/cam-testdata/small/Family/s02-f0007
gr-be10ri4wkd	https://example.org/cam-testdata/small/Family/s02-f0008
gr-dw1i7se19t	https://example.org/cam-testdata/small/Family/s02-f0006
gr-fcybny88t1	https://example.org/cam-testdata/small/Family/s01-f0007
gr-g3m1f955mo	https://example.org/cam-testdata/small/Family/s02-f0009
gr-i1ue0qin9w	https://example.org/cam-testdata/small/Family/s02-f0002
gr-lysgrb1kny	https://example.org/cam-testdata/small/Family/s02-f0001
gr-pjg6syepak	https://example.org/cam-testdata/small/Family/s01-f0002
gr-r88okq37o0	https://example.org/cam-testdata/small/Family/s01-f0012
gr-v5ied6g1qi	https://example.org/cam-testdata/small/Family/s01-f0008
gr-x8t1druio3	https://example.org/cam-testdata/small/Family/s01-f0003
gr-xogbo0i77i	https://example.org/cam-testdata/small/Family/s02-f0012
gr-y2o3d7nwvm	https://example.org/cam-testdata/small/Family/s02-f0004
gr-zf9y99gaje	https://example.org/cam-testdata/small/Family/s01-f0010
gr-znyuulhgxc	https://example.org/cam-testdata/small/Family/s01-f0011
\.


--
-- Data for Name: familymembership; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) FROM stdin;
fmb-0h1ud9othq	gr-87lzvahybi	pt-3heturwy6c	KIN:028	co-yly4xno8c0	sd-2lx98atcp0
fmb-19jm0txal2	gr-i1ue0qin9w	pt-l98koluj11	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-19l0b69lwo	gr-zf9y99gaje	pt-onkaogf9n1	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-1e9c816j69	gr-x8t1druio3	pt-xoyf6cflcc	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-1gmoslzj31	gr-y2o3d7nwvm	pt-0mz8ptoiqy	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-1z1n9lvgfn	gr-xogbo0i77i	pt-wjcidufzz8	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-2a1h6r8s4t	gr-a4jmkf3hmb	pt-lo3ubn20z3	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-2v8tc3c742	gr-g3m1f955mo	pt-hmejx0uz9s	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-47rr1dxfv8	gr-xogbo0i77i	pt-j86rjc1yiy	KIN:028	co-yly4xno8c0	sd-2lx98atcp0
fmb-4s8zym21x2	gr-pjg6syepak	pt-p8lz6kia0j	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-645ct2lh52	gr-dw1i7se19t	pt-ljv5blx4vb	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-7395siu2sf	gr-7xapo2miv7	pt-2qhnztec9g	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-7tj5sgx0cl	gr-88gvp0xb9m	pt-2tcvf9d0mr	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-8k6aved2al	gr-ak7iyas6ix	pt-oic36wj8i0	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-a551f1uznd	gr-be10ri4wkd	pt-fhfb8mfhx3	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-acucu0mlr7	gr-lysgrb1kny	pt-t3ll8jhskm	KIN:028	co-yly4xno8c0	sd-2lx98atcp0
fmb-aq0s0409iw	gr-9dlpx8yoya	pt-ju11ude3rq	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-aqdnt9s7di	gr-y2o3d7nwvm	pt-tyk26seuny	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-bac97kgvz1	gr-zf9y99gaje	pt-m9q9s4y6en	KIN:027	co-tam2ciyi45	sd-3s8wpdnf71
fmb-f0cf4pkxo1	gr-pjg6syepak	pt-223dzfx7g4	KIN:028	co-tam2ciyi45	sd-3s8wpdnf71
fmb-fb8sx5xp2w	gr-88gvp0xb9m	pt-9mylk1ozmd	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-fbh2x0owpl	gr-znyuulhgxc	pt-p9wydbuq5q	KIN:028	co-tam2ciyi45	sd-3s8wpdnf71
fmb-foj6iwy31e	gr-r88okq37o0	pt-z07ixekmp1	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-gcu2axsyml	gr-pjg6syepak	pt-rxqwqab2pf	KIN:027	co-tam2ciyi45	sd-3s8wpdnf71
fmb-htnpraruzm	gr-xogbo0i77i	pt-f39hc6n8dq	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-i9yc7m81k3	gr-zf9y99gaje	pt-72iwinqiw2	KIN:028	co-tam2ciyi45	sd-3s8wpdnf71
fmb-j1twk9vh6h	gr-znyuulhgxc	pt-455yp3stzr	KIN:027	co-tam2ciyi45	sd-3s8wpdnf71
fmb-kealn3jji7	gr-fcybny88t1	pt-sv38knyk22	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-kearvsvcnf	gr-16iokvr3dp	pt-op1524v7uh	KIN:007	co-yly4xno8c0	sd-2lx98atcp0
fmb-ll1j1r93cj	gr-b4m81p6827	pt-0yxamgf21w	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-mqah4kmkj2	gr-ak7iyas6ix	pt-3746e85sta	KIN:027	co-tam2ciyi45	sd-3s8wpdnf71
fmb-od9ird4f2r	gr-7xapo2miv7	pt-2px245swmn	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-oiw1tlq9t8	gr-8rtgm53791	pt-a15eslmrz3	KIN:027	co-tam2ciyi45	sd-3s8wpdnf71
fmb-p2oduyc6co	gr-8rtgm53791	pt-sdhpmoh9yq	KIN:028	co-tam2ciyi45	sd-3s8wpdnf71
fmb-pmm608r1qk	gr-g3m1f955mo	pt-1ohce2h4jo	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-r8dcwt8uq3	gr-16iokvr3dp	pt-vvn9rj70ad	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-rcaf1er3qt	gr-g3m1f955mo	pt-r8x9pj0tys	KIN:028	co-yly4xno8c0	sd-2lx98atcp0
fmb-ri7o0yhrna	gr-88gvp0xb9m	pt-6vj8yjqt9f	KIN:028	co-yly4xno8c0	sd-2lx98atcp0
fmb-rwztb9hd6t	gr-lysgrb1kny	pt-r22hejnzwv	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-s4c5jr384t	gr-87lzvahybi	pt-8737trkhec	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-s5dp11hqt1	gr-87lzvahybi	pt-54i7xpb3so	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-seihbb64hr	gr-lysgrb1kny	pt-q5abjhzige	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-sn9kplil0u	gr-v5ied6g1qi	pt-89rj8wzflm	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-udehbn9w0t	gr-r88okq37o0	pt-k6m1krw8rg	KIN:007	co-tam2ciyi45	sd-3s8wpdnf71
fmb-ufdhq7ld00	gr-712cogepvh	pt-ti0pzgxycp	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-v0cs6po8jz	gr-8rtgm53791	pt-x2oc43ni3s	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
fmb-v56izvo9dp	gr-y2o3d7nwvm	pt-yuolgzovn5	KIN:028	co-yly4xno8c0	sd-2lx98atcp0
fmb-v9i2oxdzkh	gr-i1ue0qin9w	pt-0y0gjl36rz	KIN:027	co-yly4xno8c0	sd-2lx98atcp0
fmb-w200msfqv5	gr-ak7iyas6ix	pt-9gk8jq9c8a	KIN:028	co-tam2ciyi45	sd-3s8wpdnf71
fmb-w9lqdxodc0	gr-dw1i7se19t	pt-pkqb7v1zxd	snomedct:85900004	co-yly4xno8c0	sd-2lx98atcp0
fmb-wgqxxr1vwy	gr-i1ue0qin9w	pt-undm70vrd3	KIN:028	co-yly4xno8c0	sd-2lx98atcp0
fmb-z9wn0q5fyb	gr-znyuulhgxc	pt-e1qowyg6qe	snomedct:85900004	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: familymembership_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familymembership_external_id (familymembership_family_membership_id, external_id) FROM stdin;
fmb-0h1ud9othq	https://example.org/cam-testdata/small/FamilyMembership/s02-f0011-father
fmb-19jm0txal2	https://example.org/cam-testdata/small/FamilyMembership/s02-f0002-proband
fmb-19l0b69lwo	https://example.org/cam-testdata/small/FamilyMembership/s01-f0010-proband
fmb-1e9c816j69	https://example.org/cam-testdata/small/FamilyMembership/s01-f0003-proband
fmb-1gmoslzj31	https://example.org/cam-testdata/small/FamilyMembership/s02-f0004-mother
fmb-1z1n9lvgfn	https://example.org/cam-testdata/small/FamilyMembership/s02-f0012-mother
fmb-2a1h6r8s4t	https://example.org/cam-testdata/small/FamilyMembership/s01-f0001-proband
fmb-2v8tc3c742	https://example.org/cam-testdata/small/FamilyMembership/s02-f0009-proband
fmb-47rr1dxfv8	https://example.org/cam-testdata/small/FamilyMembership/s02-f0012-father
fmb-4s8zym21x2	https://example.org/cam-testdata/small/FamilyMembership/s01-f0002-proband
fmb-645ct2lh52	https://example.org/cam-testdata/small/FamilyMembership/s02-f0006-mother
fmb-7395siu2sf	https://example.org/cam-testdata/small/FamilyMembership/s02-f0010-proband
fmb-7tj5sgx0cl	https://example.org/cam-testdata/small/FamilyMembership/s02-f0003-mother
fmb-8k6aved2al	https://example.org/cam-testdata/small/FamilyMembership/s01-f0006-proband
fmb-a551f1uznd	https://example.org/cam-testdata/small/FamilyMembership/s02-f0008-proband
fmb-acucu0mlr7	https://example.org/cam-testdata/small/FamilyMembership/s02-f0001-father
fmb-aq0s0409iw	https://example.org/cam-testdata/small/FamilyMembership/s01-f0005-proband
fmb-aqdnt9s7di	https://example.org/cam-testdata/small/FamilyMembership/s02-f0004-proband
fmb-bac97kgvz1	https://example.org/cam-testdata/small/FamilyMembership/s01-f0010-mother
fmb-f0cf4pkxo1	https://example.org/cam-testdata/small/FamilyMembership/s01-f0002-father
fmb-fb8sx5xp2w	https://example.org/cam-testdata/small/FamilyMembership/s02-f0003-proband
fmb-fbh2x0owpl	https://example.org/cam-testdata/small/FamilyMembership/s01-f0011-father
fmb-foj6iwy31e	https://example.org/cam-testdata/small/FamilyMembership/s01-f0012-proband
fmb-gcu2axsyml	https://example.org/cam-testdata/small/FamilyMembership/s01-f0002-mother
fmb-htnpraruzm	https://example.org/cam-testdata/small/FamilyMembership/s02-f0012-proband
fmb-i9yc7m81k3	https://example.org/cam-testdata/small/FamilyMembership/s01-f0010-father
fmb-j1twk9vh6h	https://example.org/cam-testdata/small/FamilyMembership/s01-f0011-mother
fmb-kealn3jji7	https://example.org/cam-testdata/small/FamilyMembership/s01-f0007-proband
fmb-kearvsvcnf	https://example.org/cam-testdata/small/FamilyMembership/s02-f0005-sibling
fmb-ll1j1r93cj	https://example.org/cam-testdata/small/FamilyMembership/s02-f0007-proband
fmb-mqah4kmkj2	https://example.org/cam-testdata/small/FamilyMembership/s01-f0006-mother
fmb-od9ird4f2r	https://example.org/cam-testdata/small/FamilyMembership/s02-f0010-mother
fmb-oiw1tlq9t8	https://example.org/cam-testdata/small/FamilyMembership/s01-f0004-mother
fmb-p2oduyc6co	https://example.org/cam-testdata/small/FamilyMembership/s01-f0004-father
fmb-pmm608r1qk	https://example.org/cam-testdata/small/FamilyMembership/s02-f0009-mother
fmb-r8dcwt8uq3	https://example.org/cam-testdata/small/FamilyMembership/s02-f0005-proband
fmb-rcaf1er3qt	https://example.org/cam-testdata/small/FamilyMembership/s02-f0009-father
fmb-ri7o0yhrna	https://example.org/cam-testdata/small/FamilyMembership/s02-f0003-father
fmb-rwztb9hd6t	https://example.org/cam-testdata/small/FamilyMembership/s02-f0001-proband
fmb-s4c5jr384t	https://example.org/cam-testdata/small/FamilyMembership/s02-f0011-mother
fmb-s5dp11hqt1	https://example.org/cam-testdata/small/FamilyMembership/s02-f0011-proband
fmb-seihbb64hr	https://example.org/cam-testdata/small/FamilyMembership/s02-f0001-mother
fmb-sn9kplil0u	https://example.org/cam-testdata/small/FamilyMembership/s01-f0008-proband
fmb-udehbn9w0t	https://example.org/cam-testdata/small/FamilyMembership/s01-f0012-sibling
fmb-ufdhq7ld00	https://example.org/cam-testdata/small/FamilyMembership/s01-f0009-proband
fmb-v0cs6po8jz	https://example.org/cam-testdata/small/FamilyMembership/s01-f0004-proband
fmb-v56izvo9dp	https://example.org/cam-testdata/small/FamilyMembership/s02-f0004-father
fmb-v9i2oxdzkh	https://example.org/cam-testdata/small/FamilyMembership/s02-f0002-mother
fmb-w200msfqv5	https://example.org/cam-testdata/small/FamilyMembership/s01-f0006-father
fmb-w9lqdxodc0	https://example.org/cam-testdata/small/FamilyMembership/s02-f0006-proband
fmb-wgqxxr1vwy	https://example.org/cam-testdata/small/FamilyMembership/s02-f0002-father
fmb-z9wn0q5fyb	https://example.org/cam-testdata/small/FamilyMembership/s01-f0011-proband
\.


--
-- Data for Name: familyrelationship; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) FROM stdin;
fm-1lj60j5ttl	pt-q5abjhzige	KIN:027	pt-r22hejnzwv	co-yly4xno8c0	sd-2lx98atcp0
fm-3901gmhqsd	pt-3heturwy6c	KIN:028	pt-54i7xpb3so	co-yly4xno8c0	sd-2lx98atcp0
fm-4oijefqmp3	pt-0mz8ptoiqy	KIN:027	pt-tyk26seuny	co-yly4xno8c0	sd-2lx98atcp0
fm-7bibs9inmb	pt-k6m1krw8rg	KIN:007	pt-z07ixekmp1	co-tam2ciyi45	sd-3s8wpdnf71
fm-8a3mbp8l40	pt-72iwinqiw2	KIN:028	pt-onkaogf9n1	co-tam2ciyi45	sd-3s8wpdnf71
fm-9vbnj46o1c	pt-455yp3stzr	KIN:027	pt-e1qowyg6qe	co-tam2ciyi45	sd-3s8wpdnf71
fm-aplnnz3kfr	pt-3746e85sta	KIN:027	pt-oic36wj8i0	co-tam2ciyi45	sd-3s8wpdnf71
fm-apr0azc6vx	pt-a15eslmrz3	KIN:027	pt-x2oc43ni3s	co-tam2ciyi45	sd-3s8wpdnf71
fm-bckizjmffy	pt-223dzfx7g4	KIN:028	pt-p8lz6kia0j	co-tam2ciyi45	sd-3s8wpdnf71
fm-btaroulsv9	pt-8737trkhec	KIN:027	pt-54i7xpb3so	co-yly4xno8c0	sd-2lx98atcp0
fm-cpi2c0rx3r	pt-2tcvf9d0mr	KIN:027	pt-9mylk1ozmd	co-yly4xno8c0	sd-2lx98atcp0
fm-dn0zys7hkb	pt-9gk8jq9c8a	KIN:028	pt-oic36wj8i0	co-tam2ciyi45	sd-3s8wpdnf71
fm-fbqm5oltat	pt-op1524v7uh	KIN:007	pt-vvn9rj70ad	co-yly4xno8c0	sd-2lx98atcp0
fm-ka758mnupm	pt-p9wydbuq5q	KIN:028	pt-e1qowyg6qe	co-tam2ciyi45	sd-3s8wpdnf71
fm-kr1crfqeuw	pt-j86rjc1yiy	KIN:028	pt-f39hc6n8dq	co-yly4xno8c0	sd-2lx98atcp0
fm-lapxao03ag	pt-yuolgzovn5	KIN:028	pt-tyk26seuny	co-yly4xno8c0	sd-2lx98atcp0
fm-m2rnu0b4ir	pt-t3ll8jhskm	KIN:028	pt-r22hejnzwv	co-yly4xno8c0	sd-2lx98atcp0
fm-mly6z9jgej	pt-r8x9pj0tys	KIN:028	pt-hmejx0uz9s	co-yly4xno8c0	sd-2lx98atcp0
fm-ndbzvpv2la	pt-ljv5blx4vb	KIN:027	pt-pkqb7v1zxd	co-yly4xno8c0	sd-2lx98atcp0
fm-r99cdt95tz	pt-m9q9s4y6en	KIN:027	pt-onkaogf9n1	co-tam2ciyi45	sd-3s8wpdnf71
fm-ru8zfg6off	pt-1ohce2h4jo	KIN:027	pt-hmejx0uz9s	co-yly4xno8c0	sd-2lx98atcp0
fm-sx5k4wr5vf	pt-rxqwqab2pf	KIN:027	pt-p8lz6kia0j	co-tam2ciyi45	sd-3s8wpdnf71
fm-sz5nqpfy67	pt-sdhpmoh9yq	KIN:028	pt-x2oc43ni3s	co-tam2ciyi45	sd-3s8wpdnf71
fm-uio40fwh2o	pt-undm70vrd3	KIN:028	pt-l98koluj11	co-yly4xno8c0	sd-2lx98atcp0
fm-uwm6v2w9gs	pt-0y0gjl36rz	KIN:027	pt-l98koluj11	co-yly4xno8c0	sd-2lx98atcp0
fm-wekrzatifn	pt-2px245swmn	KIN:027	pt-2qhnztec9g	co-yly4xno8c0	sd-2lx98atcp0
fm-xveksgydqr	pt-6vj8yjqt9f	KIN:028	pt-9mylk1ozmd	co-yly4xno8c0	sd-2lx98atcp0
fm-z7ay4qx9oc	pt-wjcidufzz8	KIN:027	pt-f39hc6n8dq	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: familyrelationship_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) FROM stdin;
fm-1lj60j5ttl	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0001-mother-of-proband
fm-3901gmhqsd	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0011-father-of-proband
fm-4oijefqmp3	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0004-mother-of-proband
fm-7bibs9inmb	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0012-sibling-of-proband
fm-8a3mbp8l40	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0010-father-of-proband
fm-9vbnj46o1c	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0011-mother-of-proband
fm-aplnnz3kfr	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0006-mother-of-proband
fm-apr0azc6vx	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0004-mother-of-proband
fm-bckizjmffy	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0002-father-of-proband
fm-btaroulsv9	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0011-mother-of-proband
fm-cpi2c0rx3r	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0003-mother-of-proband
fm-dn0zys7hkb	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0006-father-of-proband
fm-fbqm5oltat	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0005-sibling-of-proband
fm-ka758mnupm	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0011-father-of-proband
fm-kr1crfqeuw	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0012-father-of-proband
fm-lapxao03ag	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0004-father-of-proband
fm-m2rnu0b4ir	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0001-father-of-proband
fm-mly6z9jgej	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0009-father-of-proband
fm-ndbzvpv2la	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0006-mother-of-proband
fm-r99cdt95tz	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0010-mother-of-proband
fm-ru8zfg6off	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0009-mother-of-proband
fm-sx5k4wr5vf	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0002-mother-of-proband
fm-sz5nqpfy67	https://example.org/cam-testdata/small/FamilyRelationship/s01-f0004-father-of-proband
fm-uio40fwh2o	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0002-father-of-proband
fm-uwm6v2w9gs	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0002-mother-of-proband
fm-wekrzatifn	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0010-mother-of-proband
fm-xveksgydqr	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0003-father-of-proband
fm-z7ay4qx9oc	https://example.org/cam-testdata/small/FamilyRelationship/s02-f0012-mother-of-proband
\.


--
-- Data for Name: file; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) FROM stdin;
dr-1edr5zycs7	co-yly4xno8c0	s02-returning-s01-f0005-proband-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	736607084	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-3ay88rjpq7	co-tam2ciyi45	s01-f0002-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	269148449	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-4i1ocaghm9	co-tam2ciyi45	s01-f0002-proband-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	1082029030	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-4x0djz0v9g	co-tam2ciyi45	s01-f0011-mother-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	1832084879	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-57nzhcprk0	co-yly4xno8c0	s02-returning-s01-f0005-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1759646869	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-5u4yj6t1qz	co-tam2ciyi45	s01-f0002-joint-vcf.vcf.gz	.vcf.gz	edam:topic_0199	edam:data_3498	edam:format_3016	241393766	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-6rz35r1dcn	co-yly4xno8c0	s02-f0002-father-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	2030818155	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-7cmrrchrb2	co-yly4xno8c0	s02-f0004-father-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1617726871	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-9gn7m31rwj	co-yly4xno8c0	s02-f0002-joint-vcf.vcf.gz	.vcf.gz	edam:topic_0199	edam:data_3498	edam:format_3016	3867325	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-a5t68p77a3	co-tam2ciyi45	s01-f0012-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	63999109	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-a646k39w4v	co-yly4xno8c0	s02-f0004-father-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	1394903401	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-am7lr2y8ef	co-yly4xno8c0	s02-f0012-father-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1630338093	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-ay99mw28h9	co-tam2ciyi45	s01-f0003-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	2131530439	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-bwpj4xsv97	co-yly4xno8c0	s02-f0012-father-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	2000687111	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-czqmekc4k9	co-yly4xno8c0	s02-f0003-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1824847113	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-da1l8qnc4u	co-yly4xno8c0	s02-f0001-proband-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	1822986074	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-dv899gzt40	co-yly4xno8c0	s02-f0008-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1818952457	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-fb5r2gqpkq	co-yly4xno8c0	s02-f0003-proband-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	1466986413	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-fdxdtru8l2	co-tam2ciyi45	s01-f0004-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1191594557	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-fpe7cm9118	co-tam2ciyi45	s01-f0002-mother-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	29118500	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-gfqyfal0g4	co-yly4xno8c0	s02-f0001-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1164088167	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-h3cznz0cii	co-tam2ciyi45	s01-f0012-proband-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	1318102054	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-i5ngklk1au	co-yly4xno8c0	s02-f0011-father-hifi-reads.hifi_reads.bam	.hifi_reads.bam	edam:topic_3168	edam:data_3494	edam:format_2572	1416525817	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-jttmffjdeu	co-yly4xno8c0	s02-f0011-father-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1973164776	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-ko8n1f4o85	co-yly4xno8c0	s02-f0009-father-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	293628947	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-kxejd1xust	co-yly4xno8c0	s02-f0012-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1149591326	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-l2tutwpe1u	co-tam2ciyi45	s01-f0006-father-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	722882313	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-l4caxcumdx	co-yly4xno8c0	s02-f0002-mother-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1615136916	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-lb7czn3uvn	co-yly4xno8c0	s02-f0003-mother-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	1296731329	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-lfd2ffwz7e	co-yly4xno8c0	s02-f0004-proband-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	2031400197	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-lix3bceyj5	co-yly4xno8c0	s02-clinical.tsv	.tsv	edam:topic_0625	\N	edam:format_3475	1990331037	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-m3hvhbjfcp	co-tam2ciyi45	s01-f0004-proband-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	615771525	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-mkn4epe5c0	co-yly4xno8c0	s02-f0008-proband-hifi-reads.hifi_reads.bam	.hifi_reads.bam	edam:topic_3168	edam:data_3494	edam:format_2572	1581814137	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-nt2q04ykzv	co-yly4xno8c0	s02-f0005-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	617469313	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-p5qqgqi01e	co-tam2ciyi45	s01-f0006-father-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	755115238	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-pasezan1az	co-tam2ciyi45	s01-clinical.tsv	.tsv	edam:topic_0625	\N	edam:format_3475	806508016	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-pl4h7luiyj	co-yly4xno8c0	s02-f0012-joint-vcf.vcf.gz	.vcf.gz	edam:topic_0199	edam:data_3498	edam:format_3016	425507732	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-q8dppwlx74	co-yly4xno8c0	s02-f0010-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1976321380	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-r0ne5bv7k4	co-tam2ciyi45	s01-f0011-mother-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	469739612	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-rqz27f28ok	co-tam2ciyi45	s01-f0012-proband-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	2084914281	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-rthti3h8qh	co-yly4xno8c0	s02-f0012-mother-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1203977945	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-s6g0aglj4v	co-yly4xno8c0	s02-returning-s01-f0011-proband-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	1955360799	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-u9la8l8rae	co-yly4xno8c0	s02-f0004-joint-vcf.vcf.gz	.vcf.gz	edam:topic_0199	edam:data_3498	edam:format_3016	1355106419	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-vqp87va56v	co-yly4xno8c0	s02-f0004-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	229597494	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-w6fcc1x2x3	co-tam2ciyi45	s01-f0011-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	906440326	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-wjooqqfn1g	co-yly4xno8c0	s02-f0006-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	1204933874	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-wyy6htjq29	co-yly4xno8c0	s02-f0003-father-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	935296599	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-yayajfc9i6	co-yly4xno8c0	s02-f0002-proband-hifi-reads.hifi_reads.bam	.hifi_reads.bam	edam:topic_3168	edam:data_3494	edam:format_2572	433753254	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-yfikl8pkvb	co-yly4xno8c0	s02-f0011-proband-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	2024808694	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-yquublihfe	co-tam2ciyi45	s01-f0002-proband-snp-array.idat	.idat	edam:topic_2885	edam:data_3110	edam:format_3578	80090011	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
dr-z2ep1dtny2	co-yly4xno8c0	s02-f0010-proband-rnaseq-bam.bam	.bam	edam:topic_3170	edam:data_0863	edam:format_2572	1665609441	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
dr-zmk9npxmdg	co-yly4xno8c0	s02-f0002-proband-cram.cram	.cram	edam:topic_3673	edam:data_0863	edam:format_3462	182732917	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: file_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_external_id (file_file_id, external_id) FROM stdin;
dr-1edr5zycs7	https://example.org/cam-testdata/small/File/s02-returning-s01-f0005-proband-rnaseq-bam
dr-3ay88rjpq7	https://example.org/cam-testdata/small/File/s01-f0002-proband-cram
dr-4i1ocaghm9	https://example.org/cam-testdata/small/File/s01-f0002-proband-rnaseq-bam
dr-4x0djz0v9g	https://example.org/cam-testdata/small/File/s01-f0011-mother-snp-array
dr-57nzhcprk0	https://example.org/cam-testdata/small/File/s02-returning-s01-f0005-proband-cram
dr-5u4yj6t1qz	https://example.org/cam-testdata/small/File/s01-f0002-joint-vcf
dr-6rz35r1dcn	https://example.org/cam-testdata/small/File/s02-f0002-father-cram
dr-7cmrrchrb2	https://example.org/cam-testdata/small/File/s02-f0004-father-cram
dr-9gn7m31rwj	https://example.org/cam-testdata/small/File/s02-f0002-joint-vcf
dr-a5t68p77a3	https://example.org/cam-testdata/small/File/s01-f0012-proband-cram
dr-a646k39w4v	https://example.org/cam-testdata/small/File/s02-f0004-father-rnaseq-bam
dr-am7lr2y8ef	https://example.org/cam-testdata/small/File/s02-f0012-father-cram
dr-ay99mw28h9	https://example.org/cam-testdata/small/File/s01-f0003-proband-cram
dr-bwpj4xsv97	https://example.org/cam-testdata/small/File/s02-f0012-father-snp-array
dr-czqmekc4k9	https://example.org/cam-testdata/small/File/s02-f0003-proband-cram
dr-da1l8qnc4u	https://example.org/cam-testdata/small/File/s02-f0001-proband-snp-array
dr-dv899gzt40	https://example.org/cam-testdata/small/File/s02-f0008-proband-cram
dr-fb5r2gqpkq	https://example.org/cam-testdata/small/File/s02-f0003-proband-rnaseq-bam
dr-fdxdtru8l2	https://example.org/cam-testdata/small/File/s01-f0004-proband-cram
dr-fpe7cm9118	https://example.org/cam-testdata/small/File/s01-f0002-mother-cram
dr-gfqyfal0g4	https://example.org/cam-testdata/small/File/s02-f0001-proband-cram
dr-h3cznz0cii	https://example.org/cam-testdata/small/File/s01-f0012-proband-snp-array
dr-i5ngklk1au	https://example.org/cam-testdata/small/File/s02-f0011-father-hifi-reads
dr-jttmffjdeu	https://example.org/cam-testdata/small/File/s02-f0011-father-cram
dr-ko8n1f4o85	https://example.org/cam-testdata/small/File/s02-f0009-father-cram
dr-kxejd1xust	https://example.org/cam-testdata/small/File/s02-f0012-proband-cram
dr-l2tutwpe1u	https://example.org/cam-testdata/small/File/s01-f0006-father-cram
dr-l4caxcumdx	https://example.org/cam-testdata/small/File/s02-f0002-mother-cram
dr-lb7czn3uvn	https://example.org/cam-testdata/small/File/s02-f0003-mother-rnaseq-bam
dr-lfd2ffwz7e	https://example.org/cam-testdata/small/File/s02-f0004-proband-snp-array
dr-lix3bceyj5	https://example.org/cam-testdata/small/File/s02-clinical
dr-m3hvhbjfcp	https://example.org/cam-testdata/small/File/s01-f0004-proband-snp-array
dr-mkn4epe5c0	https://example.org/cam-testdata/small/File/s02-f0008-proband-hifi-reads
dr-nt2q04ykzv	https://example.org/cam-testdata/small/File/s02-f0005-proband-cram
dr-p5qqgqi01e	https://example.org/cam-testdata/small/File/s01-f0006-father-rnaseq-bam
dr-pasezan1az	https://example.org/cam-testdata/small/File/s01-clinical
dr-pl4h7luiyj	https://example.org/cam-testdata/small/File/s02-f0012-joint-vcf
dr-q8dppwlx74	https://example.org/cam-testdata/small/File/s02-f0010-proband-cram
dr-r0ne5bv7k4	https://example.org/cam-testdata/small/File/s01-f0011-mother-rnaseq-bam
dr-rqz27f28ok	https://example.org/cam-testdata/small/File/s01-f0012-proband-rnaseq-bam
dr-rthti3h8qh	https://example.org/cam-testdata/small/File/s02-f0012-mother-cram
dr-s6g0aglj4v	https://example.org/cam-testdata/small/File/s02-returning-s01-f0011-proband-snp-array
dr-u9la8l8rae	https://example.org/cam-testdata/small/File/s02-f0004-joint-vcf
dr-vqp87va56v	https://example.org/cam-testdata/small/File/s02-f0004-proband-cram
dr-w6fcc1x2x3	https://example.org/cam-testdata/small/File/s01-f0011-proband-cram
dr-wjooqqfn1g	https://example.org/cam-testdata/small/File/s02-f0006-proband-cram
dr-wyy6htjq29	https://example.org/cam-testdata/small/File/s02-f0003-father-cram
dr-yayajfc9i6	https://example.org/cam-testdata/small/File/s02-f0002-proband-hifi-reads
dr-yfikl8pkvb	https://example.org/cam-testdata/small/File/s02-f0011-proband-rnaseq-bam
dr-yquublihfe	https://example.org/cam-testdata/small/File/s01-f0002-proband-snp-array
dr-z2ep1dtny2	https://example.org/cam-testdata/small/File/s02-f0010-proband-rnaseq-bam
dr-zmk9npxmdg	https://example.org/cam-testdata/small/File/s02-f0002-proband-cram
\.


--
-- Data for Name: file_hash; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_hash (file_file_id, hash_id) FROM stdin;
dr-1edr5zycs7	718043767
dr-3ay88rjpq7	1646318231
dr-3ay88rjpq7	454235717
dr-4i1ocaghm9	597792039
dr-4x0djz0v9g	140940035
dr-57nzhcprk0	1265009556
dr-5u4yj6t1qz	1811443486
dr-6rz35r1dcn	998471853
dr-7cmrrchrb2	610082337
dr-9gn7m31rwj	918934343
dr-a5t68p77a3	897388706
dr-a646k39w4v	1103332127
dr-am7lr2y8ef	2648435
dr-ay99mw28h9	5831559
dr-bwpj4xsv97	888202545
dr-czqmekc4k9	818513915
dr-da1l8qnc4u	1199321690
dr-dv899gzt40	100398029
dr-fb5r2gqpkq	1343341539
dr-fdxdtru8l2	698577365
dr-fpe7cm9118	38094842
dr-gfqyfal0g4	1713912543
dr-h3cznz0cii	2074631325
dr-i5ngklk1au	1789807970
dr-jttmffjdeu	1857147887
dr-ko8n1f4o85	253728629
dr-kxejd1xust	501180582
dr-l2tutwpe1u	407092195
dr-l4caxcumdx	1134906529
dr-l4caxcumdx	1310446253
dr-lb7czn3uvn	1678423249
dr-lfd2ffwz7e	281343037
dr-lix3bceyj5	564956558
dr-m3hvhbjfcp	540734665
dr-mkn4epe5c0	1709197861
dr-nt2q04ykzv	1456863985
dr-p5qqgqi01e	46272352
dr-pasezan1az	1871384782
dr-pl4h7luiyj	884686414
dr-q8dppwlx74	1448894435
dr-r0ne5bv7k4	865944501
dr-rqz27f28ok	528903536
dr-rthti3h8qh	241957505
dr-s6g0aglj4v	2097829642
dr-u9la8l8rae	1544623169
dr-vqp87va56v	549134048
dr-vqp87va56v	953888607
dr-w6fcc1x2x3	166049792
dr-w6fcc1x2x3	499796144
dr-wjooqqfn1g	226023833
dr-wjooqqfn1g	526448442
dr-wyy6htjq29	1590602476
dr-yayajfc9i6	621880040
dr-yfikl8pkvb	793094578
dr-yquublihfe	1736106584
dr-z2ep1dtny2	1643754301
dr-zmk9npxmdg	73171820
\.


--
-- Data for Name: file_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_sample_id (file_file_id, sample_id_sample_id) FROM stdin;
dr-1edr5zycs7	bs-y8mi9al2z2
dr-3ay88rjpq7	bs-mkwfg60t6o
dr-4i1ocaghm9	bs-8w1pmyml8t
dr-4x0djz0v9g	bs-21qpxwci7x
dr-57nzhcprk0	bs-2lujybqhao
dr-5u4yj6t1qz	bs-fpd4arpkia
dr-5u4yj6t1qz	bs-mkwfg60t6o
dr-6rz35r1dcn	bs-zznq3y70wq
dr-7cmrrchrb2	bs-4738chr6tm
dr-9gn7m31rwj	bs-aq1hmsfl13
dr-9gn7m31rwj	bs-xl9a6llxio
dr-9gn7m31rwj	bs-zznq3y70wq
dr-a5t68p77a3	bs-20483amku9
dr-a646k39w4v	bs-lvyp2a2swe
dr-am7lr2y8ef	bs-c9m3animcq
dr-ay99mw28h9	bs-bm46zush6y
dr-bwpj4xsv97	bs-c9m3animcq
dr-czqmekc4k9	bs-7i4ai02qm7
dr-da1l8qnc4u	bs-ownnxjyr9y
dr-dv899gzt40	bs-pu48nhp9on
dr-fb5r2gqpkq	bs-8yrxmmgyc3
dr-fdxdtru8l2	bs-4ez6za4vnj
dr-fpe7cm9118	bs-fpd4arpkia
dr-gfqyfal0g4	bs-ownnxjyr9y
dr-h3cznz0cii	bs-20483amku9
dr-i5ngklk1au	bs-x12ulavrim
dr-jttmffjdeu	bs-x12ulavrim
dr-ko8n1f4o85	bs-k29u6tlui0
dr-kxejd1xust	bs-qfaoo63s3j
dr-l2tutwpe1u	bs-po7nbit95v
dr-l4caxcumdx	bs-aq1hmsfl13
dr-lb7czn3uvn	bs-z08ja02mb2
dr-lfd2ffwz7e	bs-08dyug60bv
dr-m3hvhbjfcp	bs-4ez6za4vnj
dr-mkn4epe5c0	bs-pu48nhp9on
dr-nt2q04ykzv	bs-5rgzjle102
dr-p5qqgqi01e	bs-mmwh4u6xgb
dr-pl4h7luiyj	bs-c9m3animcq
dr-pl4h7luiyj	bs-debyobor67
dr-pl4h7luiyj	bs-qfaoo63s3j
dr-q8dppwlx74	bs-qm0dlp7ik5
dr-r0ne5bv7k4	bs-xfa4h8iruu
dr-rqz27f28ok	bs-q5a6b9u1zn
dr-rthti3h8qh	bs-debyobor67
dr-s6g0aglj4v	bs-xtttky72oh
dr-u9la8l8rae	bs-08dyug60bv
dr-u9la8l8rae	bs-4738chr6tm
dr-vqp87va56v	bs-08dyug60bv
dr-w6fcc1x2x3	bs-i68v99tbwy
dr-wjooqqfn1g	bs-o1smndjojs
dr-wyy6htjq29	bs-8oa86ma9ot
dr-yayajfc9i6	bs-xl9a6llxio
dr-yfikl8pkvb	bs-wjfv7ftvkq
dr-yquublihfe	bs-mkwfg60t6o
dr-z2ep1dtny2	bs-fgxpylqpw2
dr-zmk9npxmdg	bs-xl9a6llxio
\.


--
-- Data for Name: file_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.file_subject_id (file_file_id, subject_id_subject_id) FROM stdin;
dr-1edr5zycs7	pt-g7k8bawahu
dr-3ay88rjpq7	pt-p8lz6kia0j
dr-4i1ocaghm9	pt-p8lz6kia0j
dr-4x0djz0v9g	pt-455yp3stzr
dr-57nzhcprk0	pt-g7k8bawahu
dr-5u4yj6t1qz	pt-p8lz6kia0j
dr-5u4yj6t1qz	pt-rxqwqab2pf
dr-6rz35r1dcn	pt-undm70vrd3
dr-7cmrrchrb2	pt-yuolgzovn5
dr-9gn7m31rwj	pt-0y0gjl36rz
dr-9gn7m31rwj	pt-l98koluj11
dr-9gn7m31rwj	pt-undm70vrd3
dr-a5t68p77a3	pt-z07ixekmp1
dr-a646k39w4v	pt-yuolgzovn5
dr-am7lr2y8ef	pt-j86rjc1yiy
dr-ay99mw28h9	pt-xoyf6cflcc
dr-bwpj4xsv97	pt-j86rjc1yiy
dr-czqmekc4k9	pt-9mylk1ozmd
dr-da1l8qnc4u	pt-r22hejnzwv
dr-dv899gzt40	pt-fhfb8mfhx3
dr-fb5r2gqpkq	pt-9mylk1ozmd
dr-fdxdtru8l2	pt-x2oc43ni3s
dr-fpe7cm9118	pt-rxqwqab2pf
dr-gfqyfal0g4	pt-r22hejnzwv
dr-h3cznz0cii	pt-z07ixekmp1
dr-i5ngklk1au	pt-3heturwy6c
dr-jttmffjdeu	pt-3heturwy6c
dr-ko8n1f4o85	pt-r8x9pj0tys
dr-kxejd1xust	pt-f39hc6n8dq
dr-l2tutwpe1u	pt-9gk8jq9c8a
dr-l4caxcumdx	pt-0y0gjl36rz
dr-lb7czn3uvn	pt-2tcvf9d0mr
dr-lfd2ffwz7e	pt-tyk26seuny
dr-lix3bceyj5	pt-0mz8ptoiqy
dr-lix3bceyj5	pt-0y0gjl36rz
dr-lix3bceyj5	pt-0yxamgf21w
dr-lix3bceyj5	pt-1ohce2h4jo
dr-lix3bceyj5	pt-2px245swmn
dr-lix3bceyj5	pt-2qhnztec9g
dr-lix3bceyj5	pt-2tcvf9d0mr
dr-lix3bceyj5	pt-3heturwy6c
dr-lix3bceyj5	pt-54i7xpb3so
dr-lix3bceyj5	pt-6vj8yjqt9f
dr-lix3bceyj5	pt-8737trkhec
dr-lix3bceyj5	pt-9mylk1ozmd
dr-lix3bceyj5	pt-f39hc6n8dq
dr-lix3bceyj5	pt-fhfb8mfhx3
dr-lix3bceyj5	pt-g7k8bawahu
dr-lix3bceyj5	pt-hmejx0uz9s
dr-lix3bceyj5	pt-j86rjc1yiy
dr-lix3bceyj5	pt-l98koluj11
dr-lix3bceyj5	pt-ljkuzx3y8h
dr-lix3bceyj5	pt-ljv5blx4vb
dr-lix3bceyj5	pt-pkqb7v1zxd
dr-lix3bceyj5	pt-q5abjhzige
dr-lix3bceyj5	pt-r22hejnzwv
dr-lix3bceyj5	pt-r8x9pj0tys
dr-lix3bceyj5	pt-t3ll8jhskm
dr-lix3bceyj5	pt-tyk26seuny
dr-lix3bceyj5	pt-undm70vrd3
dr-lix3bceyj5	pt-vvn9rj70ad
dr-lix3bceyj5	pt-wjcidufzz8
dr-lix3bceyj5	pt-yuolgzovn5
dr-m3hvhbjfcp	pt-x2oc43ni3s
dr-mkn4epe5c0	pt-fhfb8mfhx3
dr-nt2q04ykzv	pt-vvn9rj70ad
dr-p5qqgqi01e	pt-9gk8jq9c8a
dr-pasezan1az	pt-223dzfx7g4
dr-pasezan1az	pt-3746e85sta
dr-pasezan1az	pt-455yp3stzr
dr-pasezan1az	pt-72iwinqiw2
dr-pasezan1az	pt-89rj8wzflm
dr-pasezan1az	pt-9gk8jq9c8a
dr-pasezan1az	pt-a15eslmrz3
dr-pasezan1az	pt-e1qowyg6qe
dr-pasezan1az	pt-ju11ude3rq
dr-pasezan1az	pt-lo3ubn20z3
dr-pasezan1az	pt-m9q9s4y6en
dr-pasezan1az	pt-oic36wj8i0
dr-pasezan1az	pt-onkaogf9n1
dr-pasezan1az	pt-p8lz6kia0j
dr-pasezan1az	pt-p9wydbuq5q
dr-pasezan1az	pt-rxqwqab2pf
dr-pasezan1az	pt-sdhpmoh9yq
dr-pasezan1az	pt-sv38knyk22
dr-pasezan1az	pt-ti0pzgxycp
dr-pasezan1az	pt-x2oc43ni3s
dr-pasezan1az	pt-xoyf6cflcc
dr-pasezan1az	pt-z07ixekmp1
dr-pl4h7luiyj	pt-f39hc6n8dq
dr-pl4h7luiyj	pt-j86rjc1yiy
dr-pl4h7luiyj	pt-wjcidufzz8
dr-q8dppwlx74	pt-2qhnztec9g
dr-r0ne5bv7k4	pt-455yp3stzr
dr-rqz27f28ok	pt-z07ixekmp1
dr-rthti3h8qh	pt-wjcidufzz8
dr-s6g0aglj4v	pt-ljkuzx3y8h
dr-u9la8l8rae	pt-tyk26seuny
dr-u9la8l8rae	pt-yuolgzovn5
dr-vqp87va56v	pt-tyk26seuny
dr-w6fcc1x2x3	pt-e1qowyg6qe
dr-wjooqqfn1g	pt-pkqb7v1zxd
dr-wyy6htjq29	pt-6vj8yjqt9f
dr-yayajfc9i6	pt-l98koluj11
dr-yfikl8pkvb	pt-54i7xpb3so
dr-yquublihfe	pt-p8lz6kia0j
dr-z2ep1dtny2	pt-2qhnztec9g
dr-zmk9npxmdg	pt-l98koluj11
\.


--
-- Data for Name: genomicsassay; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) FROM stdin;
1004	422.8	43.08	150	\N	LIB-S02-F0004-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	622497018	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H4S0BDSXY	2	\N	di-0dku7utnnn	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1016	399.3	36.5	150	\N	LIB-S02-F0012-MOTHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	770307701	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H254RDSXY	3	\N	di-1spnpbvtso	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1176	421.8	36.82	150	\N	LIB-S02-F0012-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	616266139	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H5AMFDSXY	1	\N	di-25ehssr86c	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1084	400.7	39.08	150	\N	LIB-S01-F0002-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	488546567	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H6JHADSXY	1	\N	di-34ao57nmnq	OBI:0002117	\N	ad-9xi4otnkl6	co-tam2ciyi45	sd-3s8wpdnf71
960	403	39.48	150	\N	LIB-S01-F0006-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	529919243	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HUN2QDSXY	3	\N	di-48730kokyp	OBI:0002117	\N	ad-9xi4otnkl6	co-tam2ciyi45	sd-3s8wpdnf71
1137	380.2	32.67	150	\N	LIB-S02-F0003-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	740044746	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HYC97DSXY	3	\N	di-7mkg18ca72	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1153	430.6	34.47	150	\N	LIB-S01-F0011-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	783900986	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HZMXEDSXY	2	\N	di-bjm3lstvjk	OBI:0002117	\N	ad-9xi4otnkl6	co-tam2ciyi45	sd-3s8wpdnf71
1176	430.4	31.64	150	\N	LIB-S02-F0010-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	413216511	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HUNP5DSXY	3	\N	di-br21k7zuna	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1146	384.6	37.05	150	\N	LIB-S02-F0001-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	830680872	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HN7WSDSXY	2	\N	di-bruv702mlq	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
963	427.7	43.85	150	\N	LIB-S02-F0008-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	854968816	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HCTC2DSXY	3	\N	di-cgj44o5utp	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1109	402.9	38.85	150	\N	LIB-S02-F0012-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	515054260	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H2FE7DSXY	1	\N	di-chjks71yts	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
989	392.9	30.33	150	\N	LIB-S01-F0004-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	740363473	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HT1EQDSXY	2	\N	di-firw2yrr6p	OBI:0002117	\N	ad-9xi4otnkl6	co-tam2ciyi45	sd-3s8wpdnf71
1186	456.6	41.56	150	\N	LIB-S02-F0011-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	803179943	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HU0MWDSXY	1	\N	di-fto7s7q4tl	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
954	430.6	36.04	150	\N	LIB-S02-F0006-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	735808473	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H82XRDSXY	2	\N	di-g12ozs6dqx	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1003	441	34.97	150	\N	LIB-S02-F0003-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	790731596	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HG327DSXY	1	\N	di-g8y9nnmgql	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1052	441.7	35.11	150	\N	LIB-S02-F0009-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	701341489	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HN2K4DSXY	2	\N	di-iu2ppejj5j	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1113	388.7	32.53	150	\N	LIB-S02-RETURNING-S01-F0005-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	722296859	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HC2M0DSXY	1	\N	di-l8nqjq5rtc	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
937	452.9	37.67	150	\N	LIB-S02-F0002-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	412134604	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H9P4FDSXY	1	\N	di-luqa2rjvrf	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
911	434.7	33.19	150	\N	LIB-S01-F0002-MOTHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	714338469	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HZVSCDSXY	2	\N	di-n90gaezge3	OBI:0002117	\N	ad-9xi4otnkl6	co-tam2ciyi45	sd-3s8wpdnf71
1014	424.1	30.26	150	\N	LIB-S02-F0005-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	580555849	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HJ803DSXY	3	\N	di-ntkzgdlb44	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1008	448.8	31.43	150	\N	LIB-S02-F0002-FATHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	721433111	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HH89WDSXY	3	\N	di-qxj69yihiy	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1059	384.3	44.38	150	\N	LIB-S02-F0004-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	620230217	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H8TJ6DSXY	3	\N	di-rijsqtfmyl	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
1126	384.4	39.86	150	\N	LIB-S01-F0012-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	762036516	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H4NQDDSXY	3	\N	di-rojmiyaaas	OBI:0002117	\N	ad-9xi4otnkl6	co-tam2ciyi45	sd-3s8wpdnf71
1042	410.8	38.44	150	\N	LIB-S01-F0003-PROBAND-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	419390634	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	HVG4DDSXY	4	\N	di-sq6fmdk6yr	OBI:0002117	\N	ad-9xi4otnkl6	co-tam2ciyi45	sd-3s8wpdnf71
921	427.5	38.44	150	\N	LIB-S02-F0002-MOTHER-WGS	NCIT:C101294	t	NCIT:C146817	OBI:0002129	629336193	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	H7RD6DSXY	2	\N	di-xktzywg9an	OBI:0002117	\N	ad-4b1di32cvz	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: genomicsassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) FROM stdin;
di-0dku7utnnn	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0004-father-wgs
di-1spnpbvtso	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0012-mother-wgs
di-25ehssr86c	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0012-proband-wgs
di-34ao57nmnq	https://example.org/cam-testdata/small/GenomicsAssay/s01-f0002-proband-wgs
di-48730kokyp	https://example.org/cam-testdata/small/GenomicsAssay/s01-f0006-father-wgs
di-7mkg18ca72	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0003-proband-wgs
di-bjm3lstvjk	https://example.org/cam-testdata/small/GenomicsAssay/s01-f0011-proband-wgs
di-br21k7zuna	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0010-proband-wgs
di-bruv702mlq	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0001-proband-wgs
di-cgj44o5utp	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0008-proband-wgs
di-chjks71yts	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0012-father-wgs
di-firw2yrr6p	https://example.org/cam-testdata/small/GenomicsAssay/s01-f0004-proband-wgs
di-fto7s7q4tl	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0011-father-wgs
di-g12ozs6dqx	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0006-proband-wgs
di-g8y9nnmgql	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0003-father-wgs
di-iu2ppejj5j	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0009-father-wgs
di-l8nqjq5rtc	https://example.org/cam-testdata/small/GenomicsAssay/s02-returning-s01-f0005-proband-wgs
di-luqa2rjvrf	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0002-proband-wgs
di-n90gaezge3	https://example.org/cam-testdata/small/GenomicsAssay/s01-f0002-mother-wgs
di-ntkzgdlb44	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0005-proband-wgs
di-qxj69yihiy	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0002-father-wgs
di-rijsqtfmyl	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0004-proband-wgs
di-rojmiyaaas	https://example.org/cam-testdata/small/GenomicsAssay/s01-f0012-proband-wgs
di-sq6fmdk6yr	https://example.org/cam-testdata/small/GenomicsAssay/s01-f0003-proband-wgs
di-xktzywg9an	https://example.org/cam-testdata/small/GenomicsAssay/s02-f0002-mother-wgs
\.


--
-- Data for Name: genomicsassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) FROM stdin;
di-0dku7utnnn	dr-7cmrrchrb2
di-1spnpbvtso	dr-rthti3h8qh
di-25ehssr86c	dr-kxejd1xust
di-34ao57nmnq	dr-3ay88rjpq7
di-48730kokyp	dr-l2tutwpe1u
di-7mkg18ca72	dr-czqmekc4k9
di-bjm3lstvjk	dr-w6fcc1x2x3
di-br21k7zuna	dr-q8dppwlx74
di-bruv702mlq	dr-gfqyfal0g4
di-cgj44o5utp	dr-dv899gzt40
di-chjks71yts	dr-am7lr2y8ef
di-firw2yrr6p	dr-fdxdtru8l2
di-fto7s7q4tl	dr-jttmffjdeu
di-g12ozs6dqx	dr-wjooqqfn1g
di-g8y9nnmgql	dr-wyy6htjq29
di-iu2ppejj5j	dr-ko8n1f4o85
di-l8nqjq5rtc	dr-57nzhcprk0
di-luqa2rjvrf	dr-zmk9npxmdg
di-n90gaezge3	dr-fpe7cm9118
di-ntkzgdlb44	dr-nt2q04ykzv
di-qxj69yihiy	dr-6rz35r1dcn
di-rijsqtfmyl	dr-vqp87va56v
di-rojmiyaaas	dr-a5t68p77a3
di-sq6fmdk6yr	dr-ay99mw28h9
di-xktzywg9an	dr-l4caxcumdx
\.


--
-- Data for Name: genomicsassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) FROM stdin;
di-0dku7utnnn	bs-4738chr6tm
di-1spnpbvtso	bs-debyobor67
di-25ehssr86c	bs-qfaoo63s3j
di-34ao57nmnq	bs-mkwfg60t6o
di-48730kokyp	bs-po7nbit95v
di-7mkg18ca72	bs-7i4ai02qm7
di-bjm3lstvjk	bs-i68v99tbwy
di-br21k7zuna	bs-qm0dlp7ik5
di-bruv702mlq	bs-ownnxjyr9y
di-cgj44o5utp	bs-pu48nhp9on
di-chjks71yts	bs-c9m3animcq
di-firw2yrr6p	bs-4ez6za4vnj
di-fto7s7q4tl	bs-x12ulavrim
di-g12ozs6dqx	bs-o1smndjojs
di-g8y9nnmgql	bs-8oa86ma9ot
di-iu2ppejj5j	bs-k29u6tlui0
di-l8nqjq5rtc	bs-2lujybqhao
di-luqa2rjvrf	bs-xl9a6llxio
di-n90gaezge3	bs-fpd4arpkia
di-ntkzgdlb44	bs-5rgzjle102
di-qxj69yihiy	bs-zznq3y70wq
di-rijsqtfmyl	bs-08dyug60bv
di-rojmiyaaas	bs-20483amku9
di-sq6fmdk6yr	bs-bm46zush6y
di-xktzywg9an	bs-aq1hmsfl13
\.


--
-- Data for Name: genomicsassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) FROM stdin;
di-0dku7utnnn	pt-yuolgzovn5
di-1spnpbvtso	pt-wjcidufzz8
di-25ehssr86c	pt-f39hc6n8dq
di-34ao57nmnq	pt-p8lz6kia0j
di-48730kokyp	pt-9gk8jq9c8a
di-7mkg18ca72	pt-9mylk1ozmd
di-bjm3lstvjk	pt-e1qowyg6qe
di-br21k7zuna	pt-2qhnztec9g
di-bruv702mlq	pt-r22hejnzwv
di-cgj44o5utp	pt-fhfb8mfhx3
di-chjks71yts	pt-j86rjc1yiy
di-firw2yrr6p	pt-x2oc43ni3s
di-fto7s7q4tl	pt-3heturwy6c
di-g12ozs6dqx	pt-pkqb7v1zxd
di-g8y9nnmgql	pt-6vj8yjqt9f
di-iu2ppejj5j	pt-r8x9pj0tys
di-l8nqjq5rtc	pt-g7k8bawahu
di-luqa2rjvrf	pt-l98koluj11
di-n90gaezge3	pt-rxqwqab2pf
di-ntkzgdlb44	pt-vvn9rj70ad
di-qxj69yihiy	pt-undm70vrd3
di-rijsqtfmyl	pt-tyk26seuny
di-rojmiyaaas	pt-z07ixekmp1
di-sq6fmdk6yr	pt-xoyf6cflcc
di-xktzywg9an	pt-0y0gjl36rz
\.


--
-- Data for Name: hashdigest; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.hashdigest (id, hash_type, hash_value) FROM stdin;
100398029	MS:1000568	d42b5d50485308a6d4d2f69a4fa9c9d1
1103332127	MS:1000568	96ee45dc1ed1efc6ba356027a7c27648
1134906529	MS:1000569	3cd66e5ca74760db7562f171b73f1aa18d9c467b
1199321690	MS:1000568	63f6cae73366b128c03c08a40f214af1
1265009556	MS:1000568	1c518bc65e8081f3009680496ba6980d
1310446253	MS:1000568	eb27359b7290f1d3b506add5b6fb0e4b
1343341539	MS:1000568	394e98cdac1c2216d5586f8d49a1012b
140940035	MS:1000568	ebb618957ac29cb0d8ac8c187707a9f0
1448894435	MS:1000568	9e77f8a008469cef6a034fd28f26d876
1456863985	MS:1000568	7b08955ef57d8785cef93f07655b8169
1544623169	MS:1000568	4514d0cf128413b063af03e5a67d4770
1590602476	MS:1000568	bcda5e72812931775167eb952b4c7eb2
1643754301	MS:1000568	5fc551e285e3336094ce909a95f68e79
1646318231	MS:1000568	a3be416d6d8295ee629c9dd6b953187a
166049792	MS:1000568	b01cc90cb0cbb54e4790afc1c991d1f9
1678423249	MS:1000568	74f602c7382b0c81ea371542a677887c
1709197861	MS:1000568	f13c316adf65c0c3079f6c2d8e0fccd6
1713912543	MS:1000568	6e98191a5267d584a7bad3f721d9addd
1736106584	MS:1000568	5389ff4ce69df7c40ef1a7c1ae0517ad
1789807970	MS:1000568	e15e35712606c4ebb5e24686a986bd75
1811443486	MS:1000568	a2786eb5d29000526eb1eb812cdd4902
1857147887	MS:1000568	100939f550ae01d446fa1e72c9f7180a
1871384782	MS:1000568	5798f78bc6479fb66a752b2b2b7ac168
2074631325	MS:1000568	9772ca77a0b1c30ea74320756a6bbc81
2097829642	MS:1000568	a06c69bf25fba5e72011ac66c7c963bb
226023833	MS:1000569	9f49014628a8929cdcf316210f6ae4c42474bb19
241957505	MS:1000568	a722f8e36358eb7d86996a0c23fc2dd9
253728629	MS:1000568	1d545d25448131f82340cbaede782e2f
2648435	MS:1000568	20c9ff43dbd127b052a799c8ef1881a9
281343037	MS:1000568	5cf5bed774b80ffd3db913037a3ed074
38094842	MS:1000568	2b3bbd21879470f178a7d845a72865f7
407092195	MS:1000568	2e7dfb13e7db1bdc76df2552b3157210
454235717	MS:1000569	3448fa9a9acaeada864c58d81c12f14852fcd745
46272352	MS:1000568	f8a01b172a2b25a76fb78dc0bf18561c
499796144	MS:1000569	6257261af4d88fdbb700859ece9f1f392e80ff0d
501180582	MS:1000568	36fafacecec39f6d2c5e114cd59ae222
526448442	MS:1000568	36ecfc28cd9e7981ff39f89d00d73207
528903536	MS:1000568	55c2c9ee0b78a3f74b6f4a5812d648ca
540734665	MS:1000568	4bf872b9afbce5fa3e130917c004c5e9
549134048	MS:1000568	bb7bd159c39dd4ebf13bc97737d3caa5
564956558	MS:1000568	c23a48d39c4db1c019e5196a6c331dfd
5831559	MS:1000568	96e8c8b67baaf49d8443961249ec281a
597792039	MS:1000568	80116635b858f0a03a31cb84ad9ce315
610082337	MS:1000568	e252c03596782a8d1663a7ba6f23de69
621880040	MS:1000568	cb36850f678d7bbcede363b470c78900
698577365	MS:1000568	d9d56493bd5ef4e1110d25753e1d46d1
718043767	MS:1000568	b552b016509bf70a999e9d0c31bcceec
73171820	MS:1000568	25cb5fba61e42686d51b11c0e0392841
793094578	MS:1000568	d7ec12c75a3bced8eeafe5a6da38a802
818513915	MS:1000568	525c596bf89948c56890721066137c4c
865944501	MS:1000568	115b91629a6edc707d1014464d9249c5
884686414	MS:1000568	ac5c73e79795e6cb49510d6fd78f9384
888202545	MS:1000568	a0e52fb042af009025b63a2d82bc4404
897388706	MS:1000568	461bbe425c3a22422cf2b9cbcad5a868
918934343	MS:1000568	354346173ea4dec48d98a4983ae47457
953888607	MS:1000569	c1cc45c991e8b8d7e965f766042ead6ecdbd1d88
998471853	MS:1000568	c9c71369c3d7878f3b1bfe3bec10e730
\.


--
-- Data for Name: investigator; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.investigator (id, name, institution, investigator_title, email, access_policy_id, study_id) FROM stdin;
126719377	Barbara Hendricks	Meadowbrook Center for Galline Genomics	Principal Investigator	barbara.hendricks@example.org	co-yly4xno8c0	sd-2lx98atcp0
1474227128	Ian Lucas	Fernfield Institute of Canine Studies	Study Coordinator	ian.lucas@example.org	co-tam2ciyi45	sd-3s8wpdnf71
1864588521	Gabrielle Henry	Sunny Acres School of Barnyard Sciences	Study Coordinator	gabrielle.henry@example.org	co-yly4xno8c0	sd-2lx98atcp0
191685718	Robert Davis	Haystack Valley College of Anatine Medicine	Principal Investigator	robert.davis@example.org	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: investigator_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.investigator_external_id (investigator_id, external_id) FROM stdin;
126719377	https://example.org/cam-testdata/small/Investigator/s02-pi
1474227128	https://example.org/cam-testdata/small/Investigator/s01-contact
1864588521	https://example.org/cam-testdata/small/Investigator/s02-contact
191685718	https://example.org/cam-testdata/small/Investigator/s01-pi
\.


--
-- Data for Name: person; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.person (person_id, access_policy_id, study_id) FROM stdin;
pn-eibey13n30	co-4rbnrtd218	sd-46ci4zfldo
pn-kq3h0c3rxh	co-4rbnrtd218	sd-46ci4zfldo
pn-wmkzhwqk6q	co-4rbnrtd218	sd-46ci4zfldo
pn-zir779af5y	co-4rbnrtd218	sd-46ci4zfldo
\.


--
-- Data for Name: person_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.person_external_id (person_person_id, external_id) FROM stdin;
pn-eibey13n30	https://example.org/cam-testdata/small/Person/s01-f0009-proband
pn-kq3h0c3rxh	https://example.org/cam-testdata/small/Person/s01-f0011-proband
pn-wmkzhwqk6q	https://example.org/cam-testdata/small/Person/s01-f0001-proband
pn-zir779af5y	https://example.org/cam-testdata/small/Person/s01-f0005-proband
\.


--
-- Data for Name: person_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.person_subject_id (person_person_id, subject_id_subject_id) FROM stdin;
pn-eibey13n30	pt-ti0pzgxycp
pn-kq3h0c3rxh	pt-e1qowyg6qe
pn-kq3h0c3rxh	pt-ljkuzx3y8h
pn-wmkzhwqk6q	pt-lo3ubn20z3
pn-zir779af5y	pt-g7k8bawahu
pn-zir779af5y	pt-ju11ude3rq
\.


--
-- Data for Name: publication; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.publication (id, bibliographic_reference, website, access_policy_id, study_id) FROM stdin;
1999918431	Baa F, Neigh E, Neigh N. Social behavior in sheep varies with the season. J Barnyard Sci. 2020;28(10):167-174.	\N	co-yly4xno8c0	sd-2lx98atcp0
875054195	Meow M, Hum B, Cluck C. Coat color in llamas tracks with diet. Proc Farmstead Soc. 2022;3(5):29-40.	\N	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: publication_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.publication_external_id (publication_id, external_id) FROM stdin;
1999918431	https://example.org/cam-testdata/small/Publication/s02-pub1
875054195	https://example.org/cam-testdata/small/Publication/s01-pub1
\.


--
-- Data for Name: sample; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) FROM stdin;
bs-mff31jzxtq	bsc-lcx5u85hto	\N	UBERON:0000178	pt-tyk26seuny	snomedct:103328004	8.9	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-08dyug60bv	bsc-lcx5u85hto	bs-mff31jzxtq	OBI:0001051	pt-tyk26seuny	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-0qv6n0y2td	bsc-h2t6mxqssl	\N	UBERON:0000178	pt-3heturwy6c	snomedct:103328004	4.2	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-q5a6b9u1zn	bsc-576p85idzp	\N	UBERON:0000178	pt-z07ixekmp1	snomedct:103328004	6.1	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-20483amku9	bsc-576p85idzp	bs-q5a6b9u1zn	OBI:0001051	pt-z07ixekmp1	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-xfa4h8iruu	bsc-4aflfyecd3	\N	UBERON:0000178	pt-455yp3stzr	snomedct:103328004	3.3	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-21qpxwci7x	bsc-4aflfyecd3	bs-xfa4h8iruu	OBI:0001051	pt-455yp3stzr	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-y8mi9al2z2	bsc-s4kdcpj958	\N	UBERON:0000178	pt-g7k8bawahu	snomedct:103328004	6.1	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-2lujybqhao	bsc-s4kdcpj958	bs-y8mi9al2z2	OBI:0001051	pt-g7k8bawahu	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-4b9ztjfcp5	bsc-ych91dvz45	\N	UBERON:0000178	pt-89rj8wzflm	snomedct:103328004	3.4	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-3cqvhqxu4b	bsc-ych91dvz45	bs-4b9ztjfcp5	OBI:0001051	pt-89rj8wzflm	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-3d9plqby6e	bsc-xmvx574ulv	\N	UBERON:0000178	pt-e1qowyg6qe	snomedct:103328004	6.2	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-lvyp2a2swe	bsc-9cetpr0y47	\N	UBERON:0000178	pt-yuolgzovn5	snomedct:103328004	7.2	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-4738chr6tm	bsc-9cetpr0y47	bs-lvyp2a2swe	OBI:0001051	pt-yuolgzovn5	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-puia6w6tod	bsc-zma9347umx	\N	UBERON:0000178	pt-x2oc43ni3s	snomedct:103328004	4.2	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-4ez6za4vnj	bsc-zma9347umx	bs-puia6w6tod	OBI:0001051	pt-x2oc43ni3s	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-9c1grrlh6a	bsc-rwwy83axy6	\N	UBERON:0000178	pt-vvn9rj70ad	snomedct:103328004	5.8	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-5rgzjle102	bsc-rwwy83axy6	bs-9c1grrlh6a	OBI:0001051	pt-vvn9rj70ad	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-5yjg25ca69	bsc-7ppgj6m09d	\N	UBERON:0000178	pt-pkqb7v1zxd	snomedct:103328004	7.1	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-6jmtt7z870	bsc-0p2uztsm0k	\N	UBERON:0000178	pt-r8x9pj0tys	snomedct:103328004	2.6	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-79nfayxcy4	bsc-xe1t4yz07s	\N	UBERON:0000178	pt-r22hejnzwv	snomedct:103328004	6.9	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-8yrxmmgyc3	bsc-81rxkuftog	\N	UBERON:0000178	pt-9mylk1ozmd	snomedct:103328004	4.6	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-7i4ai02qm7	bsc-81rxkuftog	bs-8yrxmmgyc3	OBI:0001051	pt-9mylk1ozmd	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-88e72vfn35	bsc-7x4j5lg88l	\N	UBERON:0000178	pt-sdhpmoh9yq	snomedct:103328004	5.2	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-8ki6aqj1ye	bsc-iw86raqc18	\N	UBERON:0000178	pt-f39hc6n8dq	snomedct:103328004	4.6	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-raisncggcv	bsc-5ycxjt04v0	\N	UBERON:0000178	pt-6vj8yjqt9f	snomedct:103328004	4.3	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-8oa86ma9ot	bsc-5ycxjt04v0	bs-raisncggcv	OBI:0001051	pt-6vj8yjqt9f	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-8r09gjn2f4	bsc-ax86yg2qis	\N	UBERON:0000178	pt-l98koluj11	snomedct:103328004	7.2	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-8w1pmyml8t	bsc-fkqy2ieno2	\N	UBERON:0000178	pt-p8lz6kia0j	snomedct:103328004	8.2	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-9tgznswrol	bsc-w1a2uebbvu	\N	UBERON:0000178	pt-xoyf6cflcc	snomedct:103328004	7.3	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-zgjm1sylgy	bsc-xoiqgmao8y	\N	UBERON:0000178	pt-0y0gjl36rz	snomedct:103328004	4.8	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-aq1hmsfl13	bsc-xoiqgmao8y	bs-zgjm1sylgy	OBI:0001051	pt-0y0gjl36rz	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-be24j2t4up	bsc-b7q94aowax	\N	UBERON:0000178	pt-p9wydbuq5q	snomedct:103328004	3.4	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-bm46zush6y	bsc-w1a2uebbvu	bs-9tgznswrol	OBI:0001051	pt-xoyf6cflcc	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-q2nqh2kir8	bsc-gqstqesa4i	\N	UBERON:0000178	pt-j86rjc1yiy	snomedct:103328004	4.8	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-c9m3animcq	bsc-gqstqesa4i	bs-q2nqh2kir8	OBI:0001051	pt-j86rjc1yiy	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-v2rl9yqchx	bsc-fwfvwlq7ea	\N	UBERON:0000178	pt-wjcidufzz8	snomedct:103328004	3.7	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-debyobor67	bsc-fwfvwlq7ea	bs-v2rl9yqchx	OBI:0001051	pt-wjcidufzz8	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-fgxpylqpw2	bsc-92e3t0yuwr	\N	UBERON:0000178	pt-2qhnztec9g	snomedct:103328004	4.9	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-gv857swx92	bsc-ahm7zmwt16	\N	UBERON:0000178	pt-rxqwqab2pf	snomedct:103328004	2.6	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-fpd4arpkia	bsc-ahm7zmwt16	bs-gv857swx92	OBI:0001051	pt-rxqwqab2pf	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-fryz5wjfh3	bsc-ebp5r1lgor	\N	UBERON:0000178	pt-m9q9s4y6en	snomedct:103328004	5	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-i68v99tbwy	bsc-xmvx574ulv	bs-3d9plqby6e	OBI:0001051	pt-e1qowyg6qe	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-v2lr3u155f	bsc-fpnhjdh9mn	\N	UBERON:0000178	pt-ti0pzgxycp	snomedct:103328004	6.7	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-ienhf20njw	bsc-fpnhjdh9mn	bs-v2lr3u155f	OBI:0001051	pt-ti0pzgxycp	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-k29u6tlui0	bsc-0p2uztsm0k	bs-6jmtt7z870	OBI:0001051	pt-r8x9pj0tys	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-m8xj37twhd	bsc-r6rxtowdgg	\N	UBERON:0000178	pt-ljkuzx3y8h	snomedct:103328004	9.3	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-mkwfg60t6o	bsc-fkqy2ieno2	bs-8w1pmyml8t	OBI:0001051	pt-p8lz6kia0j	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-mmwh4u6xgb	bsc-aiptm14ear	\N	UBERON:0000178	pt-9gk8jq9c8a	snomedct:103328004	9	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-n0rtotub0w	bsc-t2k6bwj9eg	\N	UBERON:0000178	pt-undm70vrd3	snomedct:103328004	5.7	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-njlq69izu4	bsc-ybue3pod7g	\N	UBERON:0000178	pt-oic36wj8i0	snomedct:103328004	8.4	ucum:ml	co-tam2ciyi45	sd-3s8wpdnf71
bs-o1smndjojs	bsc-7ppgj6m09d	bs-5yjg25ca69	OBI:0001051	pt-pkqb7v1zxd	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-ownnxjyr9y	bsc-xe1t4yz07s	bs-79nfayxcy4	OBI:0001051	pt-r22hejnzwv	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-p6nwre1wat	bsc-m4df3fz6lt	\N	UBERON:0000178	pt-fhfb8mfhx3	snomedct:103328004	6.5	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-po7nbit95v	bsc-aiptm14ear	bs-mmwh4u6xgb	OBI:0001051	pt-9gk8jq9c8a	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-pu48nhp9on	bsc-m4df3fz6lt	bs-p6nwre1wat	OBI:0001051	pt-fhfb8mfhx3	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-z08ja02mb2	bsc-qge59vsp9x	\N	UBERON:0000178	pt-2tcvf9d0mr	snomedct:103328004	8.9	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-pzhds8cdc8	bsc-qge59vsp9x	bs-z08ja02mb2	OBI:0001051	pt-2tcvf9d0mr	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-qfaoo63s3j	bsc-iw86raqc18	bs-8ki6aqj1ye	OBI:0001051	pt-f39hc6n8dq	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-qm0dlp7ik5	bsc-92e3t0yuwr	bs-fgxpylqpw2	OBI:0001051	pt-2qhnztec9g	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-wjfv7ftvkq	bsc-0fdgkol1qm	\N	UBERON:0000178	pt-54i7xpb3so	snomedct:103328004	6.6	ucum:ml	co-yly4xno8c0	sd-2lx98atcp0
bs-tx6bnw1a0x	bsc-0fdgkol1qm	bs-wjfv7ftvkq	OBI:0001051	pt-54i7xpb3so	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-x12ulavrim	bsc-h2t6mxqssl	bs-0qv6n0y2td	OBI:0001051	pt-3heturwy6c	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-xl9a6llxio	bsc-ax86yg2qis	bs-8r09gjn2f4	OBI:0001051	pt-l98koluj11	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-xtttky72oh	bsc-r6rxtowdgg	bs-m8xj37twhd	OBI:0001051	pt-ljkuzx3y8h	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
bs-y341t447ov	bsc-b7q94aowax	bs-be24j2t4up	OBI:0001051	pt-p9wydbuq5q	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
bs-zznq3y70wq	bsc-t2k6bwj9eg	bs-n0rtotub0w	OBI:0001051	pt-undm70vrd3	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: sample_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample_external_id (sample_sample_id, external_id) FROM stdin;
bs-08dyug60bv	https://example.org/cam-testdata/small/Sample/s02-f0004-proband-dna
bs-0qv6n0y2td	https://example.org/cam-testdata/small/Sample/s02-f0011-father-blood
bs-20483amku9	https://example.org/cam-testdata/small/Sample/s01-f0012-proband-dna
bs-21qpxwci7x	https://example.org/cam-testdata/small/Sample/s01-f0011-mother-dna
bs-2lujybqhao	https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0005-proband-dna
bs-3cqvhqxu4b	https://example.org/cam-testdata/small/Sample/s01-f0008-proband-dna
bs-3d9plqby6e	https://example.org/cam-testdata/small/Sample/s01-f0011-proband-blood
bs-4738chr6tm	https://example.org/cam-testdata/small/Sample/s02-f0004-father-dna
bs-4b9ztjfcp5	https://example.org/cam-testdata/small/Sample/s01-f0008-proband-blood
bs-4ez6za4vnj	https://example.org/cam-testdata/small/Sample/s01-f0004-proband-dna
bs-5rgzjle102	https://example.org/cam-testdata/small/Sample/s02-f0005-proband-dna
bs-5yjg25ca69	https://example.org/cam-testdata/small/Sample/s02-f0006-proband-blood
bs-6jmtt7z870	https://example.org/cam-testdata/small/Sample/s02-f0009-father-blood
bs-79nfayxcy4	https://example.org/cam-testdata/small/Sample/s02-f0001-proband-blood
bs-7i4ai02qm7	https://example.org/cam-testdata/small/Sample/s02-f0003-proband-dna
bs-88e72vfn35	https://example.org/cam-testdata/small/Sample/s01-f0004-father-blood
bs-8ki6aqj1ye	https://example.org/cam-testdata/small/Sample/s02-f0012-proband-blood
bs-8oa86ma9ot	https://example.org/cam-testdata/small/Sample/s02-f0003-father-dna
bs-8r09gjn2f4	https://example.org/cam-testdata/small/Sample/s02-f0002-proband-blood
bs-8w1pmyml8t	https://example.org/cam-testdata/small/Sample/s01-f0002-proband-blood
bs-8yrxmmgyc3	https://example.org/cam-testdata/small/Sample/s02-f0003-proband-blood
bs-9c1grrlh6a	https://example.org/cam-testdata/small/Sample/s02-f0005-proband-blood
bs-9tgznswrol	https://example.org/cam-testdata/small/Sample/s01-f0003-proband-blood
bs-aq1hmsfl13	https://example.org/cam-testdata/small/Sample/s02-f0002-mother-dna
bs-be24j2t4up	https://example.org/cam-testdata/small/Sample/s01-f0011-father-blood
bs-bm46zush6y	https://example.org/cam-testdata/small/Sample/s01-f0003-proband-dna
bs-c9m3animcq	https://example.org/cam-testdata/small/Sample/s02-f0012-father-dna
bs-debyobor67	https://example.org/cam-testdata/small/Sample/s02-f0012-mother-dna
bs-fgxpylqpw2	https://example.org/cam-testdata/small/Sample/s02-f0010-proband-blood
bs-fpd4arpkia	https://example.org/cam-testdata/small/Sample/s01-f0002-mother-dna
bs-fryz5wjfh3	https://example.org/cam-testdata/small/Sample/s01-f0010-mother-blood
bs-gv857swx92	https://example.org/cam-testdata/small/Sample/s01-f0002-mother-blood
bs-i68v99tbwy	https://example.org/cam-testdata/small/Sample/s01-f0011-proband-dna
bs-ienhf20njw	https://example.org/cam-testdata/small/Sample/s01-f0009-proband-dna
bs-k29u6tlui0	https://example.org/cam-testdata/small/Sample/s02-f0009-father-dna
bs-lvyp2a2swe	https://example.org/cam-testdata/small/Sample/s02-f0004-father-blood
bs-m8xj37twhd	https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0011-proband-blood
bs-mff31jzxtq	https://example.org/cam-testdata/small/Sample/s02-f0004-proband-blood
bs-mkwfg60t6o	https://example.org/cam-testdata/small/Sample/s01-f0002-proband-dna
bs-mmwh4u6xgb	https://example.org/cam-testdata/small/Sample/s01-f0006-father-blood
bs-n0rtotub0w	https://example.org/cam-testdata/small/Sample/s02-f0002-father-blood
bs-njlq69izu4	https://example.org/cam-testdata/small/Sample/s01-f0006-proband-blood
bs-o1smndjojs	https://example.org/cam-testdata/small/Sample/s02-f0006-proband-dna
bs-ownnxjyr9y	https://example.org/cam-testdata/small/Sample/s02-f0001-proband-dna
bs-p6nwre1wat	https://example.org/cam-testdata/small/Sample/s02-f0008-proband-blood
bs-po7nbit95v	https://example.org/cam-testdata/small/Sample/s01-f0006-father-dna
bs-pu48nhp9on	https://example.org/cam-testdata/small/Sample/s02-f0008-proband-dna
bs-puia6w6tod	https://example.org/cam-testdata/small/Sample/s01-f0004-proband-blood
bs-pzhds8cdc8	https://example.org/cam-testdata/small/Sample/s02-f0003-mother-dna
bs-q2nqh2kir8	https://example.org/cam-testdata/small/Sample/s02-f0012-father-blood
bs-q5a6b9u1zn	https://example.org/cam-testdata/small/Sample/s01-f0012-proband-blood
bs-qfaoo63s3j	https://example.org/cam-testdata/small/Sample/s02-f0012-proband-dna
bs-qm0dlp7ik5	https://example.org/cam-testdata/small/Sample/s02-f0010-proband-dna
bs-raisncggcv	https://example.org/cam-testdata/small/Sample/s02-f0003-father-blood
bs-tx6bnw1a0x	https://example.org/cam-testdata/small/Sample/s02-f0011-proband-dna
bs-v2lr3u155f	https://example.org/cam-testdata/small/Sample/s01-f0009-proband-blood
bs-v2rl9yqchx	https://example.org/cam-testdata/small/Sample/s02-f0012-mother-blood
bs-wjfv7ftvkq	https://example.org/cam-testdata/small/Sample/s02-f0011-proband-blood
bs-x12ulavrim	https://example.org/cam-testdata/small/Sample/s02-f0011-father-dna
bs-xfa4h8iruu	https://example.org/cam-testdata/small/Sample/s01-f0011-mother-blood
bs-xl9a6llxio	https://example.org/cam-testdata/small/Sample/s02-f0002-proband-dna
bs-xtttky72oh	https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0011-proband-dna
bs-y341t447ov	https://example.org/cam-testdata/small/Sample/s01-f0011-father-dna
bs-y8mi9al2z2	https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0005-proband-blood
bs-z08ja02mb2	https://example.org/cam-testdata/small/Sample/s02-f0003-mother-blood
bs-zgjm1sylgy	https://example.org/cam-testdata/small/Sample/s02-f0002-mother-blood
bs-zznq3y70wq	https://example.org/cam-testdata/small/Sample/s02-f0002-father-dna
\.


--
-- Data for Name: sample_processing; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample_processing (sample_sample_id, processing) FROM stdin;
bs-08dyug60bv	OBI:0000257
bs-20483amku9	OBI:0000257
bs-21qpxwci7x	OBI:0000257
bs-2lujybqhao	OBI:0000257
bs-3cqvhqxu4b	OBI:0000257
bs-4738chr6tm	OBI:0000257
bs-4ez6za4vnj	OBI:0000257
bs-5rgzjle102	OBI:0000257
bs-7i4ai02qm7	OBI:0000257
bs-8oa86ma9ot	OBI:0000257
bs-aq1hmsfl13	OBI:0000257
bs-bm46zush6y	OBI:0000257
bs-c9m3animcq	OBI:0000257
bs-debyobor67	OBI:0000257
bs-fpd4arpkia	OBI:0000257
bs-i68v99tbwy	OBI:0000257
bs-ienhf20njw	OBI:0000257
bs-k29u6tlui0	OBI:0000257
bs-mkwfg60t6o	OBI:0000257
bs-o1smndjojs	OBI:0000257
bs-ownnxjyr9y	OBI:0000257
bs-po7nbit95v	OBI:0000257
bs-pu48nhp9on	OBI:0000257
bs-pzhds8cdc8	OBI:0000257
bs-qfaoo63s3j	OBI:0000257
bs-qm0dlp7ik5	OBI:0000257
bs-tx6bnw1a0x	OBI:0000257
bs-x12ulavrim	OBI:0000257
bs-xl9a6llxio	OBI:0000257
bs-xtttky72oh	OBI:0000257
bs-y341t447ov	OBI:0000257
bs-zznq3y70wq	OBI:0000257
\.


--
-- Data for Name: sample_storage_method; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sample_storage_method (sample_sample_id, storage_method) FROM stdin;
bs-08dyug60bv	OBI:0000915
bs-20483amku9	OBI:0000915
bs-21qpxwci7x	OBI:0000915
bs-2lujybqhao	OBI:0000915
bs-3cqvhqxu4b	OBI:0000915
bs-4738chr6tm	OBI:0000915
bs-4ez6za4vnj	OBI:0000915
bs-5rgzjle102	OBI:0000915
bs-6jmtt7z870	OBI:0000819
bs-7i4ai02qm7	OBI:0000915
bs-8oa86ma9ot	OBI:0000915
bs-8w1pmyml8t	OBI:0000819
bs-8yrxmmgyc3	OBI:0000819
bs-9c1grrlh6a	OBI:0000819
bs-aq1hmsfl13	OBI:0000915
bs-bm46zush6y	OBI:0000915
bs-c9m3animcq	OBI:0000915
bs-debyobor67	OBI:0000915
bs-fgxpylqpw2	OBI:0000819
bs-fpd4arpkia	OBI:0000915
bs-i68v99tbwy	OBI:0000915
bs-ienhf20njw	OBI:0000915
bs-k29u6tlui0	OBI:0000915
bs-lvyp2a2swe	OBI:0000819
bs-m8xj37twhd	OBI:0000819
bs-mff31jzxtq	OBI:0000819
bs-mkwfg60t6o	OBI:0000915
bs-mmwh4u6xgb	OBI:0000819
bs-n0rtotub0w	OBI:0000819
bs-njlq69izu4	OBI:0000819
bs-o1smndjojs	OBI:0000915
bs-ownnxjyr9y	OBI:0000915
bs-p6nwre1wat	OBI:0000819
bs-po7nbit95v	OBI:0000915
bs-pu48nhp9on	OBI:0000915
bs-pzhds8cdc8	OBI:0000915
bs-qfaoo63s3j	OBI:0000915
bs-qm0dlp7ik5	OBI:0000915
bs-tx6bnw1a0x	OBI:0000915
bs-x12ulavrim	OBI:0000915
bs-xfa4h8iruu	OBI:0000819
bs-xl9a6llxio	OBI:0000915
bs-xtttky72oh	OBI:0000915
bs-y341t447ov	OBI:0000915
bs-z08ja02mb2	OBI:0000819
bs-zgjm1sylgy	OBI:0000819
bs-zznq3y70wq	OBI:0000915
\.


--
-- Data for Name: sequencingassay; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay (library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) FROM stdin;
LIB-S02-F0011-FATHER-HIFI	\N	f	NCIT:C146819	\N	4752412	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	\N	\N	CAMO:0000030	di-2r5ffpqdw0	OBI:0000626	\N	ad-ml3u7ib0d9	co-yly4xno8c0	sd-2lx98atcp0
LIB-S02-F0008-PROBAND-HIFI	\N	f	NCIT:C146819	\N	4260269	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	\N	\N	CAMO:0000030	di-4zl7v0wc9e	OBI:0000626	\N	ad-ml3u7ib0d9	co-yly4xno8c0	sd-2lx98atcp0
LIB-S02-F0002-PROBAND-HIFI	\N	f	NCIT:C146819	\N	6000634	t	\N	\N	loinc:LA26806-2	alignment	kfdrc-alignment-workflow	v2.10.0	\N	\N	\N	CAMO:0000030	di-rjmh5kyj4e	OBI:0000626	\N	ad-ml3u7ib0d9	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: sequencingassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_external_id (sequencingassay_assay_id, external_id) FROM stdin;
di-2r5ffpqdw0	https://example.org/cam-testdata/small/SequencingAssay/s02-f0011-father-hifi
di-4zl7v0wc9e	https://example.org/cam-testdata/small/SequencingAssay/s02-f0008-proband-hifi
di-rjmh5kyj4e	https://example.org/cam-testdata/small/SequencingAssay/s02-f0002-proband-hifi
\.


--
-- Data for Name: sequencingassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_file_id (sequencingassay_assay_id, file_id_file_id) FROM stdin;
di-2r5ffpqdw0	dr-i5ngklk1au
di-4zl7v0wc9e	dr-mkn4epe5c0
di-rjmh5kyj4e	dr-yayajfc9i6
\.


--
-- Data for Name: sequencingassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_sample_id (sequencingassay_assay_id, sample_id_sample_id) FROM stdin;
di-2r5ffpqdw0	bs-x12ulavrim
di-4zl7v0wc9e	bs-pu48nhp9on
di-rjmh5kyj4e	bs-xl9a6llxio
\.


--
-- Data for Name: sequencingassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.sequencingassay_subject_id (sequencingassay_assay_id, subject_id_subject_id) FROM stdin;
di-2r5ffpqdw0	pt-3heturwy6c
di-4zl7v0wc9e	pt-fhfb8mfhx3
di-rjmh5kyj4e	pt-l98koluj11
\.


--
-- Data for Name: study; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study (parent_study, study_title, study_code, study_short_name, study_description, website, acknowledgments, citation_statement, do_id, access_policy_id, study_id) FROM stdin;
\N	Old MacDonald's Farm	FARM	\N	Umbrella record for Person links across the farm's studies. Holds no subjects of its own.	\N	\N	\N	\N	co-4rbnrtd218	sd-46ci4zfldo
sd-3s8wpdnf71	HumHum Family-Based Camelid Cohort	S02	\N	A fictional study of thyroid function in llamas raised on farms around Pasture Point. Each herd is followed with regular visits, and sleep quality is recorded along the way. All participants and data are synthetic.	\N	\N	\N	https://doi.org/10.5072/cam-testdata.grdggrel	co-yly4xno8c0	sd-2lx98atcp0
\N	QuackQuack Longitudinal Anatine Initiative	S01	\N	A fictional study of sleep quality in ducks raised on farms around Clover Hill. Each paddling is followed with regular visits, and lifespan is recorded along the way. All participants and data are synthetic.	\N	\N	\N	https://doi.org/10.5072/cam-testdata.jiktz896	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: study_contact; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_contact (study_study_id, contact_id) FROM stdin;
sd-2lx98atcp0	1864588521
sd-3s8wpdnf71	1474227128
sd-46ci4zfldo	1474227128
\.


--
-- Data for Name: study_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_external_id (study_study_id, external_id) FROM stdin;
sd-2lx98atcp0	https://example.org/cam-testdata/small/Study/s02
sd-3s8wpdnf71	https://example.org/cam-testdata/small/Study/s01
sd-46ci4zfldo	https://example.org/cam-testdata/small/Study/farm
\.


--
-- Data for Name: study_funding_source; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_funding_source (study_study_id, funding_source) FROM stdin;
sd-2lx98atcp0	Fictional Foundation for Test Data
sd-3s8wpdnf71	Fictional Foundation for Test Data
\.


--
-- Data for Name: study_principal_investigator; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_principal_investigator (study_study_id, principal_investigator_id) FROM stdin;
sd-2lx98atcp0	126719377
sd-3s8wpdnf71	191685718
sd-46ci4zfldo	191685718
\.


--
-- Data for Name: study_program; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_program (study_study_id, program) FROM stdin;
sd-2lx98atcp0	https://www.nih.gov/include-project
sd-3s8wpdnf71	https://www.nih.gov/include-project
sd-46ci4zfldo	https://www.nih.gov/include-project
\.


--
-- Data for Name: study_publication; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.study_publication (study_study_id, publication_id) FROM stdin;
sd-2lx98atcp0	1999918431
sd-3s8wpdnf71	875054195
\.


--
-- Data for Name: studymetadata; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata (study_id, selection_criteria, vbr_id, expected_number_of_participants, actual_number_of_participants, access_policy_id) FROM stdin;
sd-2lx98atcp0	\N	or-qldlz7ot0k	32	30	co-yly4xno8c0
sd-3s8wpdnf71	\N	or-gi4q7opjnl	31	22	co-tam2ciyi45
sd-46ci4zfldo	\N	\N	0	0	co-4rbnrtd218
\.


--
-- Data for Name: studymetadata_clinical_data_source_type; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_clinical_data_source_type (studymetadata_study_id, clinical_data_source_type) FROM stdin;
sd-2lx98atcp0	CAMO:0000011
sd-2lx98atcp0	CAMO:0000014
sd-3s8wpdnf71	CAMO:0000010
sd-3s8wpdnf71	CAMO:0000011
sd-46ci4zfldo	CAMO:0000011
\.


--
-- Data for Name: studymetadata_data_category; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_data_category (studymetadata_study_id, data_category_concept_curie) FROM stdin;
sd-2lx98atcp0	edam:topic_0625
sd-2lx98atcp0	edam:topic_3673
sd-3s8wpdnf71	edam:topic_3170
sd-3s8wpdnf71	edam:topic_3673
sd-46ci4zfldo	edam:topic_3170
\.


--
-- Data for Name: studymetadata_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_external_id (studymetadata_study_id, external_id) FROM stdin;
sd-2lx98atcp0	https://example.org/cam-testdata/small/StudyMetadata/s02
sd-3s8wpdnf71	https://example.org/cam-testdata/small/StudyMetadata/s01
sd-46ci4zfldo	https://example.org/cam-testdata/small/StudyMetadata/farm
\.


--
-- Data for Name: studymetadata_participant_lifespan_stage; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_participant_lifespan_stage (studymetadata_study_id, participant_lifespan_stage) FROM stdin;
sd-2lx98atcp0	NCIT:C199314
sd-2lx98atcp0	NCIT:C89345
sd-3s8wpdnf71	NCIT:C89345
sd-3s8wpdnf71	NCIT:C89889
sd-46ci4zfldo	NCIT:C89889
\.


--
-- Data for Name: studymetadata_research_domain; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_research_domain (studymetadata_study_id, research_domain_concept_curie) FROM stdin;
sd-2lx98atcp0	mesh:D006330
sd-3s8wpdnf71	mesh:D013568
sd-46ci4zfldo	mesh:D001520
\.


--
-- Data for Name: studymetadata_study_design; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.studymetadata_study_design (studymetadata_study_id, study_design_concept_curie) FROM stdin;
sd-2lx98atcp0	mesh:D008137
sd-2lx98atcp0	mesh:D016022
sd-3s8wpdnf71	mesh:D003430
sd-3s8wpdnf71	mesh:D008137
sd-46ci4zfldo	mesh:D016022
\.


--
-- Data for Name: subject; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) FROM stdin;
pt-0mz8ptoiqy	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-0y0gjl36rz	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-0yxamgf21w	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-1ohce2h4jo	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-223dzfx7g4	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-2px245swmn	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-2qhnztec9g	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-2tcvf9d0mr	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-3746e85sta	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-3heturwy6c	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-455yp3stzr	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-54i7xpb3so	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-6vj8yjqt9f	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-72iwinqiw2	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-8737trkhec	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-89rj8wzflm	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-9gk8jq9c8a	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-9mylk1ozmd	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-a15eslmrz3	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-e1qowyg6qe	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-f39hc6n8dq	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-fhfb8mfhx3	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-g7k8bawahu	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-hmejx0uz9s	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-j86rjc1yiy	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-ju11ude3rq	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-k6m1krw8rg	CAMO:0000025	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-l98koluj11	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-ljkuzx3y8h	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-ljv5blx4vb	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-lo3ubn20z3	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-m9q9s4y6en	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-oic36wj8i0	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-onkaogf9n1	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-op1524v7uh	CAMO:0000025	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-p8lz6kia0j	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-p9wydbuq5q	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-pkqb7v1zxd	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-q5abjhzige	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-r22hejnzwv	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-r8x9pj0tys	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-rxqwqab2pf	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-sdhpmoh9yq	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-sv38knyk22	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-t3ll8jhskm	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-ti0pzgxycp	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-tyk26seuny	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-undm70vrd3	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-vvn9rj70ad	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-wjcidufzz8	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-x2oc43ni3s	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-xoyf6cflcc	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
pt-yuolgzovn5	CAMO:0000024	\N	co-yly4xno8c0	sd-2lx98atcp0
pt-z07ixekmp1	CAMO:0000024	\N	co-tam2ciyi45	sd-3s8wpdnf71
\.


--
-- Data for Name: subject_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subject_external_id (subject_subject_id, external_id) FROM stdin;
pt-0mz8ptoiqy	https://example.org/cam-testdata/small/Subject/s02-f0004-mother
pt-0y0gjl36rz	https://example.org/cam-testdata/small/Subject/s02-f0002-mother
pt-0yxamgf21w	https://example.org/cam-testdata/small/Subject/s02-f0007-proband
pt-1ohce2h4jo	https://example.org/cam-testdata/small/Subject/s02-f0009-mother
pt-223dzfx7g4	https://example.org/cam-testdata/small/Subject/s01-f0002-father
pt-2px245swmn	https://example.org/cam-testdata/small/Subject/s02-f0010-mother
pt-2qhnztec9g	https://example.org/cam-testdata/small/Subject/s02-f0010-proband
pt-2tcvf9d0mr	https://example.org/cam-testdata/small/Subject/s02-f0003-mother
pt-3746e85sta	https://example.org/cam-testdata/small/Subject/s01-f0006-mother
pt-3heturwy6c	https://example.org/cam-testdata/small/Subject/s02-f0011-father
pt-455yp3stzr	https://example.org/cam-testdata/small/Subject/s01-f0011-mother
pt-54i7xpb3so	https://example.org/cam-testdata/small/Subject/s02-f0011-proband
pt-6vj8yjqt9f	https://example.org/cam-testdata/small/Subject/s02-f0003-father
pt-72iwinqiw2	https://example.org/cam-testdata/small/Subject/s01-f0010-father
pt-8737trkhec	https://example.org/cam-testdata/small/Subject/s02-f0011-mother
pt-89rj8wzflm	https://example.org/cam-testdata/small/Subject/s01-f0008-proband
pt-9gk8jq9c8a	https://example.org/cam-testdata/small/Subject/s01-f0006-father
pt-9mylk1ozmd	https://example.org/cam-testdata/small/Subject/s02-f0003-proband
pt-a15eslmrz3	https://example.org/cam-testdata/small/Subject/s01-f0004-mother
pt-e1qowyg6qe	https://example.org/cam-testdata/small/Subject/s01-f0011-proband
pt-f39hc6n8dq	https://example.org/cam-testdata/small/Subject/s02-f0012-proband
pt-fhfb8mfhx3	https://example.org/cam-testdata/small/Subject/s02-f0008-proband
pt-g7k8bawahu	https://example.org/cam-testdata/small/Subject/s02-returning-s01-f0005-proband
pt-hmejx0uz9s	https://example.org/cam-testdata/small/Subject/s02-f0009-proband
pt-j86rjc1yiy	https://example.org/cam-testdata/small/Subject/s02-f0012-father
pt-ju11ude3rq	https://example.org/cam-testdata/small/Subject/s01-f0005-proband
pt-k6m1krw8rg	https://example.org/cam-testdata/small/Subject/s01-f0012-sibling
pt-l98koluj11	https://example.org/cam-testdata/small/Subject/s02-f0002-proband
pt-ljkuzx3y8h	https://example.org/cam-testdata/small/Subject/s02-returning-s01-f0011-proband
pt-ljv5blx4vb	https://example.org/cam-testdata/small/Subject/s02-f0006-mother
pt-lo3ubn20z3	https://example.org/cam-testdata/small/Subject/s01-f0001-proband
pt-m9q9s4y6en	https://example.org/cam-testdata/small/Subject/s01-f0010-mother
pt-oic36wj8i0	https://example.org/cam-testdata/small/Subject/s01-f0006-proband
pt-onkaogf9n1	https://example.org/cam-testdata/small/Subject/s01-f0010-proband
pt-op1524v7uh	https://example.org/cam-testdata/small/Subject/s02-f0005-sibling
pt-p8lz6kia0j	https://example.org/cam-testdata/small/Subject/s01-f0002-proband
pt-p9wydbuq5q	https://example.org/cam-testdata/small/Subject/s01-f0011-father
pt-pkqb7v1zxd	https://example.org/cam-testdata/small/Subject/s02-f0006-proband
pt-q5abjhzige	https://example.org/cam-testdata/small/Subject/s02-f0001-mother
pt-r22hejnzwv	https://example.org/cam-testdata/small/Subject/s02-f0001-proband
pt-r8x9pj0tys	https://example.org/cam-testdata/small/Subject/s02-f0009-father
pt-rxqwqab2pf	https://example.org/cam-testdata/small/Subject/s01-f0002-mother
pt-sdhpmoh9yq	https://example.org/cam-testdata/small/Subject/s01-f0004-father
pt-sv38knyk22	https://example.org/cam-testdata/small/Subject/s01-f0007-proband
pt-t3ll8jhskm	https://example.org/cam-testdata/small/Subject/s02-f0001-father
pt-ti0pzgxycp	https://example.org/cam-testdata/small/Subject/s01-f0009-proband
pt-tyk26seuny	https://example.org/cam-testdata/small/Subject/s02-f0004-proband
pt-undm70vrd3	https://example.org/cam-testdata/small/Subject/s02-f0002-father
pt-vvn9rj70ad	https://example.org/cam-testdata/small/Subject/s02-f0005-proband
pt-wjcidufzz8	https://example.org/cam-testdata/small/Subject/s02-f0012-mother
pt-x2oc43ni3s	https://example.org/cam-testdata/small/Subject/s01-f0004-proband
pt-xoyf6cflcc	https://example.org/cam-testdata/small/Subject/s01-f0003-proband
pt-yuolgzovn5	https://example.org/cam-testdata/small/Subject/s02-f0004-father
pt-z07ixekmp1	https://example.org/cam-testdata/small/Subject/s01-f0012-proband
\.


--
-- Data for Name: subjectassertion; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) FROM stdin;
ob-07v25k1nxc	pt-oic36wj8i0	en-ww2ja9pj9i	CAMO:0000019	CAMO:0000011	7577	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-0e6mj0pur7	pt-pkqb7v1zxd	en-7u8yj7j9a2	CAMO:0000017	CAMO:0000011	\N	6815	\N	\N	41.7	\N	ucum:kg/m2	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-0okceq8gjg	pt-sv38knyk22	en-71pdhbpci8	CAMO:0000017	CAMO:0000010	2314	652	1540	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-0r346kcct6	pt-89rj8wzflm	en-bpadpmgmn4	CAMO:0000017	CAMO:0000014	\N	4946	\N	\N	102.6	\N	ucum:cm	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-0s0uft0zh1	pt-p8lz6kia0j	en-9fepya0v24	CAMO:0000017	CAMO:0000014	1288	212	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-0zq5rwg1js	pt-sv38knyk22	en-71pdhbpci8	CAMO:0000016	CAMO:0000014	2314	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-15cq2qptkv	pt-3746e85sta	en-qaspjjc6xk	CAMO:0000019	CAMO:0000011	9809	125	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-19oq3nxuu5	pt-p9wydbuq5q	en-3r27knw98z	CAMO:0000017	CAMO:0000014	12492	5540	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-1gkfv4658t	pt-undm70vrd3	en-piitsol95e	CAMO:0000017	CAMO:0000011	10869	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-2fu8tc9u3d	pt-1ohce2h4jo	en-3gzh6x06zc	CAMO:0000019	CAMO:0000014	18135	4281	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-2j4z228mgu	pt-9mylk1ozmd	\N	CAMO:0000017	CAMO:0000010	1082	765	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-2o9t6ziazg	pt-lo3ubn20z3	en-zm09xauzpg	CAMO:0000017	CAMO:0000011	\N	3575	\N	\N	75.3	\N	ucum:kg	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-2t5wknpu1t	pt-8737trkhec	en-8hv34ena0p	CAMO:0000019	CAMO:0000014	10337	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-2th1055nmz	pt-q5abjhzige	en-fllm9cpfrm	CAMO:0000017	CAMO:0000014	17160	5857	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-39ngxcctf0	pt-r8x9pj0tys	\N	CAMO:0000017	CAMO:0000014	11740	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-3pczgmm2wt	pt-j86rjc1yiy	en-43d39bonyc	CAMO:0000019	CAMO:0000010	11671	9357	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-3q1wqowbls	pt-wjcidufzz8	en-nv2jnkrhov	CAMO:0000019	CAMO:0000010	11482	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-43ksy5k8qe	pt-q5abjhzige	en-fllm9cpfrm	CAMO:0000017	CAMO:0000011	17160	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-4r9dxkahf2	pt-sdhpmoh9yq	en-4ftj1wn9eu	CAMO:0000019	CAMO:0000010	12396	5299	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-56cuke5l8x	pt-sv38knyk22	en-wmnvmcugkg	CAMO:0000016	CAMO:0000014	1657	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-5df8ksfbaj	pt-0yxamgf21w	en-u93vrde8oe	CAMO:0000019	CAMO:0000014	6212	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-5gf0na3qx6	pt-p8lz6kia0j	\N	CAMO:0000019	CAMO:0000011	782	114	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-5j07z09qcl	pt-f39hc6n8dq	en-vw8088hbev	CAMO:0000016	CAMO:0000014	\N	620	\N	\N	110.2	\N	ucum:cm	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-5ocwif8f7h	pt-72iwinqiw2	en-vwr8pv583f	CAMO:0000017	CAMO:0000014	9857	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-5p6v69rwhm	pt-8737trkhec	en-8hv34ena0p	CAMO:0000016	CAMO:0000010	10337	4609	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-5sb1sy59d2	pt-2qhnztec9g	en-8k56b91q99	CAMO:0000016	CAMO:0000010	\N	4395	\N	\N	25.6	\N	ucum:kg/m2	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-5zzox8519x	pt-yuolgzovn5	en-462rqvpjnl	CAMO:0000017	CAMO:0000014	12183	824	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-624mh51411	pt-g7k8bawahu	en-7fmm7lgyl3	CAMO:0000016	CAMO:0000014	3247	3105	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-64w3zhkcw3	pt-f39hc6n8dq	en-ianln70jil	CAMO:0000016	CAMO:0000011	509	258	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-6lmo0ess49	pt-0y0gjl36rz	\N	CAMO:0000017	CAMO:0000011	\N	13960	\N	\N	51	\N	ucum:cm	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-8hq7l06k88	pt-rxqwqab2pf	en-5rb4xuwxbw	CAMO:0000019	CAMO:0000011	16073	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-8vpra2ayrg	pt-ti0pzgxycp	en-p7bwjxjr89	CAMO:0000016	CAMO:0000010	5732	3879	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-941d3lg2xt	pt-2qhnztec9g	en-8k56b91q99	CAMO:0000019	CAMO:0000010	4395	3668	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-9ok8np4pct	pt-sdhpmoh9yq	en-4ftj1wn9eu	CAMO:0000016	CAMO:0000014	12396	11012	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-9r0gkm9a0v	pt-g7k8bawahu	\N	CAMO:0000019	CAMO:0000010	3247	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-9wv520nakf	pt-f39hc6n8dq	en-ianln70jil	CAMO:0000016	CAMO:0000014	\N	509	\N	\N	3.7	\N	ucum:kg	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-a1mdiqw21i	pt-sdhpmoh9yq	en-4ftj1wn9eu	CAMO:0000016	CAMO:0000010	12396	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-a8n11ck7py	pt-r22hejnzwv	\N	CAMO:0000019	CAMO:0000011	\N	1450	\N	\N	71.3	\N	ucum:kg	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-bivhr56z0q	pt-ljv5blx4vb	en-zuhsbjz5wa	CAMO:0000017	CAMO:0000011	17035	9709	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-cfpxagn5v4	pt-hmejx0uz9s	en-uoiadmev43	CAMO:0000019	CAMO:0000014	\N	2504	\N	\N	71.6	\N	ucum:cm	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-cnrubgx669	pt-3heturwy6c	en-r7bzto7yv0	CAMO:0000017	CAMO:0000011	16383	14203	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-cuc7ut368f	pt-ljv5blx4vb	en-zuhsbjz5wa	CAMO:0000016	CAMO:0000014	17035	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-e1rrc4zryl	pt-l98koluj11	en-eeg8biszms	CAMO:0000016	CAMO:0000011	2706	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-eq5hugzgbc	pt-r22hejnzwv	en-m7srkh9qay	CAMO:0000016	CAMO:0000014	2078	925	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-esjw78dqrh	pt-t3ll8jhskm	en-fxlvq5v9oq	CAMO:0000016	CAMO:0000014	\N	11566	\N	\N	107.1	\N	ucum:cm	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-f01pyvexdh	pt-e1qowyg6qe	en-uy3d597ur6	CAMO:0000017	CAMO:0000014	\N	4950	\N	\N	173.1	\N	ucum:cm	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-fek3o3rksv	pt-sdhpmoh9yq	en-4ftj1wn9eu	CAMO:0000019	CAMO:0000011	12396	11076	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-fl2ptdrb84	pt-wjcidufzz8	en-apthh6nh01	CAMO:0000016	CAMO:0000014	11937	3314	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-fquhcpaw0s	pt-pkqb7v1zxd	en-2e0c9af4hv	CAMO:0000017	CAMO:0000010	5931	3385	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-g0px7jqssh	pt-z07ixekmp1	\N	CAMO:0000019	CAMO:0000011	6181	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-h2qtdap1m7	pt-0y0gjl36rz	en-vm322d7vf8	CAMO:0000016	CAMO:0000010	14106	5001	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-htk7avml6x	pt-223dzfx7g4	en-dnj7mbpxwy	CAMO:0000019	CAMO:0000011	17634	4693	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-hv17llr2lv	pt-g7k8bawahu	en-cmnfpzmxej	CAMO:0000019	CAMO:0000011	3779	1628	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-ih2t2v0e6t	pt-g7k8bawahu	en-7fmm7lgyl3	CAMO:0000017	CAMO:0000010	\N	3247	\N	\N	7	\N	ucum:kg	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-irbaooji7l	pt-p8lz6kia0j	en-snfsdthc3l	CAMO:0000019	CAMO:0000014	782	767	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-iw1m17fhef	pt-r8x9pj0tys	en-0ajbzdihrl	CAMO:0000019	CAMO:0000010	13312	13209	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-jj27upzz1q	pt-89rj8wzflm	en-bpadpmgmn4	CAMO:0000019	CAMO:0000011	4946	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-jraowe8b90	pt-sdhpmoh9yq	\N	CAMO:0000017	CAMO:0000010	\N	12396	\N	\N	13	\N	ucum:kg/m2	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-lex7fimy1n	pt-p9wydbuq5q	en-3r27knw98z	CAMO:0000016	CAMO:0000011	\N	12492	\N	\N	60.4	\N	ucum:cm	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-lvr7yp042d	pt-2tcvf9d0mr	\N	CAMO:0000016	CAMO:0000011	17957	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-mu4skpipg9	pt-3746e85sta	en-qaspjjc6xk	CAMO:0000016	CAMO:0000014	9809	4286	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-n8okp00pmo	pt-2px245swmn	en-7099746o3f	CAMO:0000016	CAMO:0000011	\N	13074	\N	\N	121.9	\N	ucum:cm	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-nikc1k9awp	pt-3746e85sta	\N	CAMO:0000017	CAMO:0000014	9809	7018	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-nj8g6isnrb	pt-0y0gjl36rz	en-vm322d7vf8	CAMO:0000019	CAMO:0000010	\N	14106	\N	\N	122.3	\N	ucum:kg	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-nq4g3evmuk	pt-0mz8ptoiqy	en-spobtehzht	CAMO:0000019	CAMO:0000011	17617	11412	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-nyjs6o9qfw	pt-2qhnztec9g	en-8k56b91q99	CAMO:0000017	CAMO:0000014	4395	3124	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-o77ffqj9yp	pt-pkqb7v1zxd	en-zpk2a5e9x0	CAMO:0000017	CAMO:0000010	6618	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-ol5qernx3h	pt-x2oc43ni3s	en-fzvv6gtysy	CAMO:0000017	CAMO:0000010	\N	3282	\N	\N	12.1	\N	ucum:kg	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-ptf2wu7x70	pt-hmejx0uz9s	en-n43dh26vft	CAMO:0000016	CAMO:0000011	2113	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-q11pz25xjt	pt-rxqwqab2pf	en-5rb4xuwxbw	CAMO:0000017	CAMO:0000010	16073	9118	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-r0xke2o5t0	pt-0y0gjl36rz	en-0yzxa17due	CAMO:0000017	CAMO:0000011	13960	529	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-rql34wy0vs	pt-2tcvf9d0mr	en-j4tyrlcsdx	CAMO:0000017	CAMO:0000010	\N	18205	\N	\N	30.3	\N	ucum:kg/m2	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-sq9wxvt5qd	pt-onkaogf9n1	en-aguhbqalry	CAMO:0000019	CAMO:0000011	4694	2448	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-sulm1z02ef	pt-onkaogf9n1	en-aguhbqalry	CAMO:0000016	CAMO:0000014	\N	4694	\N	\N	36.1	\N	ucum:kg/m2	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-txfn4v2b9k	pt-1ohce2h4jo	en-3gzh6x06zc	CAMO:0000016	CAMO:0000014	18135	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-tyjzteh4t3	pt-0y0gjl36rz	en-0yzxa17due	CAMO:0000019	CAMO:0000014	\N	13960	\N	\N	127.6	\N	ucum:kg	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-u2sp9zacus	pt-e1qowyg6qe	en-uy3d597ur6	CAMO:0000016	CAMO:0000014	\N	4950	\N	\N	117.8	\N	ucum:cm	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-u3cv6g91yn	pt-vvn9rj70ad	en-iuq1y5pok6	CAMO:0000016	CAMO:0000014	4567	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-ubrbx6q6xi	pt-tyk26seuny	en-33pjcj2zyr	CAMO:0000019	CAMO:0000014	\N	4886	\N	\N	144.2	\N	ucum:cm	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-uieesu2hpm	pt-hmejx0uz9s	en-uoiadmev43	CAMO:0000017	CAMO:0000011	2504	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-vzkq4zuefe	pt-54i7xpb3so	en-qartmoyz85	CAMO:0000019	CAMO:0000010	\N	4715	\N	\N	146.9	\N	ucum:kg	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-whg2cuw90l	pt-2qhnztec9g	en-8k56b91q99	CAMO:0000016	CAMO:0000010	4395	2990	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-wuv1f67ft6	pt-223dzfx7g4	\N	CAMO:0000019	CAMO:0000014	\N	17634	\N	\N	68.4	\N	ucum:cm	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-xa73tbpyx3	pt-x2oc43ni3s	en-fzvv6gtysy	CAMO:0000017	CAMO:0000011	3282	269	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-xbt5jd77l3	pt-hmejx0uz9s	\N	CAMO:0000016	CAMO:0000014	\N	1690	\N	\N	31.5	\N	ucum:kg	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-xfo2wc2xv5	pt-g7k8bawahu	en-cmnfpzmxej	CAMO:0000017	CAMO:0000011	3779	3093	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-xzea0tg5nn	pt-455yp3stzr	\N	CAMO:0000017	CAMO:0000014	8651	7834	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-y6owd4p9jf	pt-tyk26seuny	en-jeiqsk3o75	CAMO:0000019	CAMO:0000011	6009	4531	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-yap6f4l0fa	pt-r8x9pj0tys	en-7b47r8p2wu	CAMO:0000016	CAMO:0000011	12183	6617	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-ycsswekqji	pt-ti0pzgxycp	en-p7bwjxjr89	CAMO:0000017	CAMO:0000010	5732	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-yi5ioecqje	pt-xoyf6cflcc	en-hty32ttirv	CAMO:0000016	CAMO:0000010	5145	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-ykf3jetwvd	pt-g7k8bawahu	en-7fmm7lgyl3	CAMO:0000019	CAMO:0000010	3247	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-ypnbvvn2kj	pt-p8lz6kia0j	en-snfsdthc3l	CAMO:0000019	CAMO:0000011	782	\N	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-z5aoibr9md	pt-6vj8yjqt9f	en-wk37ruji9h	CAMO:0000017	CAMO:0000014	10108	5913	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
ob-zlpaom14md	pt-sdhpmoh9yq	en-4ftj1wn9eu	CAMO:0000016	CAMO:0000014	12396	5026	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-zonwncqlsv	pt-3746e85sta	en-qaspjjc6xk	CAMO:0000019	CAMO:0000014	9809	5642	\N	\N	\N	\N	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
ob-zxkwmvdrni	pt-2qhnztec9g	en-8k56b91q99	CAMO:0000016	CAMO:0000010	4395	\N	\N	\N	\N	\N	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: subjectassertion_concept; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) FROM stdin;
ob-07v25k1nxc	MONDO:0008608
ob-0e6mj0pur7	loinc:39156-5
ob-0okceq8gjg	HP:0006695
ob-0r346kcct6	loinc:8302-2
ob-0s0uft0zh1	HP:0001631
ob-0zq5rwg1js	MONDO:0002070
ob-15cq2qptkv	MONDO:0002070
ob-19oq3nxuu5	HP:0000821
ob-1gkfv4658t	HP:0001252
ob-2fu8tc9u3d	HP:0006695
ob-2j4z228mgu	HP:0030148
ob-2o9t6ziazg	loinc:29463-7
ob-2t5wknpu1t	HP:0000821
ob-2th1055nmz	HP:0030148
ob-39ngxcctf0	MONDO:0002070
ob-3pczgmm2wt	HP:0001631
ob-3q1wqowbls	HP:0000821
ob-43ksy5k8qe	HP:0001629
ob-4r9dxkahf2	HP:0001252
ob-56cuke5l8x	HP:0001629
ob-5df8ksfbaj	HP:0030148
ob-5gf0na3qx6	HP:0000821
ob-5j07z09qcl	loinc:8302-2
ob-5ocwif8f7h	HP:0030148
ob-5p6v69rwhm	HP:0000821
ob-5sb1sy59d2	loinc:39156-5
ob-5zzox8519x	MONDO:0008608
ob-624mh51411	HP:0030148
ob-64w3zhkcw3	HP:0030148
ob-6lmo0ess49	loinc:8302-2
ob-8hq7l06k88	HP:0006695
ob-8vpra2ayrg	HP:0001631
ob-941d3lg2xt	HP:0006695
ob-9ok8np4pct	MONDO:0008608
ob-9r0gkm9a0v	HP:0000821
ob-9wv520nakf	loinc:29463-7
ob-a1mdiqw21i	HP:0001631
ob-a8n11ck7py	loinc:29463-7
ob-bivhr56z0q	HP:0030148
ob-cfpxagn5v4	loinc:8302-2
ob-cnrubgx669	HP:0000821
ob-cuc7ut368f	HP:0001629
ob-e1rrc4zryl	HP:0006695
ob-eq5hugzgbc	HP:0000821
ob-esjw78dqrh	loinc:8302-2
ob-f01pyvexdh	loinc:8302-2
ob-fek3o3rksv	HP:0000821
ob-fl2ptdrb84	MONDO:0002070
ob-fquhcpaw0s	HP:0001631
ob-g0px7jqssh	HP:0001252
ob-h2qtdap1m7	HP:0001631
ob-htk7avml6x	HP:0001629
ob-hv17llr2lv	HP:0001629
ob-ih2t2v0e6t	loinc:29463-7
ob-irbaooji7l	MONDO:0002070
ob-iw1m17fhef	MONDO:0002070
ob-jj27upzz1q	MONDO:0008608
ob-jraowe8b90	loinc:39156-5
ob-lex7fimy1n	loinc:8302-2
ob-lvr7yp042d	MONDO:0008608
ob-mu4skpipg9	HP:0030148
ob-n8okp00pmo	loinc:8302-2
ob-nikc1k9awp	MONDO:0002070
ob-nj8g6isnrb	loinc:29463-7
ob-nq4g3evmuk	HP:0006695
ob-nyjs6o9qfw	HP:0001252
ob-o77ffqj9yp	HP:0000821
ob-ol5qernx3h	loinc:29463-7
ob-ptf2wu7x70	HP:0001629
ob-q11pz25xjt	MONDO:0002070
ob-r0xke2o5t0	MONDO:0002070
ob-rql34wy0vs	loinc:39156-5
ob-sq9wxvt5qd	HP:0001252
ob-sulm1z02ef	loinc:39156-5
ob-txfn4v2b9k	HP:0001631
ob-tyjzteh4t3	loinc:29463-7
ob-u2sp9zacus	loinc:8302-2
ob-u3cv6g91yn	HP:0001252
ob-ubrbx6q6xi	loinc:8302-2
ob-uieesu2hpm	HP:0000821
ob-vzkq4zuefe	loinc:29463-7
ob-whg2cuw90l	MONDO:0002070
ob-wuv1f67ft6	loinc:8302-2
ob-xa73tbpyx3	HP:0006695
ob-xbt5jd77l3	loinc:29463-7
ob-xfo2wc2xv5	HP:0001252
ob-xzea0tg5nn	HP:0001631
ob-y6owd4p9jf	HP:0000821
ob-yap6f4l0fa	HP:0001252
ob-ycsswekqji	HP:0001252
ob-yi5ioecqje	HP:0001252
ob-ykf3jetwvd	HP:0001631
ob-ypnbvvn2kj	MONDO:0002070
ob-z5aoibr9md	HP:0006695
ob-zlpaom14md	HP:0030148
ob-zonwncqlsv	HP:0001631
ob-zxkwmvdrni	HP:0001631
\.


--
-- Data for Name: subjectassertion_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) FROM stdin;
ob-07v25k1nxc	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-proband-a1
ob-0e6mj0pur7	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-proband-a1
ob-0okceq8gjg	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0007-proband-a3
ob-0r346kcct6	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0008-proband-a2
ob-0s0uft0zh1	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a1
ob-0zq5rwg1js	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0007-proband-a2
ob-15cq2qptkv	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a1
ob-19oq3nxuu5	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-father-a2
ob-1gkfv4658t	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-father-a1
ob-2fu8tc9u3d	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-mother-a2
ob-2j4z228mgu	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-proband-a1
ob-2o9t6ziazg	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0001-proband-a1
ob-2t5wknpu1t	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-mother-a2
ob-2th1055nmz	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-mother-a2
ob-39ngxcctf0	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-father-a2
ob-3pczgmm2wt	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-father-a1
ob-3q1wqowbls	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-mother-a1
ob-43ksy5k8qe	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-mother-a1
ob-4r9dxkahf2	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a4
ob-56cuke5l8x	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0007-proband-a1
ob-5df8ksfbaj	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0007-proband-a1
ob-5gf0na3qx6	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a4
ob-5j07z09qcl	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-proband-a2
ob-5ocwif8f7h	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0010-father-a1
ob-5p6v69rwhm	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-mother-a1
ob-5sb1sy59d2	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a1
ob-5zzox8519x	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-father-a1
ob-624mh51411	https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a5
ob-64w3zhkcw3	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-proband-a3
ob-6lmo0ess49	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a4
ob-8hq7l06k88	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-mother-a1
ob-8vpra2ayrg	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0009-proband-a1
ob-941d3lg2xt	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a3
ob-9ok8np4pct	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a3
ob-9r0gkm9a0v	https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a4
ob-9wv520nakf	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-proband-a1
ob-a1mdiqw21i	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a1
ob-a8n11ck7py	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-proband-a1
ob-bivhr56z0q	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-mother-a1
ob-cfpxagn5v4	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a4
ob-cnrubgx669	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-father-a1
ob-cuc7ut368f	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-mother-a2
ob-e1rrc4zryl	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-proband-a1
ob-eq5hugzgbc	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-proband-a2
ob-esjw78dqrh	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-father-a1
ob-f01pyvexdh	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-proband-a1
ob-fek3o3rksv	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a2
ob-fl2ptdrb84	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-mother-a2
ob-fquhcpaw0s	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-proband-a2
ob-g0px7jqssh	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0012-proband-a1
ob-h2qtdap1m7	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a2
ob-htk7avml6x	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-father-a1
ob-hv17llr2lv	https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a6
ob-ih2t2v0e6t	https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a3
ob-irbaooji7l	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a3
ob-iw1m17fhef	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-father-a1
ob-jj27upzz1q	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0008-proband-a1
ob-jraowe8b90	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a5
ob-lex7fimy1n	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-father-a1
ob-lvr7yp042d	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-mother-a1
ob-mu4skpipg9	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a3
ob-n8okp00pmo	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-mother-a1
ob-nikc1k9awp	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a2
ob-nj8g6isnrb	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a5
ob-nq4g3evmuk	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-mother-a1
ob-nyjs6o9qfw	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a5
ob-o77ffqj9yp	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-proband-a3
ob-ol5qernx3h	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-proband-a2
ob-ptf2wu7x70	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a3
ob-q11pz25xjt	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-mother-a2
ob-r0xke2o5t0	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a3
ob-rql34wy0vs	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-mother-a2
ob-sq9wxvt5qd	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0010-proband-a1
ob-sulm1z02ef	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0010-proband-a2
ob-txfn4v2b9k	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-mother-a1
ob-tyjzteh4t3	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a1
ob-u2sp9zacus	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-proband-a2
ob-u3cv6g91yn	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0005-proband-a1
ob-ubrbx6q6xi	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-proband-a2
ob-uieesu2hpm	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a1
ob-vzkq4zuefe	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-proband-a1
ob-whg2cuw90l	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a2
ob-wuv1f67ft6	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-father-a2
ob-xa73tbpyx3	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-proband-a1
ob-xbt5jd77l3	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a2
ob-xfo2wc2xv5	https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a2
ob-xzea0tg5nn	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-mother-a1
ob-y6owd4p9jf	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-proband-a1
ob-yap6f4l0fa	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-father-a3
ob-ycsswekqji	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0009-proband-a2
ob-yi5ioecqje	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0003-proband-a1
ob-ykf3jetwvd	https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a1
ob-ypnbvvn2kj	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a2
ob-z5aoibr9md	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-father-a1
ob-zlpaom14md	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a6
ob-zonwncqlsv	https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a4
ob-zxkwmvdrni	https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a4
\.


--
-- Data for Name: subjectassertion_value_concept; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) FROM stdin;
ob-07v25k1nxc	snomedct:410516002
ob-0okceq8gjg	snomedct:410515003
ob-0s0uft0zh1	snomedct:410515003
ob-0zq5rwg1js	snomedct:410516002
ob-15cq2qptkv	snomedct:410515003
ob-19oq3nxuu5	snomedct:410515003
ob-1gkfv4658t	snomedct:410516002
ob-2fu8tc9u3d	snomedct:410515003
ob-2j4z228mgu	snomedct:410515003
ob-2t5wknpu1t	snomedct:410516002
ob-2th1055nmz	snomedct:410515003
ob-39ngxcctf0	snomedct:410516002
ob-3pczgmm2wt	snomedct:410515003
ob-3q1wqowbls	snomedct:410516002
ob-43ksy5k8qe	snomedct:410516002
ob-4r9dxkahf2	snomedct:410515003
ob-56cuke5l8x	snomedct:410516002
ob-5df8ksfbaj	snomedct:410516002
ob-5gf0na3qx6	snomedct:410515003
ob-5ocwif8f7h	snomedct:410516002
ob-5p6v69rwhm	snomedct:410515003
ob-5zzox8519x	snomedct:410515003
ob-624mh51411	snomedct:410515003
ob-64w3zhkcw3	snomedct:410515003
ob-8hq7l06k88	snomedct:410516002
ob-8vpra2ayrg	snomedct:410515003
ob-941d3lg2xt	snomedct:410515003
ob-9ok8np4pct	snomedct:410515003
ob-9r0gkm9a0v	snomedct:410516002
ob-a1mdiqw21i	snomedct:410516002
ob-bivhr56z0q	snomedct:410515003
ob-cnrubgx669	snomedct:410515003
ob-cuc7ut368f	snomedct:410516002
ob-e1rrc4zryl	snomedct:410516002
ob-eq5hugzgbc	snomedct:410515003
ob-fek3o3rksv	snomedct:410515003
ob-fl2ptdrb84	snomedct:410515003
ob-fquhcpaw0s	snomedct:410515003
ob-g0px7jqssh	snomedct:410516002
ob-h2qtdap1m7	snomedct:410515003
ob-htk7avml6x	snomedct:410515003
ob-hv17llr2lv	snomedct:410515003
ob-irbaooji7l	snomedct:410515003
ob-iw1m17fhef	snomedct:410515003
ob-jj27upzz1q	snomedct:410516002
ob-lvr7yp042d	snomedct:410516002
ob-mu4skpipg9	snomedct:410515003
ob-nikc1k9awp	snomedct:410515003
ob-nq4g3evmuk	snomedct:410515003
ob-nyjs6o9qfw	snomedct:410515003
ob-o77ffqj9yp	snomedct:410516002
ob-ptf2wu7x70	snomedct:410516002
ob-q11pz25xjt	snomedct:410515003
ob-r0xke2o5t0	snomedct:410515003
ob-sq9wxvt5qd	snomedct:410515003
ob-txfn4v2b9k	snomedct:410516002
ob-u3cv6g91yn	snomedct:410516002
ob-uieesu2hpm	snomedct:410516002
ob-whg2cuw90l	snomedct:410515003
ob-xa73tbpyx3	snomedct:410515003
ob-xfo2wc2xv5	snomedct:410515003
ob-xzea0tg5nn	snomedct:410515003
ob-y6owd4p9jf	snomedct:410515003
ob-yap6f4l0fa	snomedct:410515003
ob-ycsswekqji	snomedct:410516002
ob-yi5ioecqje	snomedct:410516002
ob-ykf3jetwvd	snomedct:410516002
ob-ypnbvvn2kj	snomedct:410516002
ob-z5aoibr9md	snomedct:410515003
ob-zlpaom14md	snomedct:410515003
ob-zonwncqlsv	snomedct:410515003
ob-zxkwmvdrni	snomedct:410516002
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
NCIT:C150428	NCIT:C163988	LIB-S01-F0006-FATHER-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	99373471	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	HWJWRDSXY	2	\N	di-06jca3xq42	OBI:0003090	\N	ad-x5ubww6slu	co-tam2ciyi45	sd-3s8wpdnf71
NCIT:C150428	NCIT:C163988	LIB-S02-F0003-PROBAND-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	52258683	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	H8H5ZDSXY	4	\N	di-2izmbwf21i	OBI:0003090	\N	ad-1yrfxczm23	co-yly4xno8c0	sd-2lx98atcp0
NCIT:C150428	NCIT:C163988	LIB-S01-F0012-PROBAND-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	78362192	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	H3H4ZDSXY	1	\N	di-5t9wtg4dfn	OBI:0003090	\N	ad-x5ubww6slu	co-tam2ciyi45	sd-3s8wpdnf71
NCIT:C150428	NCIT:C163988	LIB-S02-F0004-FATHER-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	86507410	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	HK56DDSXY	2	\N	di-crasecn9p2	OBI:0003090	\N	ad-1yrfxczm23	co-yly4xno8c0	sd-2lx98atcp0
NCIT:C150428	NCIT:C163988	LIB-S01-F0002-PROBAND-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	81685858	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	H4VU9DSXY	3	\N	di-eg9up5x700	OBI:0003090	\N	ad-x5ubww6slu	co-tam2ciyi45	sd-3s8wpdnf71
NCIT:C150428	NCIT:C163988	LIB-S01-F0011-MOTHER-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	93112580	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	HJHVKDSXY	1	\N	di-k59lmfshxk	OBI:0003090	\N	ad-x5ubww6slu	co-tam2ciyi45	sd-3s8wpdnf71
NCIT:C150428	NCIT:C163988	LIB-S02-F0010-PROBAND-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	70603727	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	H9PC1DSXY	4	\N	di-nvwow0b3rz	OBI:0003090	\N	ad-1yrfxczm23	co-yly4xno8c0	sd-2lx98atcp0
NCIT:C150428	NCIT:C163988	LIB-S02-RETURNING-S01-F0005-PROBAND-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	85398268	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	HUX2CDSXY	1	\N	di-o7cll5v0dg	OBI:0003090	\N	ad-1yrfxczm23	co-yly4xno8c0	sd-2lx98atcp0
NCIT:C150428	NCIT:C163988	LIB-S02-F0003-MOTHER-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	98880638	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	H2RQXDSXY	2	\N	di-pl0j3oioax	OBI:0003090	\N	ad-1yrfxczm23	co-yly4xno8c0	sd-2lx98atcp0
NCIT:C150428	NCIT:C163988	LIB-S02-F0011-PROBAND-RNASEQ	NCIT:C192768	t	NCIT:C146817	OBI:0002129	64726719	t	\N	\N	loinc:LA26806-2	rna-seq	kfdrc-rnaseq-workflow	v4.0.0	\N	HJ91CDSXY	2	\N	di-v4fhtfkke0	OBI:0003090	\N	ad-1yrfxczm23	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: transcriptomicsassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) FROM stdin;
di-06jca3xq42	https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0006-father-rnaseq
di-2izmbwf21i	https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0003-proband-rnaseq
di-5t9wtg4dfn	https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0012-proband-rnaseq
di-crasecn9p2	https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0004-father-rnaseq
di-eg9up5x700	https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0002-proband-rnaseq
di-k59lmfshxk	https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0011-mother-rnaseq
di-nvwow0b3rz	https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0010-proband-rnaseq
di-o7cll5v0dg	https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-returning-s01-f0005-proband-rnaseq
di-pl0j3oioax	https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0003-mother-rnaseq
di-v4fhtfkke0	https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0011-proband-rnaseq
\.


--
-- Data for Name: transcriptomicsassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) FROM stdin;
di-06jca3xq42	dr-p5qqgqi01e
di-2izmbwf21i	dr-fb5r2gqpkq
di-5t9wtg4dfn	dr-rqz27f28ok
di-crasecn9p2	dr-a646k39w4v
di-eg9up5x700	dr-4i1ocaghm9
di-k59lmfshxk	dr-r0ne5bv7k4
di-nvwow0b3rz	dr-z2ep1dtny2
di-o7cll5v0dg	dr-1edr5zycs7
di-pl0j3oioax	dr-lb7czn3uvn
di-v4fhtfkke0	dr-yfikl8pkvb
\.


--
-- Data for Name: transcriptomicsassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) FROM stdin;
di-06jca3xq42	bs-mmwh4u6xgb
di-2izmbwf21i	bs-8yrxmmgyc3
di-5t9wtg4dfn	bs-q5a6b9u1zn
di-crasecn9p2	bs-lvyp2a2swe
di-eg9up5x700	bs-8w1pmyml8t
di-k59lmfshxk	bs-xfa4h8iruu
di-nvwow0b3rz	bs-fgxpylqpw2
di-o7cll5v0dg	bs-y8mi9al2z2
di-pl0j3oioax	bs-z08ja02mb2
di-v4fhtfkke0	bs-wjfv7ftvkq
\.


--
-- Data for Name: transcriptomicsassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) FROM stdin;
di-06jca3xq42	pt-9gk8jq9c8a
di-2izmbwf21i	pt-9mylk1ozmd
di-5t9wtg4dfn	pt-z07ixekmp1
di-crasecn9p2	pt-yuolgzovn5
di-eg9up5x700	pt-p8lz6kia0j
di-k59lmfshxk	pt-455yp3stzr
di-nvwow0b3rz	pt-2qhnztec9g
di-o7cll5v0dg	pt-g7k8bawahu
di-pl0j3oioax	pt-2tcvf9d0mr
di-v4fhtfkke0	pt-54i7xpb3so
\.


--
-- Data for Name: virtualbiorepository; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.virtualbiorepository (vbr_id, name, institution, website, vbr_readme, access_policy_id, study_id) FROM stdin;
or-gi4q7opjnl	Barnstead Cold Storage Shed	Sunny Acres Feline Research Cooperative	\N	\N	co-tam2ciyi45	sd-3s8wpdnf71
or-qldlz7ot0k	Willow Creek Sample Silo	Millpond Institute of Feline Studies	\N	\N	co-yly4xno8c0	sd-2lx98atcp0
\.


--
-- Data for Name: virtualbiorepository_contact; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.virtualbiorepository_contact (virtualbiorepository_vbr_id, contact_id) FROM stdin;
or-gi4q7opjnl	1474227128
or-qldlz7ot0k	1864588521
\.


--
-- Data for Name: virtualbiorepository_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

COPY cam.virtualbiorepository_external_id (virtualbiorepository_vbr_id, external_id) FROM stdin;
or-gi4q7opjnl	https://example.org/cam-testdata/small/VirtualBiorepository/s01-vbr
or-qldlz7ot0k	https://example.org/cam-testdata/small/VirtualBiorepository/s02-vbr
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

