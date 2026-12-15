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

INSERT INTO cam.accesspolicy (access_policy_id, data_use_accession, data_use_permission, disease_limitation_source_code, disease_limitation_source_text, disease_limitation_concept, access_description, website) VALUES ('co-4rbnrtd218', NULL, 'DUO:0000042', NULL, NULL, NULL, 'Open to general research use; please credit the farm.', NULL);
INSERT INTO cam.accesspolicy (access_policy_id, data_use_accession, data_use_permission, disease_limitation_source_code, disease_limitation_source_text, disease_limitation_concept, access_description, website) VALUES ('co-tam2ciyi45', NULL, 'DUO:0000007', 'DS-T21-IRB', 'Disease-specific research (trisomy 21), IRB approval required', 'MONDO:0008608', 'Data may be used for any research on feline health.', NULL);
INSERT INTO cam.accesspolicy (access_policy_id, data_use_accession, data_use_permission, disease_limitation_source_code, disease_limitation_source_text, disease_limitation_concept, access_description, website) VALUES ('co-yly4xno8c0', NULL, 'DUO:0000042', NULL, NULL, NULL, 'Use limited to studies of sleep quality.', NULL);


--
-- Data for Name: accesspolicy_data_use_modifier; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.accesspolicy_data_use_modifier (accesspolicy_access_policy_id, data_use_modifier) VALUES ('co-tam2ciyi45', 'DUO:0000021');
INSERT INTO cam.accesspolicy_data_use_modifier (accesspolicy_access_policy_id, data_use_modifier) VALUES ('co-yly4xno8c0', 'DUO:0000045');


--
-- Data for Name: activitydefinition; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-1yrfxczm23', 'RNA sequencing', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-4b1di32cvz', 'Whole genome sequencing', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-9xi4otnkl6', 'Whole genome sequencing', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-azluglneak', 'Blood draw', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-it89pg9x4j', 'Clinical assessment', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-ml3u7ib0d9', 'Long-read sequencing', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-r1t90t7s00', 'SNP genotyping array', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-rnprvso173', 'Clinical assessment', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-scd0u18qye', 'Blood draw', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-stpfly5fo7', 'SNP genotyping array', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-x5ubww6slu', 'RNA sequencing', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.activitydefinition (activity_definition_id, name, description, access_policy_id, study_id) VALUES ('ad-zurd182jco', 'Long-read sequencing', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: activitydefinition_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-1yrfxczm23', 'https://example.org/cam-testdata/small/ActivityDefinition/s02-rnaseq');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-4b1di32cvz', 'https://example.org/cam-testdata/small/ActivityDefinition/s02-wgs');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-9xi4otnkl6', 'https://example.org/cam-testdata/small/ActivityDefinition/s01-wgs');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-azluglneak', 'https://example.org/cam-testdata/small/ActivityDefinition/s02-blood');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-it89pg9x4j', 'https://example.org/cam-testdata/small/ActivityDefinition/s02-clinical');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-ml3u7ib0d9', 'https://example.org/cam-testdata/small/ActivityDefinition/s02-long_read');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-r1t90t7s00', 'https://example.org/cam-testdata/small/ActivityDefinition/s02-snp_array');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-rnprvso173', 'https://example.org/cam-testdata/small/ActivityDefinition/s01-clinical');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-scd0u18qye', 'https://example.org/cam-testdata/small/ActivityDefinition/s01-blood');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-stpfly5fo7', 'https://example.org/cam-testdata/small/ActivityDefinition/s01-snp_array');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-x5ubww6slu', 'https://example.org/cam-testdata/small/ActivityDefinition/s01-rnaseq');
INSERT INTO cam.activitydefinition_external_id (activitydefinition_activity_definition_id, external_id) VALUES ('ad-zurd182jco', 'https://example.org/cam-testdata/small/ActivityDefinition/s01-long_read');


--
-- Data for Name: aliquot; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-0ngmouuyp2', 'bs-x12ulavrim', 'snomedct:103328004', 0.1, 'ucum:ml', 26.9, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-0viwbof506', 'bs-3cqvhqxu4b', 'snomedct:103328004', 0.1, 'ucum:ml', 13.5, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-16ss9qo29h', 'bs-ownnxjyr9y', 'snomedct:103328004', 0.1, 'ucum:ml', 92.5, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-1v4p1q2610', 'bs-fryz5wjfh3', 'snomedct:103328004', 1.1, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-22f1jtgs35', 'bs-8oa86ma9ot', 'snomedct:103328004', 0.1, 'ucum:ml', 60, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-2gjrrrb8tb', 'bs-p6nwre1wat', 'snomedct:103328004', 1, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-3dy3ay2j15', 'bs-xtttky72oh', 'snomedct:103328004', 0.1, 'ucum:ml', 72.4, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-3o7ca8raq9', 'bs-4ez6za4vnj', 'snomedct:103328004', 0.1, 'ucum:ml', 62.8, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-3pyyvmsble', 'bs-xl9a6llxio', 'snomedct:103328004', 0.1, 'ucum:ml', 19, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-3rbmj3ugmz', 'bs-aq1hmsfl13', 'snomedct:103329007', 0.1, 'ucum:ml', 119.8, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-3rrahxyjz4', 'bs-bm46zush6y', 'snomedct:103328004', 0.1, 'ucum:ml', 107, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-48z5i88lm8', 'bs-bm46zush6y', 'snomedct:103328004', 0.1, 'ucum:ml', 102.2, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-4ka871rsb3', 'bs-4b9ztjfcp5', 'snomedct:103329007', 1.7, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-4m39ggckfz', 'bs-9c1grrlh6a', 'snomedct:103328004', 1.9, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-4s96krmxka', 'bs-5yjg25ca69', 'snomedct:103328004', 1.7, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-4ts63cwefo', 'bs-21qpxwci7x', 'snomedct:103328004', 0.1, 'ucum:ml', 74.6, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-4vlwadvloh', 'bs-mff31jzxtq', 'snomedct:103328004', 1, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-54m59kizhx', 'bs-wjfv7ftvkq', 'snomedct:103328004', 1.8, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-5aksfh520m', 'bs-gv857swx92', 'snomedct:103328004', 1.5, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-5t3k3oo1sw', 'bs-79nfayxcy4', 'snomedct:103328004', 1.5, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-6ce6wcr8zh', 'bs-2lujybqhao', 'snomedct:103328004', 0.1, 'ucum:ml', 96.5, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-6e15rf2ieb', 'bs-mkwfg60t6o', 'snomedct:103328004', 0.1, 'ucum:ml', 34.3, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-6mmjmii4ho', 'bs-be24j2t4up', 'snomedct:103328004', 1.1, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-6p6orj1hj6', 'bs-6jmtt7z870', 'snomedct:103328004', 1.2, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-6tvyfdwcl7', 'bs-zznq3y70wq', 'snomedct:103328004', 0.1, 'ucum:ml', 92.6, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-73pcfoqtv2', 'bs-0qv6n0y2td', 'snomedct:103328004', 0.8, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-7hqcr45z83', 'bs-bm46zush6y', 'snomedct:103328004', 0.1, 'ucum:ml', 34.1, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-7i1b5lo0on', 'bs-qm0dlp7ik5', 'snomedct:103328004', 0.1, 'ucum:ml', 106.7, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-7i70mzj7g9', 'bs-z08ja02mb2', 'snomedct:103328004', 1.2, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-7juoebkay0', 'bs-zgjm1sylgy', 'snomedct:103328004', 1.8, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-7w2rt8vhz1', 'bs-fgxpylqpw2', 'snomedct:103329007', 1.7, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-8gqqmbk8hp', 'bs-fgxpylqpw2', 'snomedct:103328004', 1.2, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-8ry2fl26z9', 'bs-88e72vfn35', 'snomedct:103329007', 1, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-8ybofpdgen', 'bs-v2lr3u155f', 'snomedct:103328004', 1.8, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-991tvgauiw', 'bs-5yjg25ca69', 'snomedct:103328004', 1.6, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-9eq4zqc3mf', 'bs-lvyp2a2swe', 'snomedct:103328004', 1.7, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-9puo6belsz', 'bs-po7nbit95v', 'snomedct:103328004', 0.1, 'ucum:ml', 15.2, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-9uzqtyrsvu', 'bs-wjfv7ftvkq', 'snomedct:103329007', 2, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-aadaga8h97', 'bs-x12ulavrim', 'snomedct:103328004', 0.1, 'ucum:ml', 50.3, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-arpe53aayw', 'bs-8yrxmmgyc3', 'snomedct:103328004', 2, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ayj7gr8rp3', 'bs-lvyp2a2swe', 'snomedct:103328004', 1.8, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-bd6xzcdx4r', 'bs-c9m3animcq', 'snomedct:103328004', 0.1, 'ucum:ml', 29.6, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-c6s7xuve79', 'bs-8yrxmmgyc3', 'snomedct:103328004', 0.6, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-cch6bose9l', 'bs-pu48nhp9on', 'snomedct:103328004', 0.1, 'ucum:ml', 119.9, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ckgbuhekax', 'bs-7i4ai02qm7', 'snomedct:103328004', 0.1, 'ucum:ml', 36.3, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-csde1c1rba', 'bs-fpd4arpkia', 'snomedct:103328004', 0.1, 'ucum:ml', 43.7, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-detgv1pb6p', 'bs-mff31jzxtq', 'snomedct:103328004', 0.6, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-dob0skdoec', 'bs-79nfayxcy4', 'snomedct:103328004', 0.5, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-e6qhz5ddqr', 'bs-2lujybqhao', 'snomedct:103328004', 0.1, 'ucum:ml', 12.3, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ee86mv5s1t', 'bs-8w1pmyml8t', 'snomedct:103328004', 2, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-egx5qy4h9p', 'bs-3d9plqby6e', 'snomedct:103328004', 0.7, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-fdcq5iaip7', 'bs-o1smndjojs', 'snomedct:103329007', 0.1, 'ucum:ml', 54.3, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-fwrgs4wu8d', 'bs-q5a6b9u1zn', 'snomedct:103329007', 0.7, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-hc3ioefb7x', 'bs-8ki6aqj1ye', 'snomedct:103328004', 1.2, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-hn7dsco6xr', 'bs-n0rtotub0w', 'snomedct:103328004', 1.7, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-i6k3kz2iak', 'bs-xfa4h8iruu', 'snomedct:103328004', 1.2, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-iowiiy9xyr', 'bs-y341t447ov', 'snomedct:103328004', 0.1, 'ucum:ml', 13.5, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-iv3y9bs92j', 'bs-k29u6tlui0', 'snomedct:103328004', 0.1, 'ucum:ml', 16.8, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-iyac1w9chu', 'bs-4b9ztjfcp5', 'snomedct:103328004', 0.6, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-j3fqerx577', 'bs-z08ja02mb2', 'snomedct:103328004', 0.7, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-j8x2f2ygci', 'bs-zgjm1sylgy', 'snomedct:103328004', 1.7, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-jno52fis77', 'bs-qfaoo63s3j', 'snomedct:103328004', 0.1, 'ucum:ml', 27.7, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-juco6gnq33', 'bs-njlq69izu4', 'snomedct:103328004', 1.5, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-k7506enf1m', 'bs-4738chr6tm', 'snomedct:103328004', 0.1, 'ucum:ml', 53.1, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ka6plzqqjy', 'bs-q5a6b9u1zn', 'snomedct:103328004', 1.6, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-kbabfoc0a9', 'bs-debyobor67', 'snomedct:103328004', 0.1, 'ucum:ml', 33.9, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-keq75yq67k', 'bs-pu48nhp9on', 'snomedct:103328004', 0.1, 'ucum:ml', 94, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-lcygmslqol', 'bs-20483amku9', 'snomedct:103328004', 0.1, 'ucum:ml', 41.7, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-lm0gv02h5s', 'bs-raisncggcv', 'snomedct:103328004', 1.5, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-lq6vx9d429', 'bs-08dyug60bv', 'snomedct:103328004', 0.1, 'ucum:ml', 29.9, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-luol49lz1y', 'bs-4b9ztjfcp5', 'snomedct:103328004', 1.7, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-mcafjfurzc', 'bs-q2nqh2kir8', 'snomedct:103328004', 1, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-mnehcxtvrh', 'bs-20483amku9', 'snomedct:103328004', 0.1, 'ucum:ml', 115.8, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-o82q4cwrsj', 'bs-debyobor67', 'snomedct:103328004', 0.1, 'ucum:ml', 84.8, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-oexq8qttsc', 'bs-xfa4h8iruu', 'snomedct:103328004', 0.8, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ond1ck4zr4', 'bs-v2lr3u155f', 'snomedct:103328004', 1.4, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-orb283bdkq', 'bs-v2rl9yqchx', 'snomedct:103328004', 1.8, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-p2c9rb37ns', 'bs-4738chr6tm', 'snomedct:103328004', 0.1, 'ucum:ml', 30.4, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-p6c15wqedq', 'bs-i68v99tbwy', 'snomedct:103328004', 0.1, 'ucum:ml', 109.8, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-pqrghpnqej', 'bs-mmwh4u6xgb', 'snomedct:103328004', 2, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-q2geubhg7u', 'bs-ienhf20njw', 'snomedct:103328004', 0.1, 'ucum:ml', 80.3, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-q3vhbt21vn', 'bs-qfaoo63s3j', 'snomedct:103328004', 0.1, 'ucum:ml', 26.4, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-qsqrck1rcp', 'bs-i68v99tbwy', 'snomedct:103328004', 0.1, 'ucum:ml', 95.5, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-qvunau8fl1', 'bs-tx6bnw1a0x', 'snomedct:103328004', 0.1, 'ucum:ml', 103.5, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-s87pmz6f5l', 'bs-o1smndjojs', 'snomedct:103328004', 0.1, 'ucum:ml', 105.3, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-sozfhus5kf', 'bs-fryz5wjfh3', 'snomedct:103328004', 0.7, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-sy5uejza11', 'bs-5rgzjle102', 'snomedct:103328004', 0.1, 'ucum:ml', 110.7, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-trdwry25pk', 'bs-y8mi9al2z2', 'snomedct:103328004', 1.6, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-u5g50hnjly', 'bs-08dyug60bv', 'snomedct:103328004', 0.1, 'ucum:ml', 82.2, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ug4ys71w65', 'bs-puia6w6tod', 'snomedct:103328004', 0.8, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ukrk0ov3t0', 'bs-xl9a6llxio', 'snomedct:103328004', 0.1, 'ucum:ml', 13.4, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-uv1ynqpbai', 'bs-zznq3y70wq', 'snomedct:103329007', 0.1, 'ucum:ml', 66.1, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-uw6xb9ube5', 'bs-debyobor67', 'snomedct:103328004', 0.1, 'ucum:ml', 13.1, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-vacfuvfvkn', 'bs-8r09gjn2f4', 'snomedct:103328004', 0.9, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-wq4nrrmnpd', 'bs-9tgznswrol', 'snomedct:103328004', 1.1, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-wtsdrbtu27', 'bs-8w1pmyml8t', 'snomedct:103328004', 1, 'ucum:ml', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-xh6ugxwur7', 'bs-m8xj37twhd', 'snomedct:103329007', 1.5, 'ucum:ml', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-xs9kbtawn7', 'bs-21qpxwci7x', 'snomedct:103328004', 0.1, 'ucum:ml', 44.5, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-y6hqmjvafq', 'bs-mkwfg60t6o', 'snomedct:103328004', 0.1, 'ucum:ml', 106.6, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-yegrxjetsk', 'bs-20483amku9', 'snomedct:103328004', 0.1, 'ucum:ml', 112.9, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-ylp55fyary', 'bs-2lujybqhao', 'snomedct:103328004', 0.1, 'ucum:ml', 18.3, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-yq50qpmmwx', 'bs-4ez6za4vnj', 'snomedct:103328004', 0.1, 'ucum:ml', 54.1, 'ucum:ng/uL', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.aliquot (aliquot_id, sample_id, availability_status, quantity_number, quantity_unit, concentration_number, concentration_unit, access_policy_id, study_id) VALUES ('alq-zcp4avhohv', 'bs-pzhds8cdc8', 'snomedct:103328004', 0.1, 'ucum:ml', 56.1, 'ucum:ng/uL', 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: aliquot_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-0ngmouuyp2', 'https://example.org/cam-testdata/small/Aliquot/s02-f0011-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-0viwbof506', 'https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-16ss9qo29h', 'https://example.org/cam-testdata/small/Aliquot/s02-f0001-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-1v4p1q2610', 'https://example.org/cam-testdata/small/Aliquot/s01-f0010-mother-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-22f1jtgs35', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-2gjrrrb8tb', 'https://example.org/cam-testdata/small/Aliquot/s02-f0008-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-3dy3ay2j15', 'https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0011-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-3o7ca8raq9', 'https://example.org/cam-testdata/small/Aliquot/s01-f0004-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-3pyyvmsble', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-3rbmj3ugmz', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-mother-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-3rrahxyjz4', 'https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-48z5i88lm8', 'https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-4ka871rsb3', 'https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-4m39ggckfz', 'https://example.org/cam-testdata/small/Aliquot/s02-f0005-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-4s96krmxka', 'https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-4ts63cwefo', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-4vlwadvloh', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-54m59kizhx', 'https://example.org/cam-testdata/small/Aliquot/s02-f0011-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-5aksfh520m', 'https://example.org/cam-testdata/small/Aliquot/s01-f0002-mother-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-5t3k3oo1sw', 'https://example.org/cam-testdata/small/Aliquot/s02-f0001-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-6ce6wcr8zh', 'https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-dna-a3');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-6e15rf2ieb', 'https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-6mmjmii4ho', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-6p6orj1hj6', 'https://example.org/cam-testdata/small/Aliquot/s02-f0009-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-6tvyfdwcl7', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-father-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-73pcfoqtv2', 'https://example.org/cam-testdata/small/Aliquot/s02-f0011-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-7hqcr45z83', 'https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-dna-a3');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-7i1b5lo0on', 'https://example.org/cam-testdata/small/Aliquot/s02-f0010-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-7i70mzj7g9', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-mother-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-7juoebkay0', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-mother-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-7w2rt8vhz1', 'https://example.org/cam-testdata/small/Aliquot/s02-f0010-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-8gqqmbk8hp', 'https://example.org/cam-testdata/small/Aliquot/s02-f0010-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-8ry2fl26z9', 'https://example.org/cam-testdata/small/Aliquot/s01-f0004-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-8ybofpdgen', 'https://example.org/cam-testdata/small/Aliquot/s01-f0009-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-991tvgauiw', 'https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-9eq4zqc3mf', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-9puo6belsz', 'https://example.org/cam-testdata/small/Aliquot/s01-f0006-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-9uzqtyrsvu', 'https://example.org/cam-testdata/small/Aliquot/s02-f0011-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-aadaga8h97', 'https://example.org/cam-testdata/small/Aliquot/s02-f0011-father-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-arpe53aayw', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ayj7gr8rp3', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-bd6xzcdx4r', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-c6s7xuve79', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-cch6bose9l', 'https://example.org/cam-testdata/small/Aliquot/s02-f0008-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ckgbuhekax', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-csde1c1rba', 'https://example.org/cam-testdata/small/Aliquot/s01-f0002-mother-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-detgv1pb6p', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-dob0skdoec', 'https://example.org/cam-testdata/small/Aliquot/s02-f0001-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-e6qhz5ddqr', 'https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ee86mv5s1t', 'https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-egx5qy4h9p', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-fdcq5iaip7', 'https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-fwrgs4wu8d', 'https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-hc3ioefb7x', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-hn7dsco6xr', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-i6k3kz2iak', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-iowiiy9xyr', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-iv3y9bs92j', 'https://example.org/cam-testdata/small/Aliquot/s02-f0009-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-iyac1w9chu', 'https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-j3fqerx577', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-mother-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-j8x2f2ygci', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-mother-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-jno52fis77', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-juco6gnq33', 'https://example.org/cam-testdata/small/Aliquot/s01-f0006-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-k7506enf1m', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ka6plzqqjy', 'https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-kbabfoc0a9', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-keq75yq67k', 'https://example.org/cam-testdata/small/Aliquot/s02-f0008-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-lcygmslqol', 'https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-lm0gv02h5s', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-lq6vx9d429', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-luol49lz1y', 'https://example.org/cam-testdata/small/Aliquot/s01-f0008-proband-blood-a3');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-mcafjfurzc', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-mnehcxtvrh', 'https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-dna-a3');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-o82q4cwrsj', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-dna-a3');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-oexq8qttsc', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ond1ck4zr4', 'https://example.org/cam-testdata/small/Aliquot/s01-f0009-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-orb283bdkq', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-p2c9rb37ns', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-father-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-p6c15wqedq', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-pqrghpnqej', 'https://example.org/cam-testdata/small/Aliquot/s01-f0006-father-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-q2geubhg7u', 'https://example.org/cam-testdata/small/Aliquot/s01-f0009-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-q3vhbt21vn', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-qsqrck1rcp', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-qvunau8fl1', 'https://example.org/cam-testdata/small/Aliquot/s02-f0011-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-s87pmz6f5l', 'https://example.org/cam-testdata/small/Aliquot/s02-f0006-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-sozfhus5kf', 'https://example.org/cam-testdata/small/Aliquot/s01-f0010-mother-blood-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-sy5uejza11', 'https://example.org/cam-testdata/small/Aliquot/s02-f0005-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-trdwry25pk', 'https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-u5g50hnjly', 'https://example.org/cam-testdata/small/Aliquot/s02-f0004-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ug4ys71w65', 'https://example.org/cam-testdata/small/Aliquot/s01-f0004-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ukrk0ov3t0', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-uv1ynqpbai', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-father-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-uw6xb9ube5', 'https://example.org/cam-testdata/small/Aliquot/s02-f0012-mother-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-vacfuvfvkn', 'https://example.org/cam-testdata/small/Aliquot/s02-f0002-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-wq4nrrmnpd', 'https://example.org/cam-testdata/small/Aliquot/s01-f0003-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-wtsdrbtu27', 'https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-xh6ugxwur7', 'https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0011-proband-blood-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-xs9kbtawn7', 'https://example.org/cam-testdata/small/Aliquot/s01-f0011-mother-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-y6hqmjvafq', 'https://example.org/cam-testdata/small/Aliquot/s01-f0002-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-yegrxjetsk', 'https://example.org/cam-testdata/small/Aliquot/s01-f0012-proband-dna-a1');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-ylp55fyary', 'https://example.org/cam-testdata/small/Aliquot/s02-returning-s01-f0005-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-yq50qpmmwx', 'https://example.org/cam-testdata/small/Aliquot/s01-f0004-proband-dna-a2');
INSERT INTO cam.aliquot_external_id (aliquot_aliquot_id, external_id) VALUES ('alq-zcp4avhohv', 'https://example.org/cam-testdata/small/Aliquot/s02-f0003-mother-dna-a1');


--
-- Data for Name: assay; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-b7dqapbbit', 'OBI:0002031', NULL, 'ad-stpfly5fo7', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-emmbkaxklg', 'OBI:0002031', NULL, 'ad-r1t90t7s00', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-h3gjoejca1', 'OBI:0002031', NULL, 'ad-stpfly5fo7', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-k720dcuxxe', 'OBI:0002031', NULL, 'ad-r1t90t7s00', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-orygaajj2v', 'OBI:0002031', NULL, 'ad-r1t90t7s00', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-rbzbiezzk7', 'OBI:0002031', NULL, 'ad-stpfly5fo7', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-s2zvdak7k9', 'OBI:0002031', NULL, 'ad-r1t90t7s00', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.assay (assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('di-wbukuxg5eg', 'OBI:0002031', NULL, 'ad-stpfly5fo7', 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: assay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-b7dqapbbit', 'https://example.org/cam-testdata/small/Assay/s01-f0011-mother-snp-array');
INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-emmbkaxklg', 'https://example.org/cam-testdata/small/Assay/s02-returning-s01-f0011-proband-snp-array');
INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-h3gjoejca1', 'https://example.org/cam-testdata/small/Assay/s01-f0002-proband-snp-array');
INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-k720dcuxxe', 'https://example.org/cam-testdata/small/Assay/s02-f0012-father-snp-array');
INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-orygaajj2v', 'https://example.org/cam-testdata/small/Assay/s02-f0001-proband-snp-array');
INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-rbzbiezzk7', 'https://example.org/cam-testdata/small/Assay/s01-f0012-proband-snp-array');
INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-s2zvdak7k9', 'https://example.org/cam-testdata/small/Assay/s02-f0004-proband-snp-array');
INSERT INTO cam.assay_external_id (assay_assay_id, external_id) VALUES ('di-wbukuxg5eg', 'https://example.org/cam-testdata/small/Assay/s01-f0004-proband-snp-array');


--
-- Data for Name: assay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-b7dqapbbit', 'dr-4x0djz0v9g');
INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-emmbkaxklg', 'dr-s6g0aglj4v');
INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-h3gjoejca1', 'dr-yquublihfe');
INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-k720dcuxxe', 'dr-bwpj4xsv97');
INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-orygaajj2v', 'dr-da1l8qnc4u');
INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-rbzbiezzk7', 'dr-h3cznz0cii');
INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-s2zvdak7k9', 'dr-lfd2ffwz7e');
INSERT INTO cam.assay_file_id (assay_assay_id, file_id_file_id) VALUES ('di-wbukuxg5eg', 'dr-m3hvhbjfcp');


--
-- Data for Name: assay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-b7dqapbbit', 'bs-21qpxwci7x');
INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-emmbkaxklg', 'bs-xtttky72oh');
INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-h3gjoejca1', 'bs-mkwfg60t6o');
INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-k720dcuxxe', 'bs-c9m3animcq');
INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-orygaajj2v', 'bs-ownnxjyr9y');
INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-rbzbiezzk7', 'bs-20483amku9');
INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-s2zvdak7k9', 'bs-08dyug60bv');
INSERT INTO cam.assay_sample_id (assay_assay_id, sample_id_sample_id) VALUES ('di-wbukuxg5eg', 'bs-4ez6za4vnj');


--
-- Data for Name: assay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-b7dqapbbit', 'pt-455yp3stzr');
INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-emmbkaxklg', 'pt-ljkuzx3y8h');
INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-h3gjoejca1', 'pt-p8lz6kia0j');
INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-k720dcuxxe', 'pt-j86rjc1yiy');
INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-orygaajj2v', 'pt-r22hejnzwv');
INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-rbzbiezzk7', 'pt-z07ixekmp1');
INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-s2zvdak7k9', 'pt-tyk26seuny');
INSERT INTO cam.assay_subject_id (assay_assay_id, subject_id_subject_id) VALUES ('di-wbukuxg5eg', 'pt-x2oc43ni3s');


--
-- Data for Name: biospecimencollection; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-0fdgkol1qm', 10.53, 'snomedct:82078001', NULL, NULL, NULL, 'en-re5c9kzl4g', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-0p2uztsm0k', 32.14, 'snomedct:82078001', NULL, NULL, NULL, 'en-9anqudvpb6', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-4aflfyecd3', 23.69, 'snomedct:82078001', NULL, NULL, NULL, 'en-xjnxwoy1n5', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-576p85idzp', 16.92, 'snomedct:82078001', NULL, NULL, NULL, 'en-ectdqj2grd', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-5ycxjt04v0', 27.67, 'snomedct:82078001', NULL, NULL, NULL, 'en-wk37ruji9h', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-7ppgj6m09d', 16.24, 'snomedct:82078001', NULL, NULL, NULL, 'en-2e0c9af4hv', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-7x4j5lg88l', 33.94, 'snomedct:82078001', NULL, NULL, NULL, 'en-4ftj1wn9eu', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-81rxkuftog', 2.96, 'snomedct:82078001', NULL, NULL, NULL, 'en-t9bwyprx5q', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-92e3t0yuwr', 12.03, 'snomedct:82078001', NULL, NULL, NULL, 'en-8k56b91q99', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-9cetpr0y47', 33.36, 'snomedct:82078001', NULL, NULL, NULL, 'en-462rqvpjnl', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-ahm7zmwt16', 44.01, 'snomedct:82078001', NULL, NULL, NULL, 'en-5rb4xuwxbw', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-aiptm14ear', 21.28, 'snomedct:82078001', NULL, NULL, NULL, 'en-u91g5noeql', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-ax86yg2qis', 5.52, 'snomedct:82078001', NULL, NULL, NULL, 'en-h0f37za8k9', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-b7q94aowax', 34.2, 'snomedct:82078001', NULL, NULL, NULL, 'en-3r27knw98z', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-ebp5r1lgor', 21.52, 'snomedct:82078001', NULL, NULL, NULL, 'en-ac3zkhkoea', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-fkqy2ieno2', 2.14, 'snomedct:82078001', NULL, NULL, NULL, 'en-snfsdthc3l', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-fpnhjdh9mn', 15.69, 'snomedct:82078001', NULL, NULL, NULL, 'en-p7bwjxjr89', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-fwfvwlq7ea', 31.44, 'snomedct:82078001', NULL, NULL, NULL, 'en-nv2jnkrhov', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-gqstqesa4i', 31.95, 'snomedct:82078001', NULL, NULL, NULL, 'en-43d39bonyc', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-h2t6mxqssl', 44.47, 'snomedct:82078001', NULL, NULL, NULL, 'en-fffupimvbd', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-iw86raqc18', 1.39, 'snomedct:82078001', NULL, NULL, NULL, 'en-ianln70jil', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-lcx5u85hto', 13.38, 'snomedct:82078001', NULL, NULL, NULL, 'en-33pjcj2zyr', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-m4df3fz6lt', 2.63, 'snomedct:82078001', NULL, NULL, NULL, 'en-fhc4rsoon8', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-qge59vsp9x', 49.16, 'snomedct:82078001', NULL, NULL, NULL, 'en-m9b9fyjc49', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-r6rxtowdgg', 17.92, 'snomedct:82078001', NULL, NULL, NULL, 'en-evajlznqjs', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-rwwy83axy6', 12.5, 'snomedct:82078001', NULL, NULL, NULL, 'en-iuq1y5pok6', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-s4kdcpj958', 8.89, 'snomedct:82078001', NULL, NULL, NULL, 'en-7fmm7lgyl3', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-t2k6bwj9eg', 29.2, 'snomedct:82078001', NULL, NULL, NULL, 'en-psdcahprqw', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-w1a2uebbvu', 14.09, 'snomedct:82078001', NULL, NULL, NULL, 'en-hty32ttirv', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-xe1t4yz07s', 3.97, 'snomedct:82078001', NULL, NULL, NULL, 'en-bnamypeobm', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-xmvx574ulv', 13.55, 'snomedct:82078001', NULL, NULL, NULL, 'en-uy3d597ur6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-xoiqgmao8y', 38.22, 'snomedct:82078001', NULL, NULL, NULL, 'en-0yzxa17due', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-ybue3pod7g', 15.44, 'snomedct:82078001', NULL, NULL, NULL, 'en-70d572s02w', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-ych91dvz45', 12.97, 'snomedct:82078001', NULL, NULL, NULL, 'en-3w3yqj345a', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.biospecimencollection (biospecimen_collection_id, age_at_collection, method, site, spatial_qualifier, laterality, encounter_id, access_policy_id, study_id) VALUES ('bsc-zma9347umx', 8.99, 'snomedct:82078001', NULL, NULL, NULL, 'en-fzvv6gtysy', 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: biospecimencollection_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-0fdgkol1qm', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0011-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-0p2uztsm0k', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0009-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-4aflfyecd3', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0011-mother-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-576p85idzp', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0012-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-5ycxjt04v0', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0003-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-7ppgj6m09d', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0006-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-7x4j5lg88l', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0004-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-81rxkuftog', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0003-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-92e3t0yuwr', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0010-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-9cetpr0y47', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0004-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-ahm7zmwt16', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0002-mother-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-aiptm14ear', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0006-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-ax86yg2qis', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0002-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-b7q94aowax', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0011-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-ebp5r1lgor', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0010-mother-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-fkqy2ieno2', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0002-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-fpnhjdh9mn', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0009-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-fwfvwlq7ea', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0012-mother-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-gqstqesa4i', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0012-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-h2t6mxqssl', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0011-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-iw86raqc18', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0012-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-lcx5u85hto', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0004-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-m4df3fz6lt', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0008-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-qge59vsp9x', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0003-mother-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-r6rxtowdgg', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-returning-s01-f0011-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-rwwy83axy6', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0005-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-s4kdcpj958', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-returning-s01-f0005-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-t2k6bwj9eg', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0002-father-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-w1a2uebbvu', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0003-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-xe1t4yz07s', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0001-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-xmvx574ulv', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0011-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-xoiqgmao8y', 'https://example.org/cam-testdata/small/BiospecimenCollection/s02-f0002-mother-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-ybue3pod7g', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0006-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-ych91dvz45', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0008-proband-blood-draw');
INSERT INTO cam.biospecimencollection_external_id (biospecimencollection_biospecimen_collection_id, external_id) VALUES ('bsc-zma9347umx', 'https://example.org/cam-testdata/small/BiospecimenCollection/s01-f0004-proband-blood-draw');


--
-- Data for Name: concept; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000003', NULL, 'CAMO', '0000003', 'Duo', 'This family study includes at a minimum one parent and one affected child.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000004', NULL, 'CAMO', '0000004', 'Trio', 'This family study includes at a minimum two parents of one affected child.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000007', NULL, 'CAMO', '0000007', 'Proband Only', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000010', NULL, 'CAMO', '0000010', 'Survey', 'Data obtained from a survey or questionnaire given to a participant or their representative.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000011', NULL, 'CAMO', '0000011', 'Research Assessment', 'Data obtained by research staff for the study.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000014', NULL, 'CAMO', '0000014', 'Electronic Health Record', 'Data obtained directly from an Electronic Health Record.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000016', NULL, 'CAMO', '0000016', 'Research Staff Asserted', 'Assertion made by research staff.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000017', NULL, 'CAMO', '0000017', 'Healthcare Asserted', 'Assertion documented by a healthcare system or provider.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000019', NULL, 'CAMO', '0000019', 'Participant Asserted', 'Assertion made by a study participant.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000024', NULL, 'CAMO', '0000024', 'Participant', 'Study participant with consent, assent, or waiver of consent.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000025', NULL, 'CAMO', '0000025', 'Non-Participant', 'An individual not directly participating in a study, eg, the subject of a reported family history.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CAMO:0000030', NULL, 'CAMO', '0000030', 'Circular Consensus Sequencing (CCS)', 'Multi-pass reads of libraries with shorter DNA inserts (10kb-30kb).');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:1002-5', NULL, 'CDCREC', '1002-5', 'American Indian or Alaska Native', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:2028-9', NULL, 'CDCREC', '2028-9', 'Asian', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:2054-5', NULL, 'CDCREC', '2054-5', 'Black or African American', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:2076-8', NULL, 'CDCREC', '2076-8', 'Native Hawaiian or Other Pacific Islander', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:2106-3', NULL, 'CDCREC', '2106-3', 'White', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:2118-8', NULL, 'CDCREC', '2118-8', 'Middle Eastern or North African', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:2135-2', NULL, 'CDCREC', '2135-2', 'Hispanic or Latino', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('CDCREC:2186-5', NULL, 'CDCREC', '2186-5', 'Not Hispanic or Latino', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('DUO:0000007', NULL, 'DUO', '0000007', 'disease specific research', 'This data use permission indicates that use is allowed provided it is related to the specified disease.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('DUO:0000021', NULL, 'DUO', '0000021', 'ethics approval required', 'This data use modifier indicates that the requestor must provide documentation of local IRB/ERB approval.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('DUO:0000042', NULL, 'DUO', '0000042', 'general research use', 'This data use permission indicates that use is allowed for general research use for any research purpose.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('DUO:0000045', NULL, 'DUO', '0000045', 'not for profit organisation use only', 'This data use modifier indicates that use of the data is limited to not-for-profit organizations.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0000821', NULL, 'HP', '0000821', 'Hypothyroidism', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0001252', NULL, 'HP', '0001252', 'Hypotonia', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0001629', NULL, 'HP', '0001629', 'Ventricular septal defect', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0001631', NULL, 'HP', '0001631', 'Atrial septal defect', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0006695', NULL, 'HP', '0006695', 'Atrioventricular canal defect', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0012834', NULL, 'HP', '0012834', 'Right', 'Being located on the right side of the body.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0012835', NULL, 'HP', '0012835', 'Left', 'Being located on the left side of the body.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('HP:0030148', NULL, 'HP', '0030148', 'Heart murmur', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:007', NULL, 'KIN', '007', 'isBiologicalSiblingOf', 'A relation between two people that have one or both biological parents in common.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:008', NULL, 'KIN', '008', 'isFullsiblingOf', 'A relation between two people that have both biological parents in common.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:009', NULL, 'KIN', '009', 'isMultipleBirthSiblingOf', 'A relation between two people born at the same birth.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:012', NULL, 'KIN', '012', 'isHalfSiblingOf', 'A relation between two people that have a single biological parent in common.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:013', NULL, 'KIN', '013', 'isParentalSiblingOf', 'A relation that indicates that a person is the sibling of a parent of another person.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:014', NULL, 'KIN', '014', 'isCousinOf', 'A relation between a person and a child of that person''s uncle or aunt.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:017', NULL, 'KIN', '017', 'isGrandparentOf', 'A relation between a person and a child of that person''s child.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:024', NULL, 'KIN', '024', 'isSiblingFigureOf', 'A relation between two people that has all or some of the characteristics of a sibling relationship.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:025', NULL, 'KIN', '025', 'isStepSiblingOf', 'A relation between children born of two different families who have been joined by marriage, defacto or otherwise, of at least one of their respective parents.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:027', NULL, 'KIN', '027', 'isBiologicalMotherOf', 'A relation that indicates that a person is the biological mother of another person.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:028', NULL, 'KIN', '028', 'isBiologicalFatherOf', 'A relation that indicates that a person is the biological father of another person.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:032', NULL, 'KIN', '032', 'isBiologicalChildOf', 'A relation that indicates that a person is the biological child of another person.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('KIN:036', NULL, 'KIN', '036', 'isGrandchildOf', 'A relation between a person and a parent of that person''s parent.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('MONDO:0002070', NULL, 'MONDO', '0002070', 'ventricular septal defect', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('MONDO:0008608', NULL, 'MONDO', '0008608', 'Down syndrome', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('MS:1000568', NULL, 'MS', '1000568', 'MD5', 'MD5 (Message-Digest algorithm 5) is a (now deprecated) cryptographic hash function with a 128-bit hash value used to check the integrity of files.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('MS:1000569', NULL, 'MS', '1000569', 'SHA-1', 'SHA-1 (Secure Hash Algorithm-1) is a cryptographic hash function designed by the National Security Agency (NSA). It is also used to verify file integrity. Since 2011 it has been deprecated by the NIST as a U. S. government standard.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C101294', NULL, 'NCIT', 'C101294', 'Whole Genome Sequencing', 'A procedure that can determine the DNA sequence for nearly the entire genome of an individual.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C146817', NULL, 'NCIT', 'C146817', 'Illumina Sequencing', 'Illumina Sequencing');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C146819', NULL, 'NCIT', 'C146819', 'SMRT Sequencing', 'SMRT Sequencing');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C150428', NULL, 'NCIT', 'C150428', 'First-strand Library Sequencing', 'Directional sequencing, where the first read (or the only read in case of single end reads) is from the complement strand.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C163988', NULL, 'NCIT', 'C163988', 'Poly-A Enriched Genomic Library', 'A genomic library where the sample has been subjected to enrichment via binding to immobilized poly-T oligonucleotides, which will preferentially isolate polyadenylated (poly-A) RNAs.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C192768', NULL, 'NCIT', 'C192768', 'RNA Sequence Analysis', 'The determination of the sequence of purines and pyrimidines in a sample containing ribonucleic acid (RNA).');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C199314', NULL, 'NCIT', 'C199314', 'Adulthood', 'A time period in the human lifespan when full physical and intellectual maturity have been attained, which generally follows adolescence.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C89345', NULL, 'NCIT', 'C89345', 'Childhood', 'A time period that begins at the beginning of the human embryonic stage and continues until the end of adolescence.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('NCIT:C89889', NULL, 'NCIT', 'C89889', 'Infancy', 'A human life stage that begins at birth and continues until twelve complete months of age.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0000257', NULL, 'OBI', '0000257', 'DNA extraction', 'A DNA extraction is a nucleic acid extraction where the desired output material is DNA.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0000626', NULL, 'OBI', '0000626', 'DNA sequencing assay', 'A sequencing assay which determines information on the sequence of a DNA molecule.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0000819', NULL, 'OBI', '0000819', 'anticoagulant tube storage of blood specimen', 'Storage of a blood specimen in a tube with anticoagulant');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0000915', NULL, 'OBI', '0000915', 'freezing storage', 'A storage process in temperature that maintenance the frozen status of the stored entities.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0001051', NULL, 'OBI', '0001051', 'DNA extract', 'The output of an extraction process in which DNA molecules are purified in order to exclude DNA from organellas.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0002031', NULL, 'OBI', '0002031', 'genotyping by SNP array assay', 'A genotyping by array assay that uses SNP array technology.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0002117', NULL, 'OBI', '0002117', 'whole genome sequencing assay', 'A DNA sequencing assay that intends to provide information about the sequence of an entire genome of an organism.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0002129', NULL, 'OBI', '0002129', 'Illumina HiSeq X Ten', 'A DNA sequencer that consists of a set of 10 HiSeq X Sequencing Systems.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('OBI:0003090', NULL, 'OBI', '0003090', 'bulk RNA-seq assay', 'A transcription profiling by RNA sequencing assay in which the sample that is sequenced is derived from a collection of cells, such as a tissue sample or entire cell culture, and therefore provides results representative of the aggregate of sample cells.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('UBERON:0000178', NULL, 'UBERON', '0000178', 'blood', 'A fluid that is composed of blood plasma and erythrocytes.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:data_0863', NULL, 'edam', 'data_0863', 'Sequence alignment', 'Alignment of multiple molecular sequences.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:data_3110', NULL, 'edam', 'data_3110', 'Raw microarray data', 'Raw data (typically MIAME-compliant) for hybridisations from a microarray experiment.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:data_3494', NULL, 'edam', 'data_3494', 'DNA sequence', 'A DNA sequence.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:data_3498', NULL, 'edam', 'data_3498', 'Sequence variations', 'Data on gene sequence variations resulting large-scale genotyping and DNA sequencing projects.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:format_2572', NULL, 'edam', 'format_2572', 'BAM', 'BAM format, the binary, BGZF-formatted compressed version of SAM format for alignment of nucleotide sequences (e.g. sequencing reads) to (a) reference sequence(s). May contain base-call and alignment qualities and other data.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:format_3016', NULL, 'edam', 'format_3016', 'VCF', 'Variant Call Format (VCF) is tabular format for storing genomic sequence variations.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:format_3462', NULL, 'edam', 'format_3462', 'CRAM', 'Reference-based compression of alignment format.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:format_3475', NULL, 'edam', 'format_3475', 'TSV', 'Tabular data represented as tab-separated values in a text file.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:format_3578', NULL, 'edam', 'format_3578', 'IDAT', 'Proprietary file format for (raw) BeadArray data used by genomewide profiling platforms from Illumina Inc. This format is output directly from the scanner and stores summary intensities for each probe-type on an array.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:topic_0199', NULL, 'edam', 'topic_0199', 'Genetic variation', 'Stable, naturally occurring mutations in a nucleotide sequence including alleles, naturally occurring mutations such as single base nucleotide substitutions, deletions and insertions, RFLPs and other polymorphisms.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:topic_0625', NULL, 'edam', 'topic_0625', 'Genotype and phenotype', 'The study of genetic constitution of a living entity, such as an individual, and organism, a cell and so on, typically with respect to a particular observable phenotypic traits, or resources concerning such traits, which might be an aspect of biochemistry, physiology, morphology, anatomy, development and so on.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:topic_2885', NULL, 'edam', 'topic_2885', 'DNA polymorphism', 'DNA polymorphism.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:topic_3168', NULL, 'edam', 'topic_3168', 'Sequencing', 'The determination of complete (typically nucleotide) sequences, including those of genomes (full genome sequencing, de novo sequencing and resequencing), amplicons and transcriptomes.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:topic_3170', NULL, 'edam', 'topic_3170', 'RNA-Seq', 'A topic concerning high-throughput sequencing of cDNA to measure the RNA content (transcriptome) of a sample, for example, to investigate how different alleles of a gene are expressed, detect post-transcriptional mutations or identify gene fusions.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:topic_3173', NULL, 'edam', 'topic_3173', 'Epigenomics', 'The study of the epigenetic modifications of a whole cell, tissue, organism etc.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('edam:topic_3673', NULL, 'edam', 'topic_3673', 'Whole genome sequencing', 'Laboratory technique to sequence the complete DNA sequence of an organism''s genome at a single time.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('loinc:29463-7', NULL, 'loinc', '29463-7', 'Body Weight', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('loinc:39156-5', NULL, 'loinc', '39156-5', 'Body Mass Index', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('loinc:8302-2', NULL, 'loinc', '8302-2', 'Body Height', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('loinc:LA26806-2', NULL, 'loinc', 'LA26806-2', 'GRCh38', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D001520', NULL, 'mesh', 'D001520', 'Behavior and Behavior Mechanisms', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D003430', NULL, 'mesh', 'D003430', 'Cross-Sectional Studies', 'Studies in which the presence or absence of disease or other health-related variables are determined in each member of the study population or in a representative sample at one particular time. This contrasts with LONGITUDINAL STUDIES which are followed over a period of time.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D006330', NULL, 'mesh', 'D006330', 'Congenital Heart Defects', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D007154', NULL, 'mesh', 'D007154', 'Immune System Diseases', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D008137', NULL, 'mesh', 'D008137', 'Longitudinal Studies', 'Studies in which variables relating to an individual or group of individuals are assessed over a period of time.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D013568', NULL, 'mesh', 'D013568', 'All Co-occurring Conditions', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D015331', NULL, 'mesh', 'D015331', 'Cohort Studies', 'Studies in which subsets of a defined population are identified. These groups may or may not be exposed to factors hypothesized to influence the probability of the occurrence of a particular disease or other outcome. Cohorts are defined populations which, as a whole, are followed in an attempt to determine distinguishing subgroup characteristics.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('mesh:D016022', NULL, 'mesh', 'D016022', 'Case-Control Studies', 'Comparisons that start with the identification of persons with the disease or outcome of interest and a control (comparison, referent) group without the disease or outcome of interest. The relationship of an attribute is examined by comparing both groups with regard to the frequency or levels of outcome over time.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:103328004', NULL, 'snomedct', '103328004', 'Available', 'The item is available to users, authorization/request permitting.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:103329007', NULL, 'snomedct', '103329007', 'Unavailable', 'The item is not available to users.');
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:24028007', NULL, 'snomedct', '24028007', 'Right', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:248152002', NULL, 'snomedct', '248152002', 'Female', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:248153007', NULL, 'snomedct', '248153007', 'Male', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:261665006', NULL, 'snomedct', '261665006', 'Unknown', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:410515003', NULL, 'snomedct', '410515003', 'Known present', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:410516002', NULL, 'snomedct', '410516002', 'Known absent', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:419099009', NULL, 'snomedct', '419099009', 'Dead', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:438949009', NULL, 'snomedct', '438949009', 'Alive', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:72705000', NULL, 'snomedct', '72705000', 'Mother', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:7771000', NULL, 'snomedct', '7771000', 'Left', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:82078001', NULL, 'snomedct', '82078001', 'Collection of blood specimen for laboratory', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('snomedct:85900004', NULL, 'snomedct', '85900004', 'Proband', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('ucum:cm', NULL, 'ucum', 'cm', 'cm', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('ucum:kg', NULL, 'ucum', 'kg', 'Kilograms', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('ucum:kg/m2', NULL, 'ucum', 'kg/m2', 'kg/m2', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('ucum:ml', NULL, 'ucum', 'ml', 'ml', NULL);
INSERT INTO cam.concept (concept_curie, concept_id, vocabulary_prefix, concept_code, display, definition) VALUES ('ucum:ng/uL', NULL, 'ucum', 'ng/uL', 'nanogram per microliter', NULL);


--
-- Data for Name: conceptrelationship; Type: TABLE DATA; Schema: cam; Owner: -
--



--
-- Data for Name: dataset; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.dataset (dataset_id, name, description, do_id, data_collection_start, data_collection_end, access_policy_id, study_id) VALUES ('ls-1154czjcje', 'NeighNeigh Equine data release 5', NULL, 'https://doi.org/10.5072/cam-testdata.grdggrel', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.dataset (dataset_id, name, description, do_id, data_collection_start, data_collection_end, access_policy_id, study_id) VALUES ('ls-ba4m1f3o7k', 'MaaMaa Caprine data release 1', NULL, 'https://doi.org/10.5072/cam-testdata.jiktz896', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: dataset_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.dataset_external_id (dataset_dataset_id, external_id) VALUES ('ls-1154czjcje', 'https://example.org/cam-testdata/small/Dataset/s02-release-1');
INSERT INTO cam.dataset_external_id (dataset_dataset_id, external_id) VALUES ('ls-ba4m1f3o7k', 'https://example.org/cam-testdata/small/Dataset/s01-release-1');


--
-- Data for Name: dataset_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-1edr5zycs7');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-57nzhcprk0');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-6rz35r1dcn');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-7cmrrchrb2');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-9gn7m31rwj');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-a646k39w4v');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-am7lr2y8ef');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-bwpj4xsv97');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-czqmekc4k9');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-da1l8qnc4u');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-dv899gzt40');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-fb5r2gqpkq');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-gfqyfal0g4');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-i5ngklk1au');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-jttmffjdeu');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-ko8n1f4o85');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-kxejd1xust');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-l4caxcumdx');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-lb7czn3uvn');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-lfd2ffwz7e');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-lix3bceyj5');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-mkn4epe5c0');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-nt2q04ykzv');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-pl4h7luiyj');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-q8dppwlx74');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-rthti3h8qh');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-s6g0aglj4v');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-u9la8l8rae');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-vqp87va56v');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-wjooqqfn1g');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-wyy6htjq29');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-yayajfc9i6');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-yfikl8pkvb');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-z2ep1dtny2');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-1154czjcje', 'dr-zmk9npxmdg');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-3ay88rjpq7');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-4i1ocaghm9');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-4x0djz0v9g');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-5u4yj6t1qz');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-a5t68p77a3');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-ay99mw28h9');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-fdxdtru8l2');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-fpe7cm9118');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-h3cznz0cii');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-l2tutwpe1u');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-m3hvhbjfcp');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-p5qqgqi01e');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-pasezan1az');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-r0ne5bv7k4');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-rqz27f28ok');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-w6fcc1x2x3');
INSERT INTO cam.dataset_file_id (dataset_dataset_id, file_id_file_id) VALUES ('ls-ba4m1f3o7k', 'dr-yquublihfe');


--
-- Data for Name: dataset_publication; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.dataset_publication (dataset_dataset_id, publication_id) VALUES ('ls-1154czjcje', 1999918431);
INSERT INTO cam.dataset_publication (dataset_dataset_id, publication_id) VALUES ('ls-ba4m1f3o7k', 875054195);


--
-- Data for Name: demographics; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-0mz8ptoiqy', 'snomedct:248152002', 'CDCREC:2135-2', 17617, 'snomedct:438949009', 17252, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-0y0gjl36rz', 'snomedct:248152002', 'CDCREC:2135-2', 14106, 'snomedct:438949009', 13960, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-0yxamgf21w', 'snomedct:248152002', 'CDCREC:2186-5', 6212, 'snomedct:438949009', 6212, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-1ohce2h4jo', 'snomedct:248152002', 'CDCREC:2135-2', 19005, 'snomedct:419099009', 17830, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-223dzfx7g4', 'snomedct:248153007', 'CDCREC:2135-2', 17634, 'snomedct:438949009', 17634, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-2px245swmn', 'snomedct:248152002', 'CDCREC:2135-2', 13303, 'snomedct:438949009', 12448, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-2qhnztec9g', 'snomedct:248152002', 'CDCREC:2186-5', 4395, 'snomedct:438949009', 4395, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-2tcvf9d0mr', 'snomedct:248152002', 'CDCREC:2186-5', 18758, 'snomedct:419099009', 17957, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-3746e85sta', 'snomedct:248152002', 'CDCREC:2135-2', 9809, 'snomedct:438949009', 9809, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-3heturwy6c', 'snomedct:248153007', 'CDCREC:2135-2', 16383, 'snomedct:438949009', 16242, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-455yp3stzr', 'snomedct:248152002', 'CDCREC:2135-2', 9069, 'snomedct:438949009', 8651, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-54i7xpb3so', 'snomedct:248153007', 'CDCREC:2135-2', 4715, 'snomedct:438949009', 3847, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-6vj8yjqt9f', 'snomedct:248153007', 'CDCREC:2135-2', 10108, 'snomedct:438949009', 10108, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-72iwinqiw2', 'snomedct:248153007', 'CDCREC:2186-5', 11013, 'snomedct:438949009', 9857, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-8737trkhec', 'snomedct:248152002', 'CDCREC:2186-5', 10337, 'snomedct:438949009', 9599, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-89rj8wzflm', 'snomedct:248153007', 'CDCREC:2186-5', 4946, 'snomedct:438949009', 4737, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-9gk8jq9c8a', 'snomedct:248153007', 'CDCREC:2135-2', 8882, 'snomedct:438949009', 7774, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-9mylk1ozmd', 'snomedct:248153007', 'CDCREC:2186-5', 1556, 'snomedct:438949009', 1082, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-a15eslmrz3', 'snomedct:248152002', 'CDCREC:2186-5', 12656, 'snomedct:438949009', 11982, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-e1qowyg6qe', 'snomedct:248152002', 'CDCREC:2186-5', 4950, 'snomedct:438949009', 4950, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-f39hc6n8dq', 'snomedct:248153007', 'CDCREC:2135-2', 620, 'snomedct:438949009', 509, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-fhfb8mfhx3', 'snomedct:248153007', 'CDCREC:2135-2', 960, 'snomedct:438949009', 960, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-g7k8bawahu', 'snomedct:261665006', 'CDCREC:2186-5', 4104, 'snomedct:419099009', 3247, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-hmejx0uz9s', 'snomedct:248153007', 'CDCREC:2186-5', 2574, 'snomedct:419099009', 1690, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-j86rjc1yiy', 'snomedct:248153007', 'CDCREC:2186-5', 11671, 'snomedct:438949009', 11671, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-ju11ude3rq', 'snomedct:261665006', 'CDCREC:2186-5', 3284, 'snomedct:438949009', 1914, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-l98koluj11', 'snomedct:248153007', 'snomedct:261665006', 2706, 'snomedct:438949009', 2017, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-ljkuzx3y8h', 'snomedct:248152002', 'CDCREC:2186-5', 7872, 'snomedct:438949009', 6546, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-ljv5blx4vb', 'snomedct:248152002', 'snomedct:261665006', 18232, 'snomedct:438949009', 16546, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-lo3ubn20z3', 'snomedct:248152002', 'CDCREC:2135-2', 4164, 'snomedct:438949009', 3575, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-m9q9s4y6en', 'snomedct:248152002', 'CDCREC:2135-2', 8081, 'snomedct:438949009', 7862, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-oic36wj8i0', 'snomedct:248152002', 'CDCREC:2186-5', 8368, 'snomedct:419099009', 5641, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-onkaogf9n1', 'snomedct:248152002', 'CDCREC:2186-5', 4984, 'snomedct:438949009', 4424, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-p8lz6kia0j', 'snomedct:248153007', 'CDCREC:2186-5', 1288, 'snomedct:438949009', 782, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-p9wydbuq5q', 'snomedct:248153007', 'CDCREC:2186-5', 12492, 'snomedct:438949009', 12492, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-pkqb7v1zxd', 'snomedct:248152002', 'CDCREC:2186-5', 7106, 'snomedct:438949009', 5931, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-q5abjhzige', 'snomedct:248152002', 'CDCREC:2186-5', 17160, 'snomedct:438949009', 17160, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-r22hejnzwv', 'snomedct:248153007', 'snomedct:261665006', 2078, 'snomedct:438949009', 1450, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-r8x9pj0tys', 'snomedct:248153007', 'CDCREC:2135-2', 13312, 'snomedct:438949009', 11740, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-rxqwqab2pf', 'snomedct:248152002', 'CDCREC:2135-2', 16527, 'snomedct:438949009', 16073, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-sdhpmoh9yq', 'snomedct:248153007', 'CDCREC:2186-5', 12396, 'snomedct:438949009', 12396, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-sv38knyk22', 'snomedct:248152002', 'CDCREC:2135-2', 2314, 'snomedct:438949009', 1657, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-t3ll8jhskm', 'snomedct:248153007', 'CDCREC:2186-5', 11566, 'snomedct:438949009', 11327, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-ti0pzgxycp', 'snomedct:248153007', 'snomedct:261665006', 5732, 'snomedct:438949009', 5732, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-tyk26seuny', 'snomedct:248153007', 'CDCREC:2135-2', 6009, 'snomedct:438949009', 4886, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-undm70vrd3', 'snomedct:248153007', 'CDCREC:2186-5', 12491, 'snomedct:438949009', 10665, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-vvn9rj70ad', 'snomedct:248153007', 'CDCREC:2186-5', 5212, 'snomedct:438949009', 4567, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-wjcidufzz8', 'snomedct:248152002', 'CDCREC:2186-5', 12371, 'snomedct:438949009', 11482, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-x2oc43ni3s', 'snomedct:248152002', 'CDCREC:2135-2', 3282, 'snomedct:438949009', 3282, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-xoyf6cflcc', 'snomedct:248153007', 'CDCREC:2186-5', 5145, 'snomedct:438949009', 5145, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-yuolgzovn5', 'snomedct:248153007', 'CDCREC:2135-2', 12718, 'snomedct:438949009', 12183, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.demographics (subject_id, sex, ethnicity, age_at_last_vital_status, vital_status, age_at_first_engagement, access_policy_id, study_id) VALUES ('pt-z07ixekmp1', 'snomedct:248152002', 'snomedct:261665006', 6455, 'snomedct:438949009', 6181, 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: demographics_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-0mz8ptoiqy', 'https://example.org/cam-testdata/small/Demographics/s02-f0004-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-0y0gjl36rz', 'https://example.org/cam-testdata/small/Demographics/s02-f0002-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-0yxamgf21w', 'https://example.org/cam-testdata/small/Demographics/s02-f0007-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-1ohce2h4jo', 'https://example.org/cam-testdata/small/Demographics/s02-f0009-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-223dzfx7g4', 'https://example.org/cam-testdata/small/Demographics/s01-f0002-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-2px245swmn', 'https://example.org/cam-testdata/small/Demographics/s02-f0010-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-2qhnztec9g', 'https://example.org/cam-testdata/small/Demographics/s02-f0010-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-2tcvf9d0mr', 'https://example.org/cam-testdata/small/Demographics/s02-f0003-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-3746e85sta', 'https://example.org/cam-testdata/small/Demographics/s01-f0006-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-3heturwy6c', 'https://example.org/cam-testdata/small/Demographics/s02-f0011-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-455yp3stzr', 'https://example.org/cam-testdata/small/Demographics/s01-f0011-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-54i7xpb3so', 'https://example.org/cam-testdata/small/Demographics/s02-f0011-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-6vj8yjqt9f', 'https://example.org/cam-testdata/small/Demographics/s02-f0003-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-72iwinqiw2', 'https://example.org/cam-testdata/small/Demographics/s01-f0010-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-8737trkhec', 'https://example.org/cam-testdata/small/Demographics/s02-f0011-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-89rj8wzflm', 'https://example.org/cam-testdata/small/Demographics/s01-f0008-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-9gk8jq9c8a', 'https://example.org/cam-testdata/small/Demographics/s01-f0006-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-9mylk1ozmd', 'https://example.org/cam-testdata/small/Demographics/s02-f0003-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-a15eslmrz3', 'https://example.org/cam-testdata/small/Demographics/s01-f0004-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-e1qowyg6qe', 'https://example.org/cam-testdata/small/Demographics/s01-f0011-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-f39hc6n8dq', 'https://example.org/cam-testdata/small/Demographics/s02-f0012-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-fhfb8mfhx3', 'https://example.org/cam-testdata/small/Demographics/s02-f0008-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-g7k8bawahu', 'https://example.org/cam-testdata/small/Demographics/s02-returning-s01-f0005-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-hmejx0uz9s', 'https://example.org/cam-testdata/small/Demographics/s02-f0009-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-j86rjc1yiy', 'https://example.org/cam-testdata/small/Demographics/s02-f0012-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-ju11ude3rq', 'https://example.org/cam-testdata/small/Demographics/s01-f0005-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-l98koluj11', 'https://example.org/cam-testdata/small/Demographics/s02-f0002-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-ljkuzx3y8h', 'https://example.org/cam-testdata/small/Demographics/s02-returning-s01-f0011-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-ljv5blx4vb', 'https://example.org/cam-testdata/small/Demographics/s02-f0006-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-lo3ubn20z3', 'https://example.org/cam-testdata/small/Demographics/s01-f0001-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-m9q9s4y6en', 'https://example.org/cam-testdata/small/Demographics/s01-f0010-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-oic36wj8i0', 'https://example.org/cam-testdata/small/Demographics/s01-f0006-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-onkaogf9n1', 'https://example.org/cam-testdata/small/Demographics/s01-f0010-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-p8lz6kia0j', 'https://example.org/cam-testdata/small/Demographics/s01-f0002-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-p9wydbuq5q', 'https://example.org/cam-testdata/small/Demographics/s01-f0011-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-pkqb7v1zxd', 'https://example.org/cam-testdata/small/Demographics/s02-f0006-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-q5abjhzige', 'https://example.org/cam-testdata/small/Demographics/s02-f0001-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-r22hejnzwv', 'https://example.org/cam-testdata/small/Demographics/s02-f0001-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-r8x9pj0tys', 'https://example.org/cam-testdata/small/Demographics/s02-f0009-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-rxqwqab2pf', 'https://example.org/cam-testdata/small/Demographics/s01-f0002-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-sdhpmoh9yq', 'https://example.org/cam-testdata/small/Demographics/s01-f0004-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-sv38knyk22', 'https://example.org/cam-testdata/small/Demographics/s01-f0007-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-t3ll8jhskm', 'https://example.org/cam-testdata/small/Demographics/s02-f0001-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-ti0pzgxycp', 'https://example.org/cam-testdata/small/Demographics/s01-f0009-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-tyk26seuny', 'https://example.org/cam-testdata/small/Demographics/s02-f0004-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-undm70vrd3', 'https://example.org/cam-testdata/small/Demographics/s02-f0002-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-vvn9rj70ad', 'https://example.org/cam-testdata/small/Demographics/s02-f0005-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-wjcidufzz8', 'https://example.org/cam-testdata/small/Demographics/s02-f0012-mother');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-x2oc43ni3s', 'https://example.org/cam-testdata/small/Demographics/s01-f0004-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-xoyf6cflcc', 'https://example.org/cam-testdata/small/Demographics/s01-f0003-proband');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-yuolgzovn5', 'https://example.org/cam-testdata/small/Demographics/s02-f0004-father');
INSERT INTO cam.demographics_external_id (demographics_subject_id, external_id) VALUES ('pt-z07ixekmp1', 'https://example.org/cam-testdata/small/Demographics/s01-f0012-proband');


--
-- Data for Name: demographics_race; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-0mz8ptoiqy', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-0y0gjl36rz', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-0yxamgf21w', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-1ohce2h4jo', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-223dzfx7g4', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-2px245swmn', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-2qhnztec9g', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-2tcvf9d0mr', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-3746e85sta', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-3746e85sta', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-3heturwy6c', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-3heturwy6c', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-455yp3stzr', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-54i7xpb3so', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-6vj8yjqt9f', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-72iwinqiw2', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-8737trkhec', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-89rj8wzflm', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-9gk8jq9c8a', 'CDCREC:2118-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-9mylk1ozmd', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-a15eslmrz3', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-e1qowyg6qe', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-f39hc6n8dq', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-fhfb8mfhx3', 'CDCREC:2118-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-g7k8bawahu', 'CDCREC:2118-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-hmejx0uz9s', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-j86rjc1yiy', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-j86rjc1yiy', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-ju11ude3rq', 'CDCREC:2118-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-l98koluj11', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-ljkuzx3y8h', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-ljv5blx4vb', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-lo3ubn20z3', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-m9q9s4y6en', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-oic36wj8i0', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-onkaogf9n1', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-p8lz6kia0j', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-p9wydbuq5q', 'CDCREC:2118-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-pkqb7v1zxd', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-q5abjhzige', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-r22hejnzwv', 'CDCREC:2118-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-r8x9pj0tys', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-rxqwqab2pf', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-rxqwqab2pf', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-sdhpmoh9yq', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-sv38knyk22', 'CDCREC:2118-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-t3ll8jhskm', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-ti0pzgxycp', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-tyk26seuny', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-tyk26seuny', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-undm70vrd3', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-vvn9rj70ad', 'CDCREC:2028-9');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-wjcidufzz8', 'CDCREC:2106-3');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-x2oc43ni3s', 'CDCREC:1002-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-xoyf6cflcc', 'CDCREC:2054-5');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-yuolgzovn5', 'CDCREC:2076-8');
INSERT INTO cam.demographics_race (demographics_subject_id, race_concept_curie) VALUES ('pt-z07ixekmp1', 'CDCREC:2054-5');


--
-- Data for Name: deprecatedconcept; Type: TABLE DATA; Schema: cam; Owner: -
--



--
-- Data for Name: doi; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.doi (do_id, bibliographic_reference, access_policy_id, study_id) VALUES ('https://doi.org/10.5072/cam-testdata.grdggrel', 'Baa R, Oink W. Litter size in ducks differs between farms. Ann Hayloft Genet. 2017;20(12):189-195.', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.doi (do_id, bibliographic_reference, access_policy_id, study_id) VALUES ('https://doi.org/10.5072/cam-testdata.jiktz896', 'Hum T, Meow T, Cluck K. Coat color in ducks changes with age. J Barnyard Sci. 2019;23(8):97-107.', 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: doi_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.doi_external_id (doi_do_id, external_id) VALUES ('https://doi.org/10.5072/cam-testdata.grdggrel', 'https://example.org/cam-testdata/small/DOI/s02');
INSERT INTO cam.doi_external_id (doi_do_id, external_id) VALUES ('https://doi.org/10.5072/cam-testdata.jiktz896', 'https://example.org/cam-testdata/small/DOI/s01');


--
-- Data for Name: encounter; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-0ajbzdihrl', 'pt-r8x9pj0tys', 'pd-1nasrhdjhv', 13312, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-0xoqinc7fd', 'pt-rxqwqab2pf', 'pd-58ok1sysct', 16527, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-0yzxa17due', 'pt-0y0gjl36rz', 'pd-v5mqi1nr9t', 13960, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-19faoum56l', 'pt-9mylk1ozmd', 'pd-1nasrhdjhv', 1556, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-1oou4fyukz', 'pt-l98koluj11', 'pd-1nasrhdjhv', 2580, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-2dhre19xtm', 'pt-455yp3stzr', 'pd-58ok1sysct', 8819, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-2e0c9af4hv', 'pt-pkqb7v1zxd', 'pd-v5mqi1nr9t', 5931, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-33pjcj2zyr', 'pt-tyk26seuny', 'pd-v5mqi1nr9t', 4886, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-37g7oszxev', 'pt-a15eslmrz3', 'pd-58ok1sysct', 12656, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-3gzh6x06zc', 'pt-1ohce2h4jo', 'pd-1nasrhdjhv', 18135, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-3oxofw2ph8', 'pt-undm70vrd3', 'pd-1nasrhdjhv', 12239, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-3r27knw98z', 'pt-p9wydbuq5q', 'pd-1xae2rmewt', 12492, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-3w3yqj345a', 'pt-89rj8wzflm', 'pd-1xae2rmewt', 4737, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-43d39bonyc', 'pt-j86rjc1yiy', 'pd-v5mqi1nr9t', 11671, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-462rqvpjnl', 'pt-yuolgzovn5', 'pd-v5mqi1nr9t', 12183, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-4ftj1wn9eu', 'pt-sdhpmoh9yq', 'pd-1xae2rmewt', 12396, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-4j90dvrcms', 'pt-yuolgzovn5', 'pd-1nasrhdjhv', 12718, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-54kdwrummy', 'pt-undm70vrd3', 'pd-1nasrhdjhv', 11171, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-5f1hpseun4', 'pt-ju11ude3rq', 'pd-58ok1sysct', 2645, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-5rb4xuwxbw', 'pt-rxqwqab2pf', 'pd-1xae2rmewt', 16073, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-7099746o3f', 'pt-2px245swmn', 'pd-1nasrhdjhv', 13074, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-70d572s02w', 'pt-oic36wj8i0', 'pd-1xae2rmewt', 5641, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-71pdhbpci8', 'pt-sv38knyk22', 'pd-58ok1sysct', 2314, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-7a001sfm8n', 'pt-z07ixekmp1', 'pd-58ok1sysct', 6455, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-7b47r8p2wu', 'pt-r8x9pj0tys', 'pd-1nasrhdjhv', 12183, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-7fmm7lgyl3', 'pt-g7k8bawahu', 'pd-v5mqi1nr9t', 3247, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-7u8yj7j9a2', 'pt-pkqb7v1zxd', 'pd-1nasrhdjhv', 6815, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-8ex1k0x1j9', 'pt-vvn9rj70ad', 'pd-1nasrhdjhv', 5212, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-8hv34ena0p', 'pt-8737trkhec', 'pd-1nasrhdjhv', 10337, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-8jhpgyo16d', 'pt-1ohce2h4jo', 'pd-v5mqi1nr9t', 17830, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-8k56b91q99', 'pt-2qhnztec9g', 'pd-v5mqi1nr9t', 4395, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-8yqbmoe8nl', 'pt-ljv5blx4vb', 'pd-v5mqi1nr9t', 16546, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-8z9uz60f52', 'pt-t3ll8jhskm', 'pd-v5mqi1nr9t', 11327, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-9126cqyvgh', 'pt-oic36wj8i0', 'pd-58ok1sysct', 6025, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-91kvzh5d63', 'pt-8737trkhec', 'pd-v5mqi1nr9t', 9599, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-93e6hmrh4c', 'pt-onkaogf9n1', 'pd-58ok1sysct', 4984, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-99pgn5kovj', 'pt-undm70vrd3', 'pd-1nasrhdjhv', 11868, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-9anqudvpb6', 'pt-r8x9pj0tys', 'pd-v5mqi1nr9t', 11740, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-9fepya0v24', 'pt-p8lz6kia0j', 'pd-58ok1sysct', 1288, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-ac3zkhkoea', 'pt-m9q9s4y6en', 'pd-1xae2rmewt', 7862, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-aghkbl3d6d', 'pt-9gk8jq9c8a', 'pd-58ok1sysct', 8882, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-aguhbqalry', 'pt-onkaogf9n1', 'pd-58ok1sysct', 4694, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-apthh6nh01', 'pt-wjcidufzz8', 'pd-1nasrhdjhv', 11937, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-b1sc01ejvc', 'pt-72iwinqiw2', 'pd-58ok1sysct', 10252, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-b8e014pn1b', 'pt-oic36wj8i0', 'pd-58ok1sysct', 7470, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-b9c8kpg1fv', 'pt-2px245swmn', 'pd-v5mqi1nr9t', 12448, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-bnamypeobm', 'pt-r22hejnzwv', 'pd-v5mqi1nr9t', 1450, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-bpadpmgmn4', 'pt-89rj8wzflm', 'pd-58ok1sysct', 4946, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-cmnfpzmxej', 'pt-g7k8bawahu', 'pd-1nasrhdjhv', 3779, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-cpskfds6y0', 'pt-0mz8ptoiqy', 'pd-v5mqi1nr9t', 17252, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-d324se3bz1', 'pt-oic36wj8i0', 'pd-58ok1sysct', 6948, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-dnj7mbpxwy', 'pt-223dzfx7g4', 'pd-1xae2rmewt', 17634, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-du9cflvbxm', 'pt-9gk8jq9c8a', 'pd-58ok1sysct', 8452, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-ectdqj2grd', 'pt-z07ixekmp1', 'pd-1xae2rmewt', 6181, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-eeg8biszms', 'pt-l98koluj11', 'pd-1nasrhdjhv', 2706, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-evajlznqjs', 'pt-ljkuzx3y8h', 'pd-v5mqi1nr9t', 6546, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-eyo6kevwnt', 'pt-m9q9s4y6en', 'pd-58ok1sysct', 8081, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-fbi141a90w', 'pt-ju11ude3rq', 'pd-58ok1sysct', 2065, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-fffupimvbd', 'pt-3heturwy6c', 'pd-v5mqi1nr9t', 16242, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-fh7yztzqz3', 'pt-onkaogf9n1', 'pd-1xae2rmewt', 4424, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-fhc4rsoon8', 'pt-fhfb8mfhx3', 'pd-v5mqi1nr9t', 960, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-fllm9cpfrm', 'pt-q5abjhzige', 'pd-v5mqi1nr9t', 17160, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-fxlvq5v9oq', 'pt-t3ll8jhskm', 'pd-1nasrhdjhv', 11566, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-fzvv6gtysy', 'pt-x2oc43ni3s', 'pd-1xae2rmewt', 3282, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-h0f37za8k9', 'pt-l98koluj11', 'pd-v5mqi1nr9t', 2017, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-h1gi961wve', 'pt-ljkuzx3y8h', 'pd-1nasrhdjhv', 7185, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-hgpl44qs2r', 'pt-g7k8bawahu', 'pd-1nasrhdjhv', 3374, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-hty32ttirv', 'pt-xoyf6cflcc', 'pd-1xae2rmewt', 5145, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-ianln70jil', 'pt-f39hc6n8dq', 'pd-v5mqi1nr9t', 509, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-iuq1y5pok6', 'pt-vvn9rj70ad', 'pd-v5mqi1nr9t', 4567, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-j4tyrlcsdx', 'pt-2tcvf9d0mr', 'pd-1nasrhdjhv', 18205, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-jeiqsk3o75', 'pt-tyk26seuny', 'pd-1nasrhdjhv', 6009, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-jhi9nl200b', 'pt-oic36wj8i0', 'pd-58ok1sysct', 7254, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-k1vlefv7sl', 'pt-oic36wj8i0', 'pd-58ok1sysct', 6642, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-knrjk0a1gp', 'pt-ljkuzx3y8h', 'pd-1nasrhdjhv', 7007, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-l299mdx29i', 'pt-ljv5blx4vb', 'pd-1nasrhdjhv', 17654, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-m7srkh9qay', 'pt-r22hejnzwv', 'pd-1nasrhdjhv', 2078, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-m8g4iq6aze', 'pt-tyk26seuny', 'pd-1nasrhdjhv', 5509, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-m9b9fyjc49', 'pt-2tcvf9d0mr', 'pd-v5mqi1nr9t', 17957, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-n43dh26vft', 'pt-hmejx0uz9s', 'pd-1nasrhdjhv', 2113, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-n6qtvc8xne', 'pt-wjcidufzz8', 'pd-1nasrhdjhv', 12371, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-nv2jnkrhov', 'pt-wjcidufzz8', 'pd-v5mqi1nr9t', 11482, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-o3tc9y3r1e', 'pt-2px245swmn', 'pd-1nasrhdjhv', 13303, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-p09jfo6uyf', 'pt-hmejx0uz9s', 'pd-v5mqi1nr9t', 1690, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-p7bwjxjr89', 'pt-ti0pzgxycp', 'pd-1xae2rmewt', 5732, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-piitsol95e', 'pt-undm70vrd3', 'pd-1nasrhdjhv', 10869, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-psdcahprqw', 'pt-undm70vrd3', 'pd-v5mqi1nr9t', 10665, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-q129c96jwm', 'pt-72iwinqiw2', 'pd-58ok1sysct', 11013, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-q1egnr34ll', 'pt-pkqb7v1zxd', 'pd-1nasrhdjhv', 7106, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-qartmoyz85', 'pt-54i7xpb3so', 'pd-1nasrhdjhv', 4715, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-qaspjjc6xk', 'pt-3746e85sta', 'pd-1xae2rmewt', 9809, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-r7bzto7yv0', 'pt-3heturwy6c', 'pd-1nasrhdjhv', 16383, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-r9jmff4gz5', 'pt-ljkuzx3y8h', 'pd-1nasrhdjhv', 7872, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-re5c9kzl4g', 'pt-54i7xpb3so', 'pd-v5mqi1nr9t', 3847, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-sihh36j4bo', 'pt-r8x9pj0tys', 'pd-1nasrhdjhv', 12364, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-snfsdthc3l', 'pt-p8lz6kia0j', 'pd-1xae2rmewt', 782, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-spobtehzht', 'pt-0mz8ptoiqy', 'pd-1nasrhdjhv', 17617, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-t16w8ysicm', 'pt-ju11ude3rq', 'pd-58ok1sysct', 2960, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-t9bwyprx5q', 'pt-9mylk1ozmd', 'pd-v5mqi1nr9t', 1082, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-tefw9pzcqd', 'pt-ju11ude3rq', 'pd-1xae2rmewt', 1914, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-u7v47av9ah', 'pt-455yp3stzr', 'pd-58ok1sysct', 9069, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-u91g5noeql', 'pt-9gk8jq9c8a', 'pd-1xae2rmewt', 7774, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-u93vrde8oe', 'pt-0yxamgf21w', 'pd-v5mqi1nr9t', 6212, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-ulcinr5rwe', 'pt-72iwinqiw2', 'pd-58ok1sysct', 10382, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-uoiadmev43', 'pt-hmejx0uz9s', 'pd-1nasrhdjhv', 2504, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-utdf30g4sz', 'pt-ju11ude3rq', 'pd-58ok1sysct', 3284, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-uxkwnqdefb', 'pt-8737trkhec', 'pd-1nasrhdjhv', 9871, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-uy3d597ur6', 'pt-e1qowyg6qe', 'pd-1xae2rmewt', 4950, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-vf2xqp0cgw', 'pt-72iwinqiw2', 'pd-58ok1sysct', 10776, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-vj5z3vr1jp', 'pt-r8x9pj0tys', 'pd-1nasrhdjhv', 12744, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-vm322d7vf8', 'pt-0y0gjl36rz', 'pd-1nasrhdjhv', 14106, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-vnqmkjs6yh', 'pt-a15eslmrz3', 'pd-1xae2rmewt', 11982, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-vw8088hbev', 'pt-f39hc6n8dq', 'pd-1nasrhdjhv', 620, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-vwr8pv583f', 'pt-72iwinqiw2', 'pd-1xae2rmewt', 9857, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-wk37ruji9h', 'pt-6vj8yjqt9f', 'pd-v5mqi1nr9t', 10108, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-wmnvmcugkg', 'pt-sv38knyk22', 'pd-1xae2rmewt', 1657, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-ww2ja9pj9i', 'pt-oic36wj8i0', 'pd-58ok1sysct', 7577, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-x0thwtgjf6', 'pt-54i7xpb3so', 'pd-1nasrhdjhv', 4144, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-x285qbotal', 'pt-ljv5blx4vb', 'pd-1nasrhdjhv', 18232, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-xjnxwoy1n5', 'pt-455yp3stzr', 'pd-1xae2rmewt', 8651, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-xz2hbgwzn6', 'pt-9gk8jq9c8a', 'pd-58ok1sysct', 8612, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-xzzexxf6sl', 'pt-l98koluj11', 'pd-1nasrhdjhv', 2331, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-yy5va4j9ek', 'pt-lo3ubn20z3', 'pd-58ok1sysct', 4164, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-z37eh1zbah', 'pt-2tcvf9d0mr', 'pd-1nasrhdjhv', 18708, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-zm09xauzpg', 'pt-lo3ubn20z3', 'pd-1xae2rmewt', 3575, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-zpk2a5e9x0', 'pt-pkqb7v1zxd', 'pd-1nasrhdjhv', 6618, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-zso7zafqqb', 'pt-undm70vrd3', 'pd-1nasrhdjhv', 12491, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounter (encounter_id, subject_id, encounter_definition_id, age_at_event, access_policy_id, study_id) VALUES ('en-zuhsbjz5wa', 'pt-ljv5blx4vb', 'pd-1nasrhdjhv', 17035, 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: encounter_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-0ajbzdihrl', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e5');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-0xoqinc7fd', 'https://example.org/cam-testdata/small/Encounter/s01-f0002-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-0yzxa17due', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-19faoum56l', 'https://example.org/cam-testdata/small/Encounter/s02-f0003-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-1oou4fyukz', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-2dhre19xtm', 'https://example.org/cam-testdata/small/Encounter/s01-f0011-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-2e0c9af4hv', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-33pjcj2zyr', 'https://example.org/cam-testdata/small/Encounter/s02-f0004-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-37g7oszxev', 'https://example.org/cam-testdata/small/Encounter/s01-f0004-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-3gzh6x06zc', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-3oxofw2ph8', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e5');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-3r27knw98z', 'https://example.org/cam-testdata/small/Encounter/s01-f0011-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-3w3yqj345a', 'https://example.org/cam-testdata/small/Encounter/s01-f0008-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-43d39bonyc', 'https://example.org/cam-testdata/small/Encounter/s02-f0012-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-462rqvpjnl', 'https://example.org/cam-testdata/small/Encounter/s02-f0004-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-4ftj1wn9eu', 'https://example.org/cam-testdata/small/Encounter/s01-f0004-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-4j90dvrcms', 'https://example.org/cam-testdata/small/Encounter/s02-f0004-father-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-54kdwrummy', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-5f1hpseun4', 'https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-5rb4xuwxbw', 'https://example.org/cam-testdata/small/Encounter/s01-f0002-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-7099746o3f', 'https://example.org/cam-testdata/small/Encounter/s02-f0010-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-70d572s02w', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-71pdhbpci8', 'https://example.org/cam-testdata/small/Encounter/s01-f0007-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-7a001sfm8n', 'https://example.org/cam-testdata/small/Encounter/s01-f0012-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-7b47r8p2wu', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-7fmm7lgyl3', 'https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0005-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-7u8yj7j9a2', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-8ex1k0x1j9', 'https://example.org/cam-testdata/small/Encounter/s02-f0005-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-8hv34ena0p', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-mother-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-8jhpgyo16d', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-8k56b91q99', 'https://example.org/cam-testdata/small/Encounter/s02-f0010-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-8yqbmoe8nl', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-8z9uz60f52', 'https://example.org/cam-testdata/small/Encounter/s02-f0001-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-9126cqyvgh', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-91kvzh5d63', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-93e6hmrh4c', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-99pgn5kovj', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-9anqudvpb6', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-9fepya0v24', 'https://example.org/cam-testdata/small/Encounter/s01-f0002-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-ac3zkhkoea', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-aghkbl3d6d', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-aguhbqalry', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-apthh6nh01', 'https://example.org/cam-testdata/small/Encounter/s02-f0012-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-b1sc01ejvc', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-b8e014pn1b', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e6');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-b9c8kpg1fv', 'https://example.org/cam-testdata/small/Encounter/s02-f0010-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-bnamypeobm', 'https://example.org/cam-testdata/small/Encounter/s02-f0001-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-bpadpmgmn4', 'https://example.org/cam-testdata/small/Encounter/s01-f0008-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-cmnfpzmxej', 'https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0005-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-cpskfds6y0', 'https://example.org/cam-testdata/small/Encounter/s02-f0004-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-d324se3bz1', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-dnj7mbpxwy', 'https://example.org/cam-testdata/small/Encounter/s01-f0002-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-du9cflvbxm', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-ectdqj2grd', 'https://example.org/cam-testdata/small/Encounter/s01-f0012-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-eeg8biszms', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-evajlznqjs', 'https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-eyo6kevwnt', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-fbi141a90w', 'https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-fffupimvbd', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-fh7yztzqz3', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-fhc4rsoon8', 'https://example.org/cam-testdata/small/Encounter/s02-f0008-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-fllm9cpfrm', 'https://example.org/cam-testdata/small/Encounter/s02-f0001-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-fxlvq5v9oq', 'https://example.org/cam-testdata/small/Encounter/s02-f0001-father-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-fzvv6gtysy', 'https://example.org/cam-testdata/small/Encounter/s01-f0004-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-h0f37za8k9', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-h1gi961wve', 'https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-hgpl44qs2r', 'https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0005-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-hty32ttirv', 'https://example.org/cam-testdata/small/Encounter/s01-f0003-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-ianln70jil', 'https://example.org/cam-testdata/small/Encounter/s02-f0012-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-iuq1y5pok6', 'https://example.org/cam-testdata/small/Encounter/s02-f0005-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-j4tyrlcsdx', 'https://example.org/cam-testdata/small/Encounter/s02-f0003-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-jeiqsk3o75', 'https://example.org/cam-testdata/small/Encounter/s02-f0004-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-jhi9nl200b', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e5');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-k1vlefv7sl', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-knrjk0a1gp', 'https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-l299mdx29i', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-m7srkh9qay', 'https://example.org/cam-testdata/small/Encounter/s02-f0001-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-m8g4iq6aze', 'https://example.org/cam-testdata/small/Encounter/s02-f0004-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-m9b9fyjc49', 'https://example.org/cam-testdata/small/Encounter/s02-f0003-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-n43dh26vft', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-n6qtvc8xne', 'https://example.org/cam-testdata/small/Encounter/s02-f0012-mother-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-nv2jnkrhov', 'https://example.org/cam-testdata/small/Encounter/s02-f0012-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-o3tc9y3r1e', 'https://example.org/cam-testdata/small/Encounter/s02-f0010-mother-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-p09jfo6uyf', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-p7bwjxjr89', 'https://example.org/cam-testdata/small/Encounter/s01-f0009-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-piitsol95e', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-psdcahprqw', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-q129c96jwm', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e5');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-q1egnr34ll', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-qartmoyz85', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-qaspjjc6xk', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-r7bzto7yv0', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-father-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-r9jmff4gz5', 'https://example.org/cam-testdata/small/Encounter/s02-returning-s01-f0011-proband-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-re5c9kzl4g', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-sihh36j4bo', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-snfsdthc3l', 'https://example.org/cam-testdata/small/Encounter/s01-f0002-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-spobtehzht', 'https://example.org/cam-testdata/small/Encounter/s02-f0004-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-t16w8ysicm', 'https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-t9bwyprx5q', 'https://example.org/cam-testdata/small/Encounter/s02-f0003-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-tefw9pzcqd', 'https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-u7v47av9ah', 'https://example.org/cam-testdata/small/Encounter/s01-f0011-mother-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-u91g5noeql', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-u93vrde8oe', 'https://example.org/cam-testdata/small/Encounter/s02-f0007-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-ulcinr5rwe', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-uoiadmev43', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-proband-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-utdf30g4sz', 'https://example.org/cam-testdata/small/Encounter/s01-f0005-proband-e5');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-uxkwnqdefb', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-uy3d597ur6', 'https://example.org/cam-testdata/small/Encounter/s01-f0011-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-vf2xqp0cgw', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-vj5z3vr1jp', 'https://example.org/cam-testdata/small/Encounter/s02-f0009-father-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-vm322d7vf8', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-mother-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-vnqmkjs6yh', 'https://example.org/cam-testdata/small/Encounter/s01-f0004-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-vw8088hbev', 'https://example.org/cam-testdata/small/Encounter/s02-f0012-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-vwr8pv583f', 'https://example.org/cam-testdata/small/Encounter/s01-f0010-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-wk37ruji9h', 'https://example.org/cam-testdata/small/Encounter/s02-f0003-father-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-wmnvmcugkg', 'https://example.org/cam-testdata/small/Encounter/s01-f0007-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-ww2ja9pj9i', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-proband-e7');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-x0thwtgjf6', 'https://example.org/cam-testdata/small/Encounter/s02-f0011-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-x285qbotal', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e4');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-xjnxwoy1n5', 'https://example.org/cam-testdata/small/Encounter/s01-f0011-mother-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-xz2hbgwzn6', 'https://example.org/cam-testdata/small/Encounter/s01-f0006-father-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-xzzexxf6sl', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-yy5va4j9ek', 'https://example.org/cam-testdata/small/Encounter/s01-f0001-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-z37eh1zbah', 'https://example.org/cam-testdata/small/Encounter/s02-f0003-mother-e3');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-zm09xauzpg', 'https://example.org/cam-testdata/small/Encounter/s01-f0001-proband-e1');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-zpk2a5e9x0', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-proband-e2');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-zso7zafqqb', 'https://example.org/cam-testdata/small/Encounter/s02-f0002-father-e6');
INSERT INTO cam.encounter_external_id (encounter_encounter_id, external_id) VALUES ('en-zuhsbjz5wa', 'https://example.org/cam-testdata/small/Encounter/s02-f0006-mother-e2');


--
-- Data for Name: encounterdefinition; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.encounterdefinition (encounter_definition_id, name, description, access_policy_id, study_id) VALUES ('pd-1nasrhdjhv', 'Follow-up visit', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.encounterdefinition (encounter_definition_id, name, description, access_policy_id, study_id) VALUES ('pd-1xae2rmewt', 'Baseline visit', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounterdefinition (encounter_definition_id, name, description, access_policy_id, study_id) VALUES ('pd-58ok1sysct', 'Follow-up visit', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.encounterdefinition (encounter_definition_id, name, description, access_policy_id, study_id) VALUES ('pd-v5mqi1nr9t', 'Baseline visit', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: encounterdefinition_activity_definition_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) VALUES ('pd-1nasrhdjhv', 'ad-it89pg9x4j');
INSERT INTO cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) VALUES ('pd-1xae2rmewt', 'ad-rnprvso173');
INSERT INTO cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) VALUES ('pd-1xae2rmewt', 'ad-scd0u18qye');
INSERT INTO cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) VALUES ('pd-58ok1sysct', 'ad-rnprvso173');
INSERT INTO cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) VALUES ('pd-v5mqi1nr9t', 'ad-azluglneak');
INSERT INTO cam.encounterdefinition_activity_definition_id (encounterdefinition_encounter_definition_id, activity_definition_id_activity_definition_id) VALUES ('pd-v5mqi1nr9t', 'ad-it89pg9x4j');


--
-- Data for Name: encounterdefinition_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.encounterdefinition_external_id (encounterdefinition_encounter_definition_id, external_id) VALUES ('pd-1nasrhdjhv', 'https://example.org/cam-testdata/small/EncounterDefinition/s02-follow-up');
INSERT INTO cam.encounterdefinition_external_id (encounterdefinition_encounter_definition_id, external_id) VALUES ('pd-1xae2rmewt', 'https://example.org/cam-testdata/small/EncounterDefinition/s01-baseline');
INSERT INTO cam.encounterdefinition_external_id (encounterdefinition_encounter_definition_id, external_id) VALUES ('pd-58ok1sysct', 'https://example.org/cam-testdata/small/EncounterDefinition/s01-follow-up');
INSERT INTO cam.encounterdefinition_external_id (encounterdefinition_encounter_definition_id, external_id) VALUES ('pd-v5mqi1nr9t', 'https://example.org/cam-testdata/small/EncounterDefinition/s02-baseline');


--
-- Data for Name: family; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-16iokvr3dp', 'CAMO:0000007', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-712cogepvh', 'CAMO:0000007', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-7xapo2miv7', 'CAMO:0000003', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-87lzvahybi', 'CAMO:0000004', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-88gvp0xb9m', 'CAMO:0000004', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-8rtgm53791', 'CAMO:0000004', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-9dlpx8yoya', 'CAMO:0000007', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-a4jmkf3hmb', 'CAMO:0000007', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-ak7iyas6ix', 'CAMO:0000004', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-b4m81p6827', 'CAMO:0000007', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-be10ri4wkd', 'CAMO:0000007', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-dw1i7se19t', 'CAMO:0000003', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-fcybny88t1', 'CAMO:0000007', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-g3m1f955mo', 'CAMO:0000004', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-i1ue0qin9w', 'CAMO:0000004', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-lysgrb1kny', 'CAMO:0000004', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-pjg6syepak', 'CAMO:0000004', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-r88okq37o0', 'CAMO:0000007', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-v5ied6g1qi', 'CAMO:0000007', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-x8t1druio3', 'CAMO:0000007', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-xogbo0i77i', 'CAMO:0000004', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-y2o3d7nwvm', 'CAMO:0000004', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-zf9y99gaje', 'CAMO:0000004', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.family (family_id, family_type, family_description, consanguinity, family_study_focus, access_policy_id, study_id) VALUES ('gr-znyuulhgxc', 'CAMO:0000004', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: family_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-16iokvr3dp', 'https://example.org/cam-testdata/small/Family/s02-f0005');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-712cogepvh', 'https://example.org/cam-testdata/small/Family/s01-f0009');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-7xapo2miv7', 'https://example.org/cam-testdata/small/Family/s02-f0010');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-87lzvahybi', 'https://example.org/cam-testdata/small/Family/s02-f0011');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-88gvp0xb9m', 'https://example.org/cam-testdata/small/Family/s02-f0003');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-8rtgm53791', 'https://example.org/cam-testdata/small/Family/s01-f0004');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-9dlpx8yoya', 'https://example.org/cam-testdata/small/Family/s01-f0005');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-a4jmkf3hmb', 'https://example.org/cam-testdata/small/Family/s01-f0001');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-ak7iyas6ix', 'https://example.org/cam-testdata/small/Family/s01-f0006');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-b4m81p6827', 'https://example.org/cam-testdata/small/Family/s02-f0007');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-be10ri4wkd', 'https://example.org/cam-testdata/small/Family/s02-f0008');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-dw1i7se19t', 'https://example.org/cam-testdata/small/Family/s02-f0006');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-fcybny88t1', 'https://example.org/cam-testdata/small/Family/s01-f0007');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-g3m1f955mo', 'https://example.org/cam-testdata/small/Family/s02-f0009');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-i1ue0qin9w', 'https://example.org/cam-testdata/small/Family/s02-f0002');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-lysgrb1kny', 'https://example.org/cam-testdata/small/Family/s02-f0001');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-pjg6syepak', 'https://example.org/cam-testdata/small/Family/s01-f0002');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-r88okq37o0', 'https://example.org/cam-testdata/small/Family/s01-f0012');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-v5ied6g1qi', 'https://example.org/cam-testdata/small/Family/s01-f0008');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-x8t1druio3', 'https://example.org/cam-testdata/small/Family/s01-f0003');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-xogbo0i77i', 'https://example.org/cam-testdata/small/Family/s02-f0012');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-y2o3d7nwvm', 'https://example.org/cam-testdata/small/Family/s02-f0004');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-zf9y99gaje', 'https://example.org/cam-testdata/small/Family/s01-f0010');
INSERT INTO cam.family_external_id (family_family_id, external_id) VALUES ('gr-znyuulhgxc', 'https://example.org/cam-testdata/small/Family/s01-f0011');


--
-- Data for Name: familymembership; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-0h1ud9othq', 'gr-87lzvahybi', 'pt-3heturwy6c', 'KIN:028', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-19jm0txal2', 'gr-i1ue0qin9w', 'pt-l98koluj11', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-19l0b69lwo', 'gr-zf9y99gaje', 'pt-onkaogf9n1', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-1e9c816j69', 'gr-x8t1druio3', 'pt-xoyf6cflcc', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-1gmoslzj31', 'gr-y2o3d7nwvm', 'pt-0mz8ptoiqy', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-1z1n9lvgfn', 'gr-xogbo0i77i', 'pt-wjcidufzz8', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-2a1h6r8s4t', 'gr-a4jmkf3hmb', 'pt-lo3ubn20z3', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-2v8tc3c742', 'gr-g3m1f955mo', 'pt-hmejx0uz9s', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-47rr1dxfv8', 'gr-xogbo0i77i', 'pt-j86rjc1yiy', 'KIN:028', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-4s8zym21x2', 'gr-pjg6syepak', 'pt-p8lz6kia0j', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-645ct2lh52', 'gr-dw1i7se19t', 'pt-ljv5blx4vb', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-7395siu2sf', 'gr-7xapo2miv7', 'pt-2qhnztec9g', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-7tj5sgx0cl', 'gr-88gvp0xb9m', 'pt-2tcvf9d0mr', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-8k6aved2al', 'gr-ak7iyas6ix', 'pt-oic36wj8i0', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-a551f1uznd', 'gr-be10ri4wkd', 'pt-fhfb8mfhx3', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-acucu0mlr7', 'gr-lysgrb1kny', 'pt-t3ll8jhskm', 'KIN:028', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-aq0s0409iw', 'gr-9dlpx8yoya', 'pt-ju11ude3rq', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-aqdnt9s7di', 'gr-y2o3d7nwvm', 'pt-tyk26seuny', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-bac97kgvz1', 'gr-zf9y99gaje', 'pt-m9q9s4y6en', 'KIN:027', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-f0cf4pkxo1', 'gr-pjg6syepak', 'pt-223dzfx7g4', 'KIN:028', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-fb8sx5xp2w', 'gr-88gvp0xb9m', 'pt-9mylk1ozmd', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-fbh2x0owpl', 'gr-znyuulhgxc', 'pt-p9wydbuq5q', 'KIN:028', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-foj6iwy31e', 'gr-r88okq37o0', 'pt-z07ixekmp1', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-gcu2axsyml', 'gr-pjg6syepak', 'pt-rxqwqab2pf', 'KIN:027', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-htnpraruzm', 'gr-xogbo0i77i', 'pt-f39hc6n8dq', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-i9yc7m81k3', 'gr-zf9y99gaje', 'pt-72iwinqiw2', 'KIN:028', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-j1twk9vh6h', 'gr-znyuulhgxc', 'pt-455yp3stzr', 'KIN:027', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-kealn3jji7', 'gr-fcybny88t1', 'pt-sv38knyk22', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-kearvsvcnf', 'gr-16iokvr3dp', 'pt-op1524v7uh', 'KIN:007', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-ll1j1r93cj', 'gr-b4m81p6827', 'pt-0yxamgf21w', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-mqah4kmkj2', 'gr-ak7iyas6ix', 'pt-3746e85sta', 'KIN:027', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-od9ird4f2r', 'gr-7xapo2miv7', 'pt-2px245swmn', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-oiw1tlq9t8', 'gr-8rtgm53791', 'pt-a15eslmrz3', 'KIN:027', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-p2oduyc6co', 'gr-8rtgm53791', 'pt-sdhpmoh9yq', 'KIN:028', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-pmm608r1qk', 'gr-g3m1f955mo', 'pt-1ohce2h4jo', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-r8dcwt8uq3', 'gr-16iokvr3dp', 'pt-vvn9rj70ad', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-rcaf1er3qt', 'gr-g3m1f955mo', 'pt-r8x9pj0tys', 'KIN:028', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-ri7o0yhrna', 'gr-88gvp0xb9m', 'pt-6vj8yjqt9f', 'KIN:028', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-rwztb9hd6t', 'gr-lysgrb1kny', 'pt-r22hejnzwv', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-s4c5jr384t', 'gr-87lzvahybi', 'pt-8737trkhec', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-s5dp11hqt1', 'gr-87lzvahybi', 'pt-54i7xpb3so', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-seihbb64hr', 'gr-lysgrb1kny', 'pt-q5abjhzige', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-sn9kplil0u', 'gr-v5ied6g1qi', 'pt-89rj8wzflm', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-udehbn9w0t', 'gr-r88okq37o0', 'pt-k6m1krw8rg', 'KIN:007', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-ufdhq7ld00', 'gr-712cogepvh', 'pt-ti0pzgxycp', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-v0cs6po8jz', 'gr-8rtgm53791', 'pt-x2oc43ni3s', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-v56izvo9dp', 'gr-y2o3d7nwvm', 'pt-yuolgzovn5', 'KIN:028', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-v9i2oxdzkh', 'gr-i1ue0qin9w', 'pt-0y0gjl36rz', 'KIN:027', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-w200msfqv5', 'gr-ak7iyas6ix', 'pt-9gk8jq9c8a', 'KIN:028', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-w9lqdxodc0', 'gr-dw1i7se19t', 'pt-pkqb7v1zxd', 'snomedct:85900004', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-wgqxxr1vwy', 'gr-i1ue0qin9w', 'pt-undm70vrd3', 'KIN:028', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familymembership (family_membership_id, family_id, subject_id, family_role, access_policy_id, study_id) VALUES ('fmb-z9wn0q5fyb', 'gr-znyuulhgxc', 'pt-e1qowyg6qe', 'snomedct:85900004', 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: familymembership_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-0h1ud9othq', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0011-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-19jm0txal2', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0002-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-19l0b69lwo', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0010-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-1e9c816j69', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0003-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-1gmoslzj31', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0004-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-1z1n9lvgfn', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0012-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-2a1h6r8s4t', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0001-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-2v8tc3c742', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0009-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-47rr1dxfv8', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0012-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-4s8zym21x2', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0002-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-645ct2lh52', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0006-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-7395siu2sf', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0010-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-7tj5sgx0cl', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0003-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-8k6aved2al', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0006-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-a551f1uznd', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0008-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-acucu0mlr7', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0001-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-aq0s0409iw', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0005-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-aqdnt9s7di', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0004-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-bac97kgvz1', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0010-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-f0cf4pkxo1', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0002-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-fb8sx5xp2w', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0003-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-fbh2x0owpl', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0011-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-foj6iwy31e', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0012-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-gcu2axsyml', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0002-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-htnpraruzm', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0012-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-i9yc7m81k3', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0010-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-j1twk9vh6h', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0011-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-kealn3jji7', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0007-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-kearvsvcnf', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0005-sibling');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-ll1j1r93cj', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0007-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-mqah4kmkj2', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0006-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-od9ird4f2r', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0010-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-oiw1tlq9t8', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0004-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-p2oduyc6co', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0004-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-pmm608r1qk', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0009-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-r8dcwt8uq3', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0005-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-rcaf1er3qt', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0009-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-ri7o0yhrna', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0003-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-rwztb9hd6t', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0001-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-s4c5jr384t', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0011-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-s5dp11hqt1', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0011-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-seihbb64hr', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0001-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-sn9kplil0u', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0008-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-udehbn9w0t', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0012-sibling');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-ufdhq7ld00', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0009-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-v0cs6po8jz', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0004-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-v56izvo9dp', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0004-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-v9i2oxdzkh', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0002-mother');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-w200msfqv5', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0006-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-w9lqdxodc0', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0006-proband');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-wgqxxr1vwy', 'https://example.org/cam-testdata/small/FamilyMembership/s02-f0002-father');
INSERT INTO cam.familymembership_external_id (familymembership_family_membership_id, external_id) VALUES ('fmb-z9wn0q5fyb', 'https://example.org/cam-testdata/small/FamilyMembership/s01-f0011-proband');


--
-- Data for Name: familyrelationship; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-1lj60j5ttl', 'pt-q5abjhzige', 'KIN:027', 'pt-r22hejnzwv', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-3901gmhqsd', 'pt-3heturwy6c', 'KIN:028', 'pt-54i7xpb3so', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-4oijefqmp3', 'pt-0mz8ptoiqy', 'KIN:027', 'pt-tyk26seuny', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-7bibs9inmb', 'pt-k6m1krw8rg', 'KIN:007', 'pt-z07ixekmp1', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-8a3mbp8l40', 'pt-72iwinqiw2', 'KIN:028', 'pt-onkaogf9n1', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-9vbnj46o1c', 'pt-455yp3stzr', 'KIN:027', 'pt-e1qowyg6qe', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-aplnnz3kfr', 'pt-3746e85sta', 'KIN:027', 'pt-oic36wj8i0', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-apr0azc6vx', 'pt-a15eslmrz3', 'KIN:027', 'pt-x2oc43ni3s', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-bckizjmffy', 'pt-223dzfx7g4', 'KIN:028', 'pt-p8lz6kia0j', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-btaroulsv9', 'pt-8737trkhec', 'KIN:027', 'pt-54i7xpb3so', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-cpi2c0rx3r', 'pt-2tcvf9d0mr', 'KIN:027', 'pt-9mylk1ozmd', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-dn0zys7hkb', 'pt-9gk8jq9c8a', 'KIN:028', 'pt-oic36wj8i0', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-fbqm5oltat', 'pt-op1524v7uh', 'KIN:007', 'pt-vvn9rj70ad', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-ka758mnupm', 'pt-p9wydbuq5q', 'KIN:028', 'pt-e1qowyg6qe', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-kr1crfqeuw', 'pt-j86rjc1yiy', 'KIN:028', 'pt-f39hc6n8dq', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-lapxao03ag', 'pt-yuolgzovn5', 'KIN:028', 'pt-tyk26seuny', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-m2rnu0b4ir', 'pt-t3ll8jhskm', 'KIN:028', 'pt-r22hejnzwv', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-mly6z9jgej', 'pt-r8x9pj0tys', 'KIN:028', 'pt-hmejx0uz9s', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-ndbzvpv2la', 'pt-ljv5blx4vb', 'KIN:027', 'pt-pkqb7v1zxd', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-r99cdt95tz', 'pt-m9q9s4y6en', 'KIN:027', 'pt-onkaogf9n1', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-ru8zfg6off', 'pt-1ohce2h4jo', 'KIN:027', 'pt-hmejx0uz9s', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-sx5k4wr5vf', 'pt-rxqwqab2pf', 'KIN:027', 'pt-p8lz6kia0j', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-sz5nqpfy67', 'pt-sdhpmoh9yq', 'KIN:028', 'pt-x2oc43ni3s', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-uio40fwh2o', 'pt-undm70vrd3', 'KIN:028', 'pt-l98koluj11', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-uwm6v2w9gs', 'pt-0y0gjl36rz', 'KIN:027', 'pt-l98koluj11', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-wekrzatifn', 'pt-2px245swmn', 'KIN:027', 'pt-2qhnztec9g', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-xveksgydqr', 'pt-6vj8yjqt9f', 'KIN:028', 'pt-9mylk1ozmd', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.familyrelationship (family_relationship_id, family_member_id, relation, subject_id, access_policy_id, study_id) VALUES ('fm-z7ay4qx9oc', 'pt-wjcidufzz8', 'KIN:027', 'pt-f39hc6n8dq', 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: familyrelationship_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-1lj60j5ttl', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0001-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-3901gmhqsd', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0011-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-4oijefqmp3', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0004-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-7bibs9inmb', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0012-sibling-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-8a3mbp8l40', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0010-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-9vbnj46o1c', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0011-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-aplnnz3kfr', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0006-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-apr0azc6vx', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0004-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-bckizjmffy', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0002-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-btaroulsv9', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0011-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-cpi2c0rx3r', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0003-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-dn0zys7hkb', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0006-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-fbqm5oltat', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0005-sibling-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-ka758mnupm', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0011-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-kr1crfqeuw', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0012-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-lapxao03ag', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0004-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-m2rnu0b4ir', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0001-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-mly6z9jgej', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0009-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-ndbzvpv2la', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0006-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-r99cdt95tz', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0010-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-ru8zfg6off', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0009-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-sx5k4wr5vf', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0002-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-sz5nqpfy67', 'https://example.org/cam-testdata/small/FamilyRelationship/s01-f0004-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-uio40fwh2o', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0002-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-uwm6v2w9gs', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0002-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-wekrzatifn', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0010-mother-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-xveksgydqr', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0003-father-of-proband');
INSERT INTO cam.familyrelationship_external_id (familyrelationship_family_relationship_id, external_id) VALUES ('fm-z7ay4qx9oc', 'https://example.org/cam-testdata/small/FamilyRelationship/s02-f0012-mother-of-proband');


--
-- Data for Name: file; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-1edr5zycs7', 'co-yly4xno8c0', 's02-returning-s01-f0005-proband-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 736607084, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-3ay88rjpq7', 'co-tam2ciyi45', 's01-f0002-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 269148449, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-4i1ocaghm9', 'co-tam2ciyi45', 's01-f0002-proband-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 1082029030, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-4x0djz0v9g', 'co-tam2ciyi45', 's01-f0011-mother-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 1832084879, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-57nzhcprk0', 'co-yly4xno8c0', 's02-returning-s01-f0005-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1759646869, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-5u4yj6t1qz', 'co-tam2ciyi45', 's01-f0002-joint-vcf.vcf.gz', '.vcf.gz', 'edam:topic_0199', 'edam:data_3498', 'edam:format_3016', 241393766, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-6rz35r1dcn', 'co-yly4xno8c0', 's02-f0002-father-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 2030818155, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-7cmrrchrb2', 'co-yly4xno8c0', 's02-f0004-father-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1617726871, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-9gn7m31rwj', 'co-yly4xno8c0', 's02-f0002-joint-vcf.vcf.gz', '.vcf.gz', 'edam:topic_0199', 'edam:data_3498', 'edam:format_3016', 3867325, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-a5t68p77a3', 'co-tam2ciyi45', 's01-f0012-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 63999109, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-a646k39w4v', 'co-yly4xno8c0', 's02-f0004-father-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 1394903401, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-am7lr2y8ef', 'co-yly4xno8c0', 's02-f0012-father-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1630338093, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-ay99mw28h9', 'co-tam2ciyi45', 's01-f0003-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 2131530439, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-bwpj4xsv97', 'co-yly4xno8c0', 's02-f0012-father-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 2000687111, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-czqmekc4k9', 'co-yly4xno8c0', 's02-f0003-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1824847113, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-da1l8qnc4u', 'co-yly4xno8c0', 's02-f0001-proband-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 1822986074, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-dv899gzt40', 'co-yly4xno8c0', 's02-f0008-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1818952457, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-fb5r2gqpkq', 'co-yly4xno8c0', 's02-f0003-proband-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 1466986413, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-fdxdtru8l2', 'co-tam2ciyi45', 's01-f0004-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1191594557, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-fpe7cm9118', 'co-tam2ciyi45', 's01-f0002-mother-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 29118500, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-gfqyfal0g4', 'co-yly4xno8c0', 's02-f0001-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1164088167, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-h3cznz0cii', 'co-tam2ciyi45', 's01-f0012-proband-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 1318102054, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-i5ngklk1au', 'co-yly4xno8c0', 's02-f0011-father-hifi-reads.hifi_reads.bam', '.hifi_reads.bam', 'edam:topic_3168', 'edam:data_3494', 'edam:format_2572', 1416525817, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-jttmffjdeu', 'co-yly4xno8c0', 's02-f0011-father-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1973164776, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-ko8n1f4o85', 'co-yly4xno8c0', 's02-f0009-father-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 293628947, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-kxejd1xust', 'co-yly4xno8c0', 's02-f0012-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1149591326, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-l2tutwpe1u', 'co-tam2ciyi45', 's01-f0006-father-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 722882313, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-l4caxcumdx', 'co-yly4xno8c0', 's02-f0002-mother-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1615136916, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-lb7czn3uvn', 'co-yly4xno8c0', 's02-f0003-mother-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 1296731329, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-lfd2ffwz7e', 'co-yly4xno8c0', 's02-f0004-proband-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 2031400197, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-lix3bceyj5', 'co-yly4xno8c0', 's02-clinical.tsv', '.tsv', 'edam:topic_0625', NULL, 'edam:format_3475', 1990331037, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-m3hvhbjfcp', 'co-tam2ciyi45', 's01-f0004-proband-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 615771525, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-mkn4epe5c0', 'co-yly4xno8c0', 's02-f0008-proband-hifi-reads.hifi_reads.bam', '.hifi_reads.bam', 'edam:topic_3168', 'edam:data_3494', 'edam:format_2572', 1581814137, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-nt2q04ykzv', 'co-yly4xno8c0', 's02-f0005-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 617469313, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-p5qqgqi01e', 'co-tam2ciyi45', 's01-f0006-father-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 755115238, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-pasezan1az', 'co-tam2ciyi45', 's01-clinical.tsv', '.tsv', 'edam:topic_0625', NULL, 'edam:format_3475', 806508016, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-pl4h7luiyj', 'co-yly4xno8c0', 's02-f0012-joint-vcf.vcf.gz', '.vcf.gz', 'edam:topic_0199', 'edam:data_3498', 'edam:format_3016', 425507732, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-q8dppwlx74', 'co-yly4xno8c0', 's02-f0010-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1976321380, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-r0ne5bv7k4', 'co-tam2ciyi45', 's01-f0011-mother-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 469739612, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-rqz27f28ok', 'co-tam2ciyi45', 's01-f0012-proband-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 2084914281, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-rthti3h8qh', 'co-yly4xno8c0', 's02-f0012-mother-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1203977945, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-s6g0aglj4v', 'co-yly4xno8c0', 's02-returning-s01-f0011-proband-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 1955360799, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-u9la8l8rae', 'co-yly4xno8c0', 's02-f0004-joint-vcf.vcf.gz', '.vcf.gz', 'edam:topic_0199', 'edam:data_3498', 'edam:format_3016', 1355106419, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-vqp87va56v', 'co-yly4xno8c0', 's02-f0004-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 229597494, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-w6fcc1x2x3', 'co-tam2ciyi45', 's01-f0011-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 906440326, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-wjooqqfn1g', 'co-yly4xno8c0', 's02-f0006-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 1204933874, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-wyy6htjq29', 'co-yly4xno8c0', 's02-f0003-father-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 935296599, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-yayajfc9i6', 'co-yly4xno8c0', 's02-f0002-proband-hifi-reads.hifi_reads.bam', '.hifi_reads.bam', 'edam:topic_3168', 'edam:data_3494', 'edam:format_2572', 433753254, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-yfikl8pkvb', 'co-yly4xno8c0', 's02-f0011-proband-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 2024808694, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-yquublihfe', 'co-tam2ciyi45', 's01-f0002-proband-snp-array.idat', '.idat', 'edam:topic_2885', 'edam:data_3110', 'edam:format_3578', 80090011, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-z2ep1dtny2', 'co-yly4xno8c0', 's02-f0010-proband-rnaseq-bam.bam', '.bam', 'edam:topic_3170', 'edam:data_0863', 'edam:format_2572', 1665609441, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.file (file_id, file_content_access_policy_id, filename, file_extension, data_category, data_type, format, size, internal_uri, release_uri, drs_uri, storage_class, availability, access_policy_id, study_id) VALUES ('dr-zmk9npxmdg', 'co-yly4xno8c0', 's02-f0002-proband-cram.cram', '.cram', 'edam:topic_3673', 'edam:data_0863', 'edam:format_3462', 182732917, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: file_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-1edr5zycs7', 'https://example.org/cam-testdata/small/File/s02-returning-s01-f0005-proband-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-3ay88rjpq7', 'https://example.org/cam-testdata/small/File/s01-f0002-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-4i1ocaghm9', 'https://example.org/cam-testdata/small/File/s01-f0002-proband-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-4x0djz0v9g', 'https://example.org/cam-testdata/small/File/s01-f0011-mother-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-57nzhcprk0', 'https://example.org/cam-testdata/small/File/s02-returning-s01-f0005-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-5u4yj6t1qz', 'https://example.org/cam-testdata/small/File/s01-f0002-joint-vcf');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-6rz35r1dcn', 'https://example.org/cam-testdata/small/File/s02-f0002-father-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-7cmrrchrb2', 'https://example.org/cam-testdata/small/File/s02-f0004-father-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-9gn7m31rwj', 'https://example.org/cam-testdata/small/File/s02-f0002-joint-vcf');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-a5t68p77a3', 'https://example.org/cam-testdata/small/File/s01-f0012-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-a646k39w4v', 'https://example.org/cam-testdata/small/File/s02-f0004-father-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-am7lr2y8ef', 'https://example.org/cam-testdata/small/File/s02-f0012-father-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-ay99mw28h9', 'https://example.org/cam-testdata/small/File/s01-f0003-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-bwpj4xsv97', 'https://example.org/cam-testdata/small/File/s02-f0012-father-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-czqmekc4k9', 'https://example.org/cam-testdata/small/File/s02-f0003-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-da1l8qnc4u', 'https://example.org/cam-testdata/small/File/s02-f0001-proband-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-dv899gzt40', 'https://example.org/cam-testdata/small/File/s02-f0008-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-fb5r2gqpkq', 'https://example.org/cam-testdata/small/File/s02-f0003-proband-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-fdxdtru8l2', 'https://example.org/cam-testdata/small/File/s01-f0004-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-fpe7cm9118', 'https://example.org/cam-testdata/small/File/s01-f0002-mother-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-gfqyfal0g4', 'https://example.org/cam-testdata/small/File/s02-f0001-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-h3cznz0cii', 'https://example.org/cam-testdata/small/File/s01-f0012-proband-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-i5ngklk1au', 'https://example.org/cam-testdata/small/File/s02-f0011-father-hifi-reads');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-jttmffjdeu', 'https://example.org/cam-testdata/small/File/s02-f0011-father-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-ko8n1f4o85', 'https://example.org/cam-testdata/small/File/s02-f0009-father-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-kxejd1xust', 'https://example.org/cam-testdata/small/File/s02-f0012-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-l2tutwpe1u', 'https://example.org/cam-testdata/small/File/s01-f0006-father-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-l4caxcumdx', 'https://example.org/cam-testdata/small/File/s02-f0002-mother-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-lb7czn3uvn', 'https://example.org/cam-testdata/small/File/s02-f0003-mother-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-lfd2ffwz7e', 'https://example.org/cam-testdata/small/File/s02-f0004-proband-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-lix3bceyj5', 'https://example.org/cam-testdata/small/File/s02-clinical');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-m3hvhbjfcp', 'https://example.org/cam-testdata/small/File/s01-f0004-proband-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-mkn4epe5c0', 'https://example.org/cam-testdata/small/File/s02-f0008-proband-hifi-reads');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-nt2q04ykzv', 'https://example.org/cam-testdata/small/File/s02-f0005-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-p5qqgqi01e', 'https://example.org/cam-testdata/small/File/s01-f0006-father-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-pasezan1az', 'https://example.org/cam-testdata/small/File/s01-clinical');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-pl4h7luiyj', 'https://example.org/cam-testdata/small/File/s02-f0012-joint-vcf');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-q8dppwlx74', 'https://example.org/cam-testdata/small/File/s02-f0010-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-r0ne5bv7k4', 'https://example.org/cam-testdata/small/File/s01-f0011-mother-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-rqz27f28ok', 'https://example.org/cam-testdata/small/File/s01-f0012-proband-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-rthti3h8qh', 'https://example.org/cam-testdata/small/File/s02-f0012-mother-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-s6g0aglj4v', 'https://example.org/cam-testdata/small/File/s02-returning-s01-f0011-proband-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-u9la8l8rae', 'https://example.org/cam-testdata/small/File/s02-f0004-joint-vcf');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-vqp87va56v', 'https://example.org/cam-testdata/small/File/s02-f0004-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-w6fcc1x2x3', 'https://example.org/cam-testdata/small/File/s01-f0011-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-wjooqqfn1g', 'https://example.org/cam-testdata/small/File/s02-f0006-proband-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-wyy6htjq29', 'https://example.org/cam-testdata/small/File/s02-f0003-father-cram');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-yayajfc9i6', 'https://example.org/cam-testdata/small/File/s02-f0002-proband-hifi-reads');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-yfikl8pkvb', 'https://example.org/cam-testdata/small/File/s02-f0011-proband-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-yquublihfe', 'https://example.org/cam-testdata/small/File/s01-f0002-proband-snp-array');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-z2ep1dtny2', 'https://example.org/cam-testdata/small/File/s02-f0010-proband-rnaseq-bam');
INSERT INTO cam.file_external_id (file_file_id, external_id) VALUES ('dr-zmk9npxmdg', 'https://example.org/cam-testdata/small/File/s02-f0002-proband-cram');


--
-- Data for Name: file_hash; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-1edr5zycs7', 718043767);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-3ay88rjpq7', 1646318231);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-3ay88rjpq7', 454235717);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-4i1ocaghm9', 597792039);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-4x0djz0v9g', 140940035);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-57nzhcprk0', 1265009556);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-5u4yj6t1qz', 1811443486);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-6rz35r1dcn', 998471853);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-7cmrrchrb2', 610082337);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-9gn7m31rwj', 918934343);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-a5t68p77a3', 897388706);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-a646k39w4v', 1103332127);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-am7lr2y8ef', 2648435);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-ay99mw28h9', 5831559);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-bwpj4xsv97', 888202545);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-czqmekc4k9', 818513915);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-da1l8qnc4u', 1199321690);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-dv899gzt40', 100398029);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-fb5r2gqpkq', 1343341539);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-fdxdtru8l2', 698577365);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-fpe7cm9118', 38094842);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-gfqyfal0g4', 1713912543);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-h3cznz0cii', 2074631325);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-i5ngklk1au', 1789807970);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-jttmffjdeu', 1857147887);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-ko8n1f4o85', 253728629);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-kxejd1xust', 501180582);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-l2tutwpe1u', 407092195);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-l4caxcumdx', 1134906529);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-l4caxcumdx', 1310446253);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-lb7czn3uvn', 1678423249);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-lfd2ffwz7e', 281343037);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-lix3bceyj5', 564956558);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-m3hvhbjfcp', 540734665);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-mkn4epe5c0', 1709197861);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-nt2q04ykzv', 1456863985);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-p5qqgqi01e', 46272352);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-pasezan1az', 1871384782);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-pl4h7luiyj', 884686414);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-q8dppwlx74', 1448894435);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-r0ne5bv7k4', 865944501);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-rqz27f28ok', 528903536);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-rthti3h8qh', 241957505);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-s6g0aglj4v', 2097829642);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-u9la8l8rae', 1544623169);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-vqp87va56v', 549134048);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-vqp87va56v', 953888607);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-w6fcc1x2x3', 166049792);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-w6fcc1x2x3', 499796144);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-wjooqqfn1g', 226023833);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-wjooqqfn1g', 526448442);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-wyy6htjq29', 1590602476);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-yayajfc9i6', 621880040);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-yfikl8pkvb', 793094578);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-yquublihfe', 1736106584);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-z2ep1dtny2', 1643754301);
INSERT INTO cam.file_hash (file_file_id, hash_id) VALUES ('dr-zmk9npxmdg', 73171820);


--
-- Data for Name: file_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-1edr5zycs7', 'bs-y8mi9al2z2');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-3ay88rjpq7', 'bs-mkwfg60t6o');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-4i1ocaghm9', 'bs-8w1pmyml8t');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-4x0djz0v9g', 'bs-21qpxwci7x');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-57nzhcprk0', 'bs-2lujybqhao');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-5u4yj6t1qz', 'bs-fpd4arpkia');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-5u4yj6t1qz', 'bs-mkwfg60t6o');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-6rz35r1dcn', 'bs-zznq3y70wq');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-7cmrrchrb2', 'bs-4738chr6tm');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-9gn7m31rwj', 'bs-aq1hmsfl13');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-9gn7m31rwj', 'bs-xl9a6llxio');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-9gn7m31rwj', 'bs-zznq3y70wq');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-a5t68p77a3', 'bs-20483amku9');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-a646k39w4v', 'bs-lvyp2a2swe');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-am7lr2y8ef', 'bs-c9m3animcq');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-ay99mw28h9', 'bs-bm46zush6y');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-bwpj4xsv97', 'bs-c9m3animcq');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-czqmekc4k9', 'bs-7i4ai02qm7');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-da1l8qnc4u', 'bs-ownnxjyr9y');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-dv899gzt40', 'bs-pu48nhp9on');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-fb5r2gqpkq', 'bs-8yrxmmgyc3');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-fdxdtru8l2', 'bs-4ez6za4vnj');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-fpe7cm9118', 'bs-fpd4arpkia');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-gfqyfal0g4', 'bs-ownnxjyr9y');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-h3cznz0cii', 'bs-20483amku9');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-i5ngklk1au', 'bs-x12ulavrim');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-jttmffjdeu', 'bs-x12ulavrim');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-ko8n1f4o85', 'bs-k29u6tlui0');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-kxejd1xust', 'bs-qfaoo63s3j');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-l2tutwpe1u', 'bs-po7nbit95v');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-l4caxcumdx', 'bs-aq1hmsfl13');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-lb7czn3uvn', 'bs-z08ja02mb2');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-lfd2ffwz7e', 'bs-08dyug60bv');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-m3hvhbjfcp', 'bs-4ez6za4vnj');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-mkn4epe5c0', 'bs-pu48nhp9on');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-nt2q04ykzv', 'bs-5rgzjle102');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-p5qqgqi01e', 'bs-mmwh4u6xgb');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-pl4h7luiyj', 'bs-c9m3animcq');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-pl4h7luiyj', 'bs-debyobor67');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-pl4h7luiyj', 'bs-qfaoo63s3j');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-q8dppwlx74', 'bs-qm0dlp7ik5');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-r0ne5bv7k4', 'bs-xfa4h8iruu');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-rqz27f28ok', 'bs-q5a6b9u1zn');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-rthti3h8qh', 'bs-debyobor67');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-s6g0aglj4v', 'bs-xtttky72oh');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-u9la8l8rae', 'bs-08dyug60bv');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-u9la8l8rae', 'bs-4738chr6tm');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-vqp87va56v', 'bs-08dyug60bv');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-w6fcc1x2x3', 'bs-i68v99tbwy');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-wjooqqfn1g', 'bs-o1smndjojs');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-wyy6htjq29', 'bs-8oa86ma9ot');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-yayajfc9i6', 'bs-xl9a6llxio');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-yfikl8pkvb', 'bs-wjfv7ftvkq');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-yquublihfe', 'bs-mkwfg60t6o');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-z2ep1dtny2', 'bs-fgxpylqpw2');
INSERT INTO cam.file_sample_id (file_file_id, sample_id_sample_id) VALUES ('dr-zmk9npxmdg', 'bs-xl9a6llxio');


--
-- Data for Name: file_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-1edr5zycs7', 'pt-g7k8bawahu');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-3ay88rjpq7', 'pt-p8lz6kia0j');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-4i1ocaghm9', 'pt-p8lz6kia0j');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-4x0djz0v9g', 'pt-455yp3stzr');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-57nzhcprk0', 'pt-g7k8bawahu');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-5u4yj6t1qz', 'pt-p8lz6kia0j');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-5u4yj6t1qz', 'pt-rxqwqab2pf');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-6rz35r1dcn', 'pt-undm70vrd3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-7cmrrchrb2', 'pt-yuolgzovn5');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-9gn7m31rwj', 'pt-0y0gjl36rz');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-9gn7m31rwj', 'pt-l98koluj11');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-9gn7m31rwj', 'pt-undm70vrd3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-a5t68p77a3', 'pt-z07ixekmp1');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-a646k39w4v', 'pt-yuolgzovn5');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-am7lr2y8ef', 'pt-j86rjc1yiy');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-ay99mw28h9', 'pt-xoyf6cflcc');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-bwpj4xsv97', 'pt-j86rjc1yiy');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-czqmekc4k9', 'pt-9mylk1ozmd');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-da1l8qnc4u', 'pt-r22hejnzwv');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-dv899gzt40', 'pt-fhfb8mfhx3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-fb5r2gqpkq', 'pt-9mylk1ozmd');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-fdxdtru8l2', 'pt-x2oc43ni3s');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-fpe7cm9118', 'pt-rxqwqab2pf');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-gfqyfal0g4', 'pt-r22hejnzwv');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-h3cznz0cii', 'pt-z07ixekmp1');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-i5ngklk1au', 'pt-3heturwy6c');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-jttmffjdeu', 'pt-3heturwy6c');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-ko8n1f4o85', 'pt-r8x9pj0tys');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-kxejd1xust', 'pt-f39hc6n8dq');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-l2tutwpe1u', 'pt-9gk8jq9c8a');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-l4caxcumdx', 'pt-0y0gjl36rz');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lb7czn3uvn', 'pt-2tcvf9d0mr');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lfd2ffwz7e', 'pt-tyk26seuny');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-0mz8ptoiqy');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-0y0gjl36rz');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-0yxamgf21w');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-1ohce2h4jo');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-2px245swmn');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-2qhnztec9g');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-2tcvf9d0mr');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-3heturwy6c');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-54i7xpb3so');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-6vj8yjqt9f');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-8737trkhec');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-9mylk1ozmd');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-f39hc6n8dq');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-fhfb8mfhx3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-g7k8bawahu');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-hmejx0uz9s');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-j86rjc1yiy');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-l98koluj11');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-ljkuzx3y8h');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-ljv5blx4vb');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-pkqb7v1zxd');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-q5abjhzige');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-r22hejnzwv');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-r8x9pj0tys');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-t3ll8jhskm');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-tyk26seuny');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-undm70vrd3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-vvn9rj70ad');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-wjcidufzz8');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-lix3bceyj5', 'pt-yuolgzovn5');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-m3hvhbjfcp', 'pt-x2oc43ni3s');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-mkn4epe5c0', 'pt-fhfb8mfhx3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-nt2q04ykzv', 'pt-vvn9rj70ad');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-p5qqgqi01e', 'pt-9gk8jq9c8a');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-223dzfx7g4');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-3746e85sta');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-455yp3stzr');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-72iwinqiw2');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-89rj8wzflm');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-9gk8jq9c8a');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-a15eslmrz3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-e1qowyg6qe');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-ju11ude3rq');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-lo3ubn20z3');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-m9q9s4y6en');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-oic36wj8i0');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-onkaogf9n1');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-p8lz6kia0j');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-p9wydbuq5q');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-rxqwqab2pf');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-sdhpmoh9yq');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-sv38knyk22');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-ti0pzgxycp');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-x2oc43ni3s');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-xoyf6cflcc');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pasezan1az', 'pt-z07ixekmp1');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pl4h7luiyj', 'pt-f39hc6n8dq');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pl4h7luiyj', 'pt-j86rjc1yiy');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-pl4h7luiyj', 'pt-wjcidufzz8');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-q8dppwlx74', 'pt-2qhnztec9g');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-r0ne5bv7k4', 'pt-455yp3stzr');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-rqz27f28ok', 'pt-z07ixekmp1');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-rthti3h8qh', 'pt-wjcidufzz8');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-s6g0aglj4v', 'pt-ljkuzx3y8h');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-u9la8l8rae', 'pt-tyk26seuny');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-u9la8l8rae', 'pt-yuolgzovn5');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-vqp87va56v', 'pt-tyk26seuny');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-w6fcc1x2x3', 'pt-e1qowyg6qe');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-wjooqqfn1g', 'pt-pkqb7v1zxd');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-wyy6htjq29', 'pt-6vj8yjqt9f');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-yayajfc9i6', 'pt-l98koluj11');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-yfikl8pkvb', 'pt-54i7xpb3so');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-yquublihfe', 'pt-p8lz6kia0j');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-z2ep1dtny2', 'pt-2qhnztec9g');
INSERT INTO cam.file_subject_id (file_file_id, subject_id_subject_id) VALUES ('dr-zmk9npxmdg', 'pt-l98koluj11');


--
-- Data for Name: genomicsassay; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1004, 422.8, 43.08, 150, NULL, 'LIB-S02-F0004-FATHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 622497018, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H4S0BDSXY', 2, NULL, 'di-0dku7utnnn', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1016, 399.3, 36.5, 150, NULL, 'LIB-S02-F0012-MOTHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 770307701, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H254RDSXY', 3, NULL, 'di-1spnpbvtso', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1176, 421.8, 36.82, 150, NULL, 'LIB-S02-F0012-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 616266139, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H5AMFDSXY', 1, NULL, 'di-25ehssr86c', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1084, 400.7, 39.08, 150, NULL, 'LIB-S01-F0002-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 488546567, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H6JHADSXY', 1, NULL, 'di-34ao57nmnq', 'OBI:0002117', NULL, 'ad-9xi4otnkl6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (960, 403, 39.48, 150, NULL, 'LIB-S01-F0006-FATHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 529919243, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HUN2QDSXY', 3, NULL, 'di-48730kokyp', 'OBI:0002117', NULL, 'ad-9xi4otnkl6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1137, 380.2, 32.67, 150, NULL, 'LIB-S02-F0003-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 740044746, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HYC97DSXY', 3, NULL, 'di-7mkg18ca72', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1153, 430.6, 34.47, 150, NULL, 'LIB-S01-F0011-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 783900986, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HZMXEDSXY', 2, NULL, 'di-bjm3lstvjk', 'OBI:0002117', NULL, 'ad-9xi4otnkl6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1176, 430.4, 31.64, 150, NULL, 'LIB-S02-F0010-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 413216511, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HUNP5DSXY', 3, NULL, 'di-br21k7zuna', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1146, 384.6, 37.05, 150, NULL, 'LIB-S02-F0001-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 830680872, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HN7WSDSXY', 2, NULL, 'di-bruv702mlq', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (963, 427.7, 43.85, 150, NULL, 'LIB-S02-F0008-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 854968816, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HCTC2DSXY', 3, NULL, 'di-cgj44o5utp', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1109, 402.9, 38.85, 150, NULL, 'LIB-S02-F0012-FATHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 515054260, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H2FE7DSXY', 1, NULL, 'di-chjks71yts', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (989, 392.9, 30.33, 150, NULL, 'LIB-S01-F0004-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 740363473, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HT1EQDSXY', 2, NULL, 'di-firw2yrr6p', 'OBI:0002117', NULL, 'ad-9xi4otnkl6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1186, 456.6, 41.56, 150, NULL, 'LIB-S02-F0011-FATHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 803179943, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HU0MWDSXY', 1, NULL, 'di-fto7s7q4tl', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (954, 430.6, 36.04, 150, NULL, 'LIB-S02-F0006-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 735808473, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H82XRDSXY', 2, NULL, 'di-g12ozs6dqx', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1003, 441, 34.97, 150, NULL, 'LIB-S02-F0003-FATHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 790731596, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HG327DSXY', 1, NULL, 'di-g8y9nnmgql', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1052, 441.7, 35.11, 150, NULL, 'LIB-S02-F0009-FATHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 701341489, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HN2K4DSXY', 2, NULL, 'di-iu2ppejj5j', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1113, 388.7, 32.53, 150, NULL, 'LIB-S02-RETURNING-S01-F0005-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 722296859, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HC2M0DSXY', 1, NULL, 'di-l8nqjq5rtc', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (937, 452.9, 37.67, 150, NULL, 'LIB-S02-F0002-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 412134604, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H9P4FDSXY', 1, NULL, 'di-luqa2rjvrf', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (911, 434.7, 33.19, 150, NULL, 'LIB-S01-F0002-MOTHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 714338469, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HZVSCDSXY', 2, NULL, 'di-n90gaezge3', 'OBI:0002117', NULL, 'ad-9xi4otnkl6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1014, 424.1, 30.26, 150, NULL, 'LIB-S02-F0005-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 580555849, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HJ803DSXY', 3, NULL, 'di-ntkzgdlb44', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1008, 448.8, 31.43, 150, NULL, 'LIB-S02-F0002-FATHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 721433111, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HH89WDSXY', 3, NULL, 'di-qxj69yihiy', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1059, 384.3, 44.38, 150, NULL, 'LIB-S02-F0004-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 620230217, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H8TJ6DSXY', 3, NULL, 'di-rijsqtfmyl', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1126, 384.4, 39.86, 150, NULL, 'LIB-S01-F0012-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 762036516, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H4NQDDSXY', 3, NULL, 'di-rojmiyaaas', 'OBI:0002117', NULL, 'ad-9xi4otnkl6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (1042, 410.8, 38.44, 150, NULL, 'LIB-S01-F0003-PROBAND-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 419390634, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'HVG4DDSXY', 4, NULL, 'di-sq6fmdk6yr', 'OBI:0002117', NULL, 'ad-9xi4otnkl6', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.genomicsassay (max_insert_size, mean_insert_size, mean_depth, mean_read_length, target_capture_kit, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES (921, 427.5, 38.44, 150, NULL, 'LIB-S02-F0002-MOTHER-WGS', 'NCIT:C101294', true, 'NCIT:C146817', 'OBI:0002129', 629336193, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, 'H7RD6DSXY', 2, NULL, 'di-xktzywg9an', 'OBI:0002117', NULL, 'ad-4b1di32cvz', 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: genomicsassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-0dku7utnnn', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0004-father-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-1spnpbvtso', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0012-mother-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-25ehssr86c', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0012-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-34ao57nmnq', 'https://example.org/cam-testdata/small/GenomicsAssay/s01-f0002-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-48730kokyp', 'https://example.org/cam-testdata/small/GenomicsAssay/s01-f0006-father-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-7mkg18ca72', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0003-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-bjm3lstvjk', 'https://example.org/cam-testdata/small/GenomicsAssay/s01-f0011-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-br21k7zuna', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0010-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-bruv702mlq', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0001-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-cgj44o5utp', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0008-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-chjks71yts', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0012-father-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-firw2yrr6p', 'https://example.org/cam-testdata/small/GenomicsAssay/s01-f0004-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-fto7s7q4tl', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0011-father-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-g12ozs6dqx', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0006-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-g8y9nnmgql', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0003-father-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-iu2ppejj5j', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0009-father-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-l8nqjq5rtc', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-returning-s01-f0005-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-luqa2rjvrf', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0002-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-n90gaezge3', 'https://example.org/cam-testdata/small/GenomicsAssay/s01-f0002-mother-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-ntkzgdlb44', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0005-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-qxj69yihiy', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0002-father-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-rijsqtfmyl', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0004-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-rojmiyaaas', 'https://example.org/cam-testdata/small/GenomicsAssay/s01-f0012-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-sq6fmdk6yr', 'https://example.org/cam-testdata/small/GenomicsAssay/s01-f0003-proband-wgs');
INSERT INTO cam.genomicsassay_external_id (genomicsassay_assay_id, external_id) VALUES ('di-xktzywg9an', 'https://example.org/cam-testdata/small/GenomicsAssay/s02-f0002-mother-wgs');


--
-- Data for Name: genomicsassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-0dku7utnnn', 'dr-7cmrrchrb2');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-1spnpbvtso', 'dr-rthti3h8qh');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-25ehssr86c', 'dr-kxejd1xust');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-34ao57nmnq', 'dr-3ay88rjpq7');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-48730kokyp', 'dr-l2tutwpe1u');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-7mkg18ca72', 'dr-czqmekc4k9');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-bjm3lstvjk', 'dr-w6fcc1x2x3');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-br21k7zuna', 'dr-q8dppwlx74');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-bruv702mlq', 'dr-gfqyfal0g4');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-cgj44o5utp', 'dr-dv899gzt40');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-chjks71yts', 'dr-am7lr2y8ef');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-firw2yrr6p', 'dr-fdxdtru8l2');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-fto7s7q4tl', 'dr-jttmffjdeu');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-g12ozs6dqx', 'dr-wjooqqfn1g');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-g8y9nnmgql', 'dr-wyy6htjq29');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-iu2ppejj5j', 'dr-ko8n1f4o85');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-l8nqjq5rtc', 'dr-57nzhcprk0');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-luqa2rjvrf', 'dr-zmk9npxmdg');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-n90gaezge3', 'dr-fpe7cm9118');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-ntkzgdlb44', 'dr-nt2q04ykzv');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-qxj69yihiy', 'dr-6rz35r1dcn');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-rijsqtfmyl', 'dr-vqp87va56v');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-rojmiyaaas', 'dr-a5t68p77a3');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-sq6fmdk6yr', 'dr-ay99mw28h9');
INSERT INTO cam.genomicsassay_file_id (genomicsassay_assay_id, file_id_file_id) VALUES ('di-xktzywg9an', 'dr-l4caxcumdx');


--
-- Data for Name: genomicsassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-0dku7utnnn', 'bs-4738chr6tm');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-1spnpbvtso', 'bs-debyobor67');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-25ehssr86c', 'bs-qfaoo63s3j');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-34ao57nmnq', 'bs-mkwfg60t6o');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-48730kokyp', 'bs-po7nbit95v');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-7mkg18ca72', 'bs-7i4ai02qm7');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-bjm3lstvjk', 'bs-i68v99tbwy');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-br21k7zuna', 'bs-qm0dlp7ik5');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-bruv702mlq', 'bs-ownnxjyr9y');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-cgj44o5utp', 'bs-pu48nhp9on');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-chjks71yts', 'bs-c9m3animcq');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-firw2yrr6p', 'bs-4ez6za4vnj');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-fto7s7q4tl', 'bs-x12ulavrim');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-g12ozs6dqx', 'bs-o1smndjojs');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-g8y9nnmgql', 'bs-8oa86ma9ot');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-iu2ppejj5j', 'bs-k29u6tlui0');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-l8nqjq5rtc', 'bs-2lujybqhao');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-luqa2rjvrf', 'bs-xl9a6llxio');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-n90gaezge3', 'bs-fpd4arpkia');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-ntkzgdlb44', 'bs-5rgzjle102');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-qxj69yihiy', 'bs-zznq3y70wq');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-rijsqtfmyl', 'bs-08dyug60bv');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-rojmiyaaas', 'bs-20483amku9');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-sq6fmdk6yr', 'bs-bm46zush6y');
INSERT INTO cam.genomicsassay_sample_id (genomicsassay_assay_id, sample_id_sample_id) VALUES ('di-xktzywg9an', 'bs-aq1hmsfl13');


--
-- Data for Name: genomicsassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-0dku7utnnn', 'pt-yuolgzovn5');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-1spnpbvtso', 'pt-wjcidufzz8');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-25ehssr86c', 'pt-f39hc6n8dq');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-34ao57nmnq', 'pt-p8lz6kia0j');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-48730kokyp', 'pt-9gk8jq9c8a');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-7mkg18ca72', 'pt-9mylk1ozmd');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-bjm3lstvjk', 'pt-e1qowyg6qe');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-br21k7zuna', 'pt-2qhnztec9g');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-bruv702mlq', 'pt-r22hejnzwv');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-cgj44o5utp', 'pt-fhfb8mfhx3');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-chjks71yts', 'pt-j86rjc1yiy');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-firw2yrr6p', 'pt-x2oc43ni3s');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-fto7s7q4tl', 'pt-3heturwy6c');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-g12ozs6dqx', 'pt-pkqb7v1zxd');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-g8y9nnmgql', 'pt-6vj8yjqt9f');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-iu2ppejj5j', 'pt-r8x9pj0tys');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-l8nqjq5rtc', 'pt-g7k8bawahu');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-luqa2rjvrf', 'pt-l98koluj11');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-n90gaezge3', 'pt-rxqwqab2pf');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-ntkzgdlb44', 'pt-vvn9rj70ad');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-qxj69yihiy', 'pt-undm70vrd3');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-rijsqtfmyl', 'pt-tyk26seuny');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-rojmiyaaas', 'pt-z07ixekmp1');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-sq6fmdk6yr', 'pt-xoyf6cflcc');
INSERT INTO cam.genomicsassay_subject_id (genomicsassay_assay_id, subject_id_subject_id) VALUES ('di-xktzywg9an', 'pt-0y0gjl36rz');


--
-- Data for Name: hashdigest; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (100398029, 'MS:1000568', 'd42b5d50485308a6d4d2f69a4fa9c9d1');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1103332127, 'MS:1000568', '96ee45dc1ed1efc6ba356027a7c27648');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1134906529, 'MS:1000569', '3cd66e5ca74760db7562f171b73f1aa18d9c467b');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1199321690, 'MS:1000568', '63f6cae73366b128c03c08a40f214af1');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1265009556, 'MS:1000568', '1c518bc65e8081f3009680496ba6980d');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1310446253, 'MS:1000568', 'eb27359b7290f1d3b506add5b6fb0e4b');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1343341539, 'MS:1000568', '394e98cdac1c2216d5586f8d49a1012b');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (140940035, 'MS:1000568', 'ebb618957ac29cb0d8ac8c187707a9f0');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1448894435, 'MS:1000568', '9e77f8a008469cef6a034fd28f26d876');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1456863985, 'MS:1000568', '7b08955ef57d8785cef93f07655b8169');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1544623169, 'MS:1000568', '4514d0cf128413b063af03e5a67d4770');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1590602476, 'MS:1000568', 'bcda5e72812931775167eb952b4c7eb2');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1643754301, 'MS:1000568', '5fc551e285e3336094ce909a95f68e79');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1646318231, 'MS:1000568', 'a3be416d6d8295ee629c9dd6b953187a');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (166049792, 'MS:1000568', 'b01cc90cb0cbb54e4790afc1c991d1f9');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1678423249, 'MS:1000568', '74f602c7382b0c81ea371542a677887c');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1709197861, 'MS:1000568', 'f13c316adf65c0c3079f6c2d8e0fccd6');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1713912543, 'MS:1000568', '6e98191a5267d584a7bad3f721d9addd');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1736106584, 'MS:1000568', '5389ff4ce69df7c40ef1a7c1ae0517ad');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1789807970, 'MS:1000568', 'e15e35712606c4ebb5e24686a986bd75');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1811443486, 'MS:1000568', 'a2786eb5d29000526eb1eb812cdd4902');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1857147887, 'MS:1000568', '100939f550ae01d446fa1e72c9f7180a');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (1871384782, 'MS:1000568', '5798f78bc6479fb66a752b2b2b7ac168');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (2074631325, 'MS:1000568', '9772ca77a0b1c30ea74320756a6bbc81');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (2097829642, 'MS:1000568', 'a06c69bf25fba5e72011ac66c7c963bb');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (226023833, 'MS:1000569', '9f49014628a8929cdcf316210f6ae4c42474bb19');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (241957505, 'MS:1000568', 'a722f8e36358eb7d86996a0c23fc2dd9');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (253728629, 'MS:1000568', '1d545d25448131f82340cbaede782e2f');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (2648435, 'MS:1000568', '20c9ff43dbd127b052a799c8ef1881a9');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (281343037, 'MS:1000568', '5cf5bed774b80ffd3db913037a3ed074');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (38094842, 'MS:1000568', '2b3bbd21879470f178a7d845a72865f7');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (407092195, 'MS:1000568', '2e7dfb13e7db1bdc76df2552b3157210');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (454235717, 'MS:1000569', '3448fa9a9acaeada864c58d81c12f14852fcd745');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (46272352, 'MS:1000568', 'f8a01b172a2b25a76fb78dc0bf18561c');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (499796144, 'MS:1000569', '6257261af4d88fdbb700859ece9f1f392e80ff0d');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (501180582, 'MS:1000568', '36fafacecec39f6d2c5e114cd59ae222');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (526448442, 'MS:1000568', '36ecfc28cd9e7981ff39f89d00d73207');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (528903536, 'MS:1000568', '55c2c9ee0b78a3f74b6f4a5812d648ca');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (540734665, 'MS:1000568', '4bf872b9afbce5fa3e130917c004c5e9');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (549134048, 'MS:1000568', 'bb7bd159c39dd4ebf13bc97737d3caa5');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (564956558, 'MS:1000568', 'c23a48d39c4db1c019e5196a6c331dfd');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (5831559, 'MS:1000568', '96e8c8b67baaf49d8443961249ec281a');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (597792039, 'MS:1000568', '80116635b858f0a03a31cb84ad9ce315');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (610082337, 'MS:1000568', 'e252c03596782a8d1663a7ba6f23de69');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (621880040, 'MS:1000568', 'cb36850f678d7bbcede363b470c78900');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (698577365, 'MS:1000568', 'd9d56493bd5ef4e1110d25753e1d46d1');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (718043767, 'MS:1000568', 'b552b016509bf70a999e9d0c31bcceec');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (73171820, 'MS:1000568', '25cb5fba61e42686d51b11c0e0392841');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (793094578, 'MS:1000568', 'd7ec12c75a3bced8eeafe5a6da38a802');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (818513915, 'MS:1000568', '525c596bf89948c56890721066137c4c');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (865944501, 'MS:1000568', '115b91629a6edc707d1014464d9249c5');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (884686414, 'MS:1000568', 'ac5c73e79795e6cb49510d6fd78f9384');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (888202545, 'MS:1000568', 'a0e52fb042af009025b63a2d82bc4404');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (897388706, 'MS:1000568', '461bbe425c3a22422cf2b9cbcad5a868');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (918934343, 'MS:1000568', '354346173ea4dec48d98a4983ae47457');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (953888607, 'MS:1000569', 'c1cc45c991e8b8d7e965f766042ead6ecdbd1d88');
INSERT INTO cam.hashdigest (id, hash_type, hash_value) VALUES (998471853, 'MS:1000568', 'c9c71369c3d7878f3b1bfe3bec10e730');


--
-- Data for Name: investigator; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.investigator (id, name, institution, investigator_title, email, access_policy_id, study_id) VALUES (126719377, 'Barbara Hendricks', 'Meadowbrook Center for Galline Genomics', 'Principal Investigator', 'barbara.hendricks@example.org', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.investigator (id, name, institution, investigator_title, email, access_policy_id, study_id) VALUES (1474227128, 'Ian Lucas', 'Fernfield Institute of Canine Studies', 'Study Coordinator', 'ian.lucas@example.org', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.investigator (id, name, institution, investigator_title, email, access_policy_id, study_id) VALUES (1864588521, 'Gabrielle Henry', 'Sunny Acres School of Barnyard Sciences', 'Study Coordinator', 'gabrielle.henry@example.org', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.investigator (id, name, institution, investigator_title, email, access_policy_id, study_id) VALUES (191685718, 'Robert Davis', 'Haystack Valley College of Anatine Medicine', 'Principal Investigator', 'robert.davis@example.org', 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: investigator_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.investigator_external_id (investigator_id, external_id) VALUES (126719377, 'https://example.org/cam-testdata/small/Investigator/s02-pi');
INSERT INTO cam.investigator_external_id (investigator_id, external_id) VALUES (1474227128, 'https://example.org/cam-testdata/small/Investigator/s01-contact');
INSERT INTO cam.investigator_external_id (investigator_id, external_id) VALUES (1864588521, 'https://example.org/cam-testdata/small/Investigator/s02-contact');
INSERT INTO cam.investigator_external_id (investigator_id, external_id) VALUES (191685718, 'https://example.org/cam-testdata/small/Investigator/s01-pi');


--
-- Data for Name: person; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.person (person_id, access_policy_id, study_id) VALUES ('pn-eibey13n30', 'co-4rbnrtd218', 'sd-46ci4zfldo');
INSERT INTO cam.person (person_id, access_policy_id, study_id) VALUES ('pn-kq3h0c3rxh', 'co-4rbnrtd218', 'sd-46ci4zfldo');
INSERT INTO cam.person (person_id, access_policy_id, study_id) VALUES ('pn-wmkzhwqk6q', 'co-4rbnrtd218', 'sd-46ci4zfldo');
INSERT INTO cam.person (person_id, access_policy_id, study_id) VALUES ('pn-zir779af5y', 'co-4rbnrtd218', 'sd-46ci4zfldo');


--
-- Data for Name: person_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.person_external_id (person_person_id, external_id) VALUES ('pn-eibey13n30', 'https://example.org/cam-testdata/small/Person/s01-f0009-proband');
INSERT INTO cam.person_external_id (person_person_id, external_id) VALUES ('pn-kq3h0c3rxh', 'https://example.org/cam-testdata/small/Person/s01-f0011-proband');
INSERT INTO cam.person_external_id (person_person_id, external_id) VALUES ('pn-wmkzhwqk6q', 'https://example.org/cam-testdata/small/Person/s01-f0001-proband');
INSERT INTO cam.person_external_id (person_person_id, external_id) VALUES ('pn-zir779af5y', 'https://example.org/cam-testdata/small/Person/s01-f0005-proband');


--
-- Data for Name: person_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.person_subject_id (person_person_id, subject_id_subject_id) VALUES ('pn-eibey13n30', 'pt-ti0pzgxycp');
INSERT INTO cam.person_subject_id (person_person_id, subject_id_subject_id) VALUES ('pn-kq3h0c3rxh', 'pt-e1qowyg6qe');
INSERT INTO cam.person_subject_id (person_person_id, subject_id_subject_id) VALUES ('pn-kq3h0c3rxh', 'pt-ljkuzx3y8h');
INSERT INTO cam.person_subject_id (person_person_id, subject_id_subject_id) VALUES ('pn-wmkzhwqk6q', 'pt-lo3ubn20z3');
INSERT INTO cam.person_subject_id (person_person_id, subject_id_subject_id) VALUES ('pn-zir779af5y', 'pt-g7k8bawahu');
INSERT INTO cam.person_subject_id (person_person_id, subject_id_subject_id) VALUES ('pn-zir779af5y', 'pt-ju11ude3rq');


--
-- Data for Name: publication; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.publication (id, bibliographic_reference, website, access_policy_id, study_id) VALUES (1999918431, 'Baa F, Neigh E, Neigh N. Social behavior in sheep varies with the season. J Barnyard Sci. 2020;28(10):167-174.', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.publication (id, bibliographic_reference, website, access_policy_id, study_id) VALUES (875054195, 'Meow M, Hum B, Cluck C. Coat color in llamas tracks with diet. Proc Farmstead Soc. 2022;3(5):29-40.', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: publication_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.publication_external_id (publication_id, external_id) VALUES (1999918431, 'https://example.org/cam-testdata/small/Publication/s02-pub1');
INSERT INTO cam.publication_external_id (publication_id, external_id) VALUES (875054195, 'https://example.org/cam-testdata/small/Publication/s01-pub1');


--
-- Data for Name: sample; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-mff31jzxtq', 'bsc-lcx5u85hto', NULL, 'UBERON:0000178', 'pt-tyk26seuny', 'snomedct:103328004', 8.9, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-08dyug60bv', 'bsc-lcx5u85hto', 'bs-mff31jzxtq', 'OBI:0001051', 'pt-tyk26seuny', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-0qv6n0y2td', 'bsc-h2t6mxqssl', NULL, 'UBERON:0000178', 'pt-3heturwy6c', 'snomedct:103328004', 4.2, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-q5a6b9u1zn', 'bsc-576p85idzp', NULL, 'UBERON:0000178', 'pt-z07ixekmp1', 'snomedct:103328004', 6.1, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-20483amku9', 'bsc-576p85idzp', 'bs-q5a6b9u1zn', 'OBI:0001051', 'pt-z07ixekmp1', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-xfa4h8iruu', 'bsc-4aflfyecd3', NULL, 'UBERON:0000178', 'pt-455yp3stzr', 'snomedct:103328004', 3.3, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-21qpxwci7x', 'bsc-4aflfyecd3', 'bs-xfa4h8iruu', 'OBI:0001051', 'pt-455yp3stzr', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-y8mi9al2z2', 'bsc-s4kdcpj958', NULL, 'UBERON:0000178', 'pt-g7k8bawahu', 'snomedct:103328004', 6.1, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-2lujybqhao', 'bsc-s4kdcpj958', 'bs-y8mi9al2z2', 'OBI:0001051', 'pt-g7k8bawahu', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-4b9ztjfcp5', 'bsc-ych91dvz45', NULL, 'UBERON:0000178', 'pt-89rj8wzflm', 'snomedct:103328004', 3.4, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-3cqvhqxu4b', 'bsc-ych91dvz45', 'bs-4b9ztjfcp5', 'OBI:0001051', 'pt-89rj8wzflm', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-3d9plqby6e', 'bsc-xmvx574ulv', NULL, 'UBERON:0000178', 'pt-e1qowyg6qe', 'snomedct:103328004', 6.2, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-lvyp2a2swe', 'bsc-9cetpr0y47', NULL, 'UBERON:0000178', 'pt-yuolgzovn5', 'snomedct:103328004', 7.2, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-4738chr6tm', 'bsc-9cetpr0y47', 'bs-lvyp2a2swe', 'OBI:0001051', 'pt-yuolgzovn5', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-puia6w6tod', 'bsc-zma9347umx', NULL, 'UBERON:0000178', 'pt-x2oc43ni3s', 'snomedct:103328004', 4.2, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-4ez6za4vnj', 'bsc-zma9347umx', 'bs-puia6w6tod', 'OBI:0001051', 'pt-x2oc43ni3s', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-9c1grrlh6a', 'bsc-rwwy83axy6', NULL, 'UBERON:0000178', 'pt-vvn9rj70ad', 'snomedct:103328004', 5.8, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-5rgzjle102', 'bsc-rwwy83axy6', 'bs-9c1grrlh6a', 'OBI:0001051', 'pt-vvn9rj70ad', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-5yjg25ca69', 'bsc-7ppgj6m09d', NULL, 'UBERON:0000178', 'pt-pkqb7v1zxd', 'snomedct:103328004', 7.1, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-6jmtt7z870', 'bsc-0p2uztsm0k', NULL, 'UBERON:0000178', 'pt-r8x9pj0tys', 'snomedct:103328004', 2.6, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-79nfayxcy4', 'bsc-xe1t4yz07s', NULL, 'UBERON:0000178', 'pt-r22hejnzwv', 'snomedct:103328004', 6.9, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-8yrxmmgyc3', 'bsc-81rxkuftog', NULL, 'UBERON:0000178', 'pt-9mylk1ozmd', 'snomedct:103328004', 4.6, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-7i4ai02qm7', 'bsc-81rxkuftog', 'bs-8yrxmmgyc3', 'OBI:0001051', 'pt-9mylk1ozmd', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-88e72vfn35', 'bsc-7x4j5lg88l', NULL, 'UBERON:0000178', 'pt-sdhpmoh9yq', 'snomedct:103328004', 5.2, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-8ki6aqj1ye', 'bsc-iw86raqc18', NULL, 'UBERON:0000178', 'pt-f39hc6n8dq', 'snomedct:103328004', 4.6, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-raisncggcv', 'bsc-5ycxjt04v0', NULL, 'UBERON:0000178', 'pt-6vj8yjqt9f', 'snomedct:103328004', 4.3, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-8oa86ma9ot', 'bsc-5ycxjt04v0', 'bs-raisncggcv', 'OBI:0001051', 'pt-6vj8yjqt9f', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-8r09gjn2f4', 'bsc-ax86yg2qis', NULL, 'UBERON:0000178', 'pt-l98koluj11', 'snomedct:103328004', 7.2, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-8w1pmyml8t', 'bsc-fkqy2ieno2', NULL, 'UBERON:0000178', 'pt-p8lz6kia0j', 'snomedct:103328004', 8.2, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-9tgznswrol', 'bsc-w1a2uebbvu', NULL, 'UBERON:0000178', 'pt-xoyf6cflcc', 'snomedct:103328004', 7.3, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-zgjm1sylgy', 'bsc-xoiqgmao8y', NULL, 'UBERON:0000178', 'pt-0y0gjl36rz', 'snomedct:103328004', 4.8, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-aq1hmsfl13', 'bsc-xoiqgmao8y', 'bs-zgjm1sylgy', 'OBI:0001051', 'pt-0y0gjl36rz', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-be24j2t4up', 'bsc-b7q94aowax', NULL, 'UBERON:0000178', 'pt-p9wydbuq5q', 'snomedct:103328004', 3.4, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-bm46zush6y', 'bsc-w1a2uebbvu', 'bs-9tgznswrol', 'OBI:0001051', 'pt-xoyf6cflcc', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-q2nqh2kir8', 'bsc-gqstqesa4i', NULL, 'UBERON:0000178', 'pt-j86rjc1yiy', 'snomedct:103328004', 4.8, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-c9m3animcq', 'bsc-gqstqesa4i', 'bs-q2nqh2kir8', 'OBI:0001051', 'pt-j86rjc1yiy', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-v2rl9yqchx', 'bsc-fwfvwlq7ea', NULL, 'UBERON:0000178', 'pt-wjcidufzz8', 'snomedct:103328004', 3.7, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-debyobor67', 'bsc-fwfvwlq7ea', 'bs-v2rl9yqchx', 'OBI:0001051', 'pt-wjcidufzz8', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-fgxpylqpw2', 'bsc-92e3t0yuwr', NULL, 'UBERON:0000178', 'pt-2qhnztec9g', 'snomedct:103328004', 4.9, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-gv857swx92', 'bsc-ahm7zmwt16', NULL, 'UBERON:0000178', 'pt-rxqwqab2pf', 'snomedct:103328004', 2.6, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-fpd4arpkia', 'bsc-ahm7zmwt16', 'bs-gv857swx92', 'OBI:0001051', 'pt-rxqwqab2pf', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-fryz5wjfh3', 'bsc-ebp5r1lgor', NULL, 'UBERON:0000178', 'pt-m9q9s4y6en', 'snomedct:103328004', 5, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-i68v99tbwy', 'bsc-xmvx574ulv', 'bs-3d9plqby6e', 'OBI:0001051', 'pt-e1qowyg6qe', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-v2lr3u155f', 'bsc-fpnhjdh9mn', NULL, 'UBERON:0000178', 'pt-ti0pzgxycp', 'snomedct:103328004', 6.7, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-ienhf20njw', 'bsc-fpnhjdh9mn', 'bs-v2lr3u155f', 'OBI:0001051', 'pt-ti0pzgxycp', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-k29u6tlui0', 'bsc-0p2uztsm0k', 'bs-6jmtt7z870', 'OBI:0001051', 'pt-r8x9pj0tys', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-m8xj37twhd', 'bsc-r6rxtowdgg', NULL, 'UBERON:0000178', 'pt-ljkuzx3y8h', 'snomedct:103328004', 9.3, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-mkwfg60t6o', 'bsc-fkqy2ieno2', 'bs-8w1pmyml8t', 'OBI:0001051', 'pt-p8lz6kia0j', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-mmwh4u6xgb', 'bsc-aiptm14ear', NULL, 'UBERON:0000178', 'pt-9gk8jq9c8a', 'snomedct:103328004', 9, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-n0rtotub0w', 'bsc-t2k6bwj9eg', NULL, 'UBERON:0000178', 'pt-undm70vrd3', 'snomedct:103328004', 5.7, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-njlq69izu4', 'bsc-ybue3pod7g', NULL, 'UBERON:0000178', 'pt-oic36wj8i0', 'snomedct:103328004', 8.4, 'ucum:ml', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-o1smndjojs', 'bsc-7ppgj6m09d', 'bs-5yjg25ca69', 'OBI:0001051', 'pt-pkqb7v1zxd', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-ownnxjyr9y', 'bsc-xe1t4yz07s', 'bs-79nfayxcy4', 'OBI:0001051', 'pt-r22hejnzwv', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-p6nwre1wat', 'bsc-m4df3fz6lt', NULL, 'UBERON:0000178', 'pt-fhfb8mfhx3', 'snomedct:103328004', 6.5, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-po7nbit95v', 'bsc-aiptm14ear', 'bs-mmwh4u6xgb', 'OBI:0001051', 'pt-9gk8jq9c8a', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-pu48nhp9on', 'bsc-m4df3fz6lt', 'bs-p6nwre1wat', 'OBI:0001051', 'pt-fhfb8mfhx3', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-z08ja02mb2', 'bsc-qge59vsp9x', NULL, 'UBERON:0000178', 'pt-2tcvf9d0mr', 'snomedct:103328004', 8.9, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-pzhds8cdc8', 'bsc-qge59vsp9x', 'bs-z08ja02mb2', 'OBI:0001051', 'pt-2tcvf9d0mr', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-qfaoo63s3j', 'bsc-iw86raqc18', 'bs-8ki6aqj1ye', 'OBI:0001051', 'pt-f39hc6n8dq', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-qm0dlp7ik5', 'bsc-92e3t0yuwr', 'bs-fgxpylqpw2', 'OBI:0001051', 'pt-2qhnztec9g', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-wjfv7ftvkq', 'bsc-0fdgkol1qm', NULL, 'UBERON:0000178', 'pt-54i7xpb3so', 'snomedct:103328004', 6.6, 'ucum:ml', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-tx6bnw1a0x', 'bsc-0fdgkol1qm', 'bs-wjfv7ftvkq', 'OBI:0001051', 'pt-54i7xpb3so', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-x12ulavrim', 'bsc-h2t6mxqssl', 'bs-0qv6n0y2td', 'OBI:0001051', 'pt-3heturwy6c', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-xl9a6llxio', 'bsc-ax86yg2qis', 'bs-8r09gjn2f4', 'OBI:0001051', 'pt-l98koluj11', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-xtttky72oh', 'bsc-r6rxtowdgg', 'bs-m8xj37twhd', 'OBI:0001051', 'pt-ljkuzx3y8h', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-y341t447ov', 'bsc-b7q94aowax', 'bs-be24j2t4up', 'OBI:0001051', 'pt-p9wydbuq5q', NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.sample (sample_id, biospecimen_collection_id, parent_sample_id, sample_type, subject_id, availability_status, quantity_number, quantity_unit, access_policy_id, study_id) VALUES ('bs-zznq3y70wq', 'bsc-t2k6bwj9eg', 'bs-n0rtotub0w', 'OBI:0001051', 'pt-undm70vrd3', NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: sample_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-08dyug60bv', 'https://example.org/cam-testdata/small/Sample/s02-f0004-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-0qv6n0y2td', 'https://example.org/cam-testdata/small/Sample/s02-f0011-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-20483amku9', 'https://example.org/cam-testdata/small/Sample/s01-f0012-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-21qpxwci7x', 'https://example.org/cam-testdata/small/Sample/s01-f0011-mother-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-2lujybqhao', 'https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0005-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-3cqvhqxu4b', 'https://example.org/cam-testdata/small/Sample/s01-f0008-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-3d9plqby6e', 'https://example.org/cam-testdata/small/Sample/s01-f0011-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-4738chr6tm', 'https://example.org/cam-testdata/small/Sample/s02-f0004-father-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-4b9ztjfcp5', 'https://example.org/cam-testdata/small/Sample/s01-f0008-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-4ez6za4vnj', 'https://example.org/cam-testdata/small/Sample/s01-f0004-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-5rgzjle102', 'https://example.org/cam-testdata/small/Sample/s02-f0005-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-5yjg25ca69', 'https://example.org/cam-testdata/small/Sample/s02-f0006-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-6jmtt7z870', 'https://example.org/cam-testdata/small/Sample/s02-f0009-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-79nfayxcy4', 'https://example.org/cam-testdata/small/Sample/s02-f0001-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-7i4ai02qm7', 'https://example.org/cam-testdata/small/Sample/s02-f0003-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-88e72vfn35', 'https://example.org/cam-testdata/small/Sample/s01-f0004-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-8ki6aqj1ye', 'https://example.org/cam-testdata/small/Sample/s02-f0012-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-8oa86ma9ot', 'https://example.org/cam-testdata/small/Sample/s02-f0003-father-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-8r09gjn2f4', 'https://example.org/cam-testdata/small/Sample/s02-f0002-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-8w1pmyml8t', 'https://example.org/cam-testdata/small/Sample/s01-f0002-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-8yrxmmgyc3', 'https://example.org/cam-testdata/small/Sample/s02-f0003-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-9c1grrlh6a', 'https://example.org/cam-testdata/small/Sample/s02-f0005-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-9tgznswrol', 'https://example.org/cam-testdata/small/Sample/s01-f0003-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-aq1hmsfl13', 'https://example.org/cam-testdata/small/Sample/s02-f0002-mother-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-be24j2t4up', 'https://example.org/cam-testdata/small/Sample/s01-f0011-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-bm46zush6y', 'https://example.org/cam-testdata/small/Sample/s01-f0003-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-c9m3animcq', 'https://example.org/cam-testdata/small/Sample/s02-f0012-father-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-debyobor67', 'https://example.org/cam-testdata/small/Sample/s02-f0012-mother-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-fgxpylqpw2', 'https://example.org/cam-testdata/small/Sample/s02-f0010-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-fpd4arpkia', 'https://example.org/cam-testdata/small/Sample/s01-f0002-mother-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-fryz5wjfh3', 'https://example.org/cam-testdata/small/Sample/s01-f0010-mother-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-gv857swx92', 'https://example.org/cam-testdata/small/Sample/s01-f0002-mother-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-i68v99tbwy', 'https://example.org/cam-testdata/small/Sample/s01-f0011-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-ienhf20njw', 'https://example.org/cam-testdata/small/Sample/s01-f0009-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-k29u6tlui0', 'https://example.org/cam-testdata/small/Sample/s02-f0009-father-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-lvyp2a2swe', 'https://example.org/cam-testdata/small/Sample/s02-f0004-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-m8xj37twhd', 'https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0011-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-mff31jzxtq', 'https://example.org/cam-testdata/small/Sample/s02-f0004-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-mkwfg60t6o', 'https://example.org/cam-testdata/small/Sample/s01-f0002-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-mmwh4u6xgb', 'https://example.org/cam-testdata/small/Sample/s01-f0006-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-n0rtotub0w', 'https://example.org/cam-testdata/small/Sample/s02-f0002-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-njlq69izu4', 'https://example.org/cam-testdata/small/Sample/s01-f0006-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-o1smndjojs', 'https://example.org/cam-testdata/small/Sample/s02-f0006-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-ownnxjyr9y', 'https://example.org/cam-testdata/small/Sample/s02-f0001-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-p6nwre1wat', 'https://example.org/cam-testdata/small/Sample/s02-f0008-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-po7nbit95v', 'https://example.org/cam-testdata/small/Sample/s01-f0006-father-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-pu48nhp9on', 'https://example.org/cam-testdata/small/Sample/s02-f0008-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-puia6w6tod', 'https://example.org/cam-testdata/small/Sample/s01-f0004-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-pzhds8cdc8', 'https://example.org/cam-testdata/small/Sample/s02-f0003-mother-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-q2nqh2kir8', 'https://example.org/cam-testdata/small/Sample/s02-f0012-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-q5a6b9u1zn', 'https://example.org/cam-testdata/small/Sample/s01-f0012-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-qfaoo63s3j', 'https://example.org/cam-testdata/small/Sample/s02-f0012-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-qm0dlp7ik5', 'https://example.org/cam-testdata/small/Sample/s02-f0010-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-raisncggcv', 'https://example.org/cam-testdata/small/Sample/s02-f0003-father-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-tx6bnw1a0x', 'https://example.org/cam-testdata/small/Sample/s02-f0011-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-v2lr3u155f', 'https://example.org/cam-testdata/small/Sample/s01-f0009-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-v2rl9yqchx', 'https://example.org/cam-testdata/small/Sample/s02-f0012-mother-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-wjfv7ftvkq', 'https://example.org/cam-testdata/small/Sample/s02-f0011-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-x12ulavrim', 'https://example.org/cam-testdata/small/Sample/s02-f0011-father-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-xfa4h8iruu', 'https://example.org/cam-testdata/small/Sample/s01-f0011-mother-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-xl9a6llxio', 'https://example.org/cam-testdata/small/Sample/s02-f0002-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-xtttky72oh', 'https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0011-proband-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-y341t447ov', 'https://example.org/cam-testdata/small/Sample/s01-f0011-father-dna');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-y8mi9al2z2', 'https://example.org/cam-testdata/small/Sample/s02-returning-s01-f0005-proband-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-z08ja02mb2', 'https://example.org/cam-testdata/small/Sample/s02-f0003-mother-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-zgjm1sylgy', 'https://example.org/cam-testdata/small/Sample/s02-f0002-mother-blood');
INSERT INTO cam.sample_external_id (sample_sample_id, external_id) VALUES ('bs-zznq3y70wq', 'https://example.org/cam-testdata/small/Sample/s02-f0002-father-dna');


--
-- Data for Name: sample_processing; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-08dyug60bv', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-20483amku9', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-21qpxwci7x', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-2lujybqhao', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-3cqvhqxu4b', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-4738chr6tm', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-4ez6za4vnj', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-5rgzjle102', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-7i4ai02qm7', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-8oa86ma9ot', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-aq1hmsfl13', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-bm46zush6y', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-c9m3animcq', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-debyobor67', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-fpd4arpkia', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-i68v99tbwy', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-ienhf20njw', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-k29u6tlui0', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-mkwfg60t6o', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-o1smndjojs', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-ownnxjyr9y', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-po7nbit95v', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-pu48nhp9on', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-pzhds8cdc8', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-qfaoo63s3j', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-qm0dlp7ik5', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-tx6bnw1a0x', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-x12ulavrim', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-xl9a6llxio', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-xtttky72oh', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-y341t447ov', 'OBI:0000257');
INSERT INTO cam.sample_processing (sample_sample_id, processing) VALUES ('bs-zznq3y70wq', 'OBI:0000257');


--
-- Data for Name: sample_storage_method; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-08dyug60bv', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-20483amku9', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-21qpxwci7x', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-2lujybqhao', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-3cqvhqxu4b', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-4738chr6tm', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-4ez6za4vnj', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-5rgzjle102', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-6jmtt7z870', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-7i4ai02qm7', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-8oa86ma9ot', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-8w1pmyml8t', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-8yrxmmgyc3', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-9c1grrlh6a', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-aq1hmsfl13', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-bm46zush6y', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-c9m3animcq', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-debyobor67', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-fgxpylqpw2', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-fpd4arpkia', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-i68v99tbwy', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-ienhf20njw', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-k29u6tlui0', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-lvyp2a2swe', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-m8xj37twhd', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-mff31jzxtq', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-mkwfg60t6o', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-mmwh4u6xgb', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-n0rtotub0w', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-njlq69izu4', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-o1smndjojs', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-ownnxjyr9y', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-p6nwre1wat', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-po7nbit95v', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-pu48nhp9on', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-pzhds8cdc8', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-qfaoo63s3j', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-qm0dlp7ik5', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-tx6bnw1a0x', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-x12ulavrim', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-xfa4h8iruu', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-xl9a6llxio', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-xtttky72oh', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-y341t447ov', 'OBI:0000915');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-z08ja02mb2', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-zgjm1sylgy', 'OBI:0000819');
INSERT INTO cam.sample_storage_method (sample_sample_id, storage_method) VALUES ('bs-zznq3y70wq', 'OBI:0000915');


--
-- Data for Name: sequencingassay; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sequencingassay (library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('LIB-S02-F0011-FATHER-HIFI', NULL, false, 'NCIT:C146819', NULL, 4752412, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, NULL, NULL, 'CAMO:0000030', 'di-2r5ffpqdw0', 'OBI:0000626', NULL, 'ad-ml3u7ib0d9', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sequencingassay (library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('LIB-S02-F0008-PROBAND-HIFI', NULL, false, 'NCIT:C146819', NULL, 4260269, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, NULL, NULL, 'CAMO:0000030', 'di-4zl7v0wc9e', 'OBI:0000626', NULL, 'ad-ml3u7ib0d9', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.sequencingassay (library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('LIB-S02-F0002-PROBAND-HIFI', NULL, false, 'NCIT:C146819', NULL, 6000634, true, NULL, NULL, 'loinc:LA26806-2', 'alignment', 'kfdrc-alignment-workflow', 'v2.10.0', NULL, NULL, NULL, 'CAMO:0000030', 'di-rjmh5kyj4e', 'OBI:0000626', NULL, 'ad-ml3u7ib0d9', 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: sequencingassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sequencingassay_external_id (sequencingassay_assay_id, external_id) VALUES ('di-2r5ffpqdw0', 'https://example.org/cam-testdata/small/SequencingAssay/s02-f0011-father-hifi');
INSERT INTO cam.sequencingassay_external_id (sequencingassay_assay_id, external_id) VALUES ('di-4zl7v0wc9e', 'https://example.org/cam-testdata/small/SequencingAssay/s02-f0008-proband-hifi');
INSERT INTO cam.sequencingassay_external_id (sequencingassay_assay_id, external_id) VALUES ('di-rjmh5kyj4e', 'https://example.org/cam-testdata/small/SequencingAssay/s02-f0002-proband-hifi');


--
-- Data for Name: sequencingassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sequencingassay_file_id (sequencingassay_assay_id, file_id_file_id) VALUES ('di-2r5ffpqdw0', 'dr-i5ngklk1au');
INSERT INTO cam.sequencingassay_file_id (sequencingassay_assay_id, file_id_file_id) VALUES ('di-4zl7v0wc9e', 'dr-mkn4epe5c0');
INSERT INTO cam.sequencingassay_file_id (sequencingassay_assay_id, file_id_file_id) VALUES ('di-rjmh5kyj4e', 'dr-yayajfc9i6');


--
-- Data for Name: sequencingassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sequencingassay_sample_id (sequencingassay_assay_id, sample_id_sample_id) VALUES ('di-2r5ffpqdw0', 'bs-x12ulavrim');
INSERT INTO cam.sequencingassay_sample_id (sequencingassay_assay_id, sample_id_sample_id) VALUES ('di-4zl7v0wc9e', 'bs-pu48nhp9on');
INSERT INTO cam.sequencingassay_sample_id (sequencingassay_assay_id, sample_id_sample_id) VALUES ('di-rjmh5kyj4e', 'bs-xl9a6llxio');


--
-- Data for Name: sequencingassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.sequencingassay_subject_id (sequencingassay_assay_id, subject_id_subject_id) VALUES ('di-2r5ffpqdw0', 'pt-3heturwy6c');
INSERT INTO cam.sequencingassay_subject_id (sequencingassay_assay_id, subject_id_subject_id) VALUES ('di-4zl7v0wc9e', 'pt-fhfb8mfhx3');
INSERT INTO cam.sequencingassay_subject_id (sequencingassay_assay_id, subject_id_subject_id) VALUES ('di-rjmh5kyj4e', 'pt-l98koluj11');


--
-- Data for Name: study; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.study (parent_study, study_title, study_code, study_short_name, study_description, website, acknowledgments, citation_statement, do_id, access_policy_id, study_id) VALUES (NULL, 'Old MacDonald''s Farm', 'FARM', NULL, 'Umbrella record for Person links across the farm''s studies. Holds no subjects of its own.', NULL, NULL, NULL, NULL, 'co-4rbnrtd218', 'sd-46ci4zfldo');
INSERT INTO cam.study (parent_study, study_title, study_code, study_short_name, study_description, website, acknowledgments, citation_statement, do_id, access_policy_id, study_id) VALUES ('sd-3s8wpdnf71', 'HumHum Family-Based Camelid Cohort', 'S02', NULL, 'A fictional study of thyroid function in llamas raised on farms around Pasture Point. Each herd is followed with regular visits, and sleep quality is recorded along the way. All participants and data are synthetic.', NULL, NULL, NULL, 'https://doi.org/10.5072/cam-testdata.grdggrel', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.study (parent_study, study_title, study_code, study_short_name, study_description, website, acknowledgments, citation_statement, do_id, access_policy_id, study_id) VALUES (NULL, 'QuackQuack Longitudinal Anatine Initiative', 'S01', NULL, 'A fictional study of sleep quality in ducks raised on farms around Clover Hill. Each paddling is followed with regular visits, and lifespan is recorded along the way. All participants and data are synthetic.', NULL, NULL, NULL, 'https://doi.org/10.5072/cam-testdata.jiktz896', 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: study_contact; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.study_contact (study_study_id, contact_id) VALUES ('sd-2lx98atcp0', 1864588521);
INSERT INTO cam.study_contact (study_study_id, contact_id) VALUES ('sd-3s8wpdnf71', 1474227128);
INSERT INTO cam.study_contact (study_study_id, contact_id) VALUES ('sd-46ci4zfldo', 1474227128);


--
-- Data for Name: study_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.study_external_id (study_study_id, external_id) VALUES ('sd-2lx98atcp0', 'https://example.org/cam-testdata/small/Study/s02');
INSERT INTO cam.study_external_id (study_study_id, external_id) VALUES ('sd-3s8wpdnf71', 'https://example.org/cam-testdata/small/Study/s01');
INSERT INTO cam.study_external_id (study_study_id, external_id) VALUES ('sd-46ci4zfldo', 'https://example.org/cam-testdata/small/Study/farm');


--
-- Data for Name: study_funding_source; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.study_funding_source (study_study_id, funding_source) VALUES ('sd-2lx98atcp0', 'Fictional Foundation for Test Data');
INSERT INTO cam.study_funding_source (study_study_id, funding_source) VALUES ('sd-3s8wpdnf71', 'Fictional Foundation for Test Data');


--
-- Data for Name: study_principal_investigator; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.study_principal_investigator (study_study_id, principal_investigator_id) VALUES ('sd-2lx98atcp0', 126719377);
INSERT INTO cam.study_principal_investigator (study_study_id, principal_investigator_id) VALUES ('sd-3s8wpdnf71', 191685718);
INSERT INTO cam.study_principal_investigator (study_study_id, principal_investigator_id) VALUES ('sd-46ci4zfldo', 191685718);


--
-- Data for Name: study_program; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.study_program (study_study_id, program) VALUES ('sd-2lx98atcp0', 'https://www.nih.gov/include-project');
INSERT INTO cam.study_program (study_study_id, program) VALUES ('sd-3s8wpdnf71', 'https://www.nih.gov/include-project');
INSERT INTO cam.study_program (study_study_id, program) VALUES ('sd-46ci4zfldo', 'https://www.nih.gov/include-project');


--
-- Data for Name: study_publication; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.study_publication (study_study_id, publication_id) VALUES ('sd-2lx98atcp0', 1999918431);
INSERT INTO cam.study_publication (study_study_id, publication_id) VALUES ('sd-3s8wpdnf71', 875054195);


--
-- Data for Name: studymetadata; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.studymetadata (study_id, selection_criteria, vbr_id, expected_number_of_participants, actual_number_of_participants, access_policy_id) VALUES ('sd-2lx98atcp0', NULL, 'or-qldlz7ot0k', 32, 30, 'co-yly4xno8c0');
INSERT INTO cam.studymetadata (study_id, selection_criteria, vbr_id, expected_number_of_participants, actual_number_of_participants, access_policy_id) VALUES ('sd-3s8wpdnf71', NULL, 'or-gi4q7opjnl', 31, 22, 'co-tam2ciyi45');
INSERT INTO cam.studymetadata (study_id, selection_criteria, vbr_id, expected_number_of_participants, actual_number_of_participants, access_policy_id) VALUES ('sd-46ci4zfldo', NULL, NULL, 0, 0, 'co-4rbnrtd218');


--
-- Data for Name: studymetadata_clinical_data_source_type; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.studymetadata_clinical_data_source_type (studymetadata_study_id, clinical_data_source_type) VALUES ('sd-2lx98atcp0', 'CAMO:0000011');
INSERT INTO cam.studymetadata_clinical_data_source_type (studymetadata_study_id, clinical_data_source_type) VALUES ('sd-2lx98atcp0', 'CAMO:0000014');
INSERT INTO cam.studymetadata_clinical_data_source_type (studymetadata_study_id, clinical_data_source_type) VALUES ('sd-3s8wpdnf71', 'CAMO:0000010');
INSERT INTO cam.studymetadata_clinical_data_source_type (studymetadata_study_id, clinical_data_source_type) VALUES ('sd-3s8wpdnf71', 'CAMO:0000011');
INSERT INTO cam.studymetadata_clinical_data_source_type (studymetadata_study_id, clinical_data_source_type) VALUES ('sd-46ci4zfldo', 'CAMO:0000011');


--
-- Data for Name: studymetadata_data_category; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.studymetadata_data_category (studymetadata_study_id, data_category_concept_curie) VALUES ('sd-2lx98atcp0', 'edam:topic_0625');
INSERT INTO cam.studymetadata_data_category (studymetadata_study_id, data_category_concept_curie) VALUES ('sd-2lx98atcp0', 'edam:topic_3673');
INSERT INTO cam.studymetadata_data_category (studymetadata_study_id, data_category_concept_curie) VALUES ('sd-3s8wpdnf71', 'edam:topic_3170');
INSERT INTO cam.studymetadata_data_category (studymetadata_study_id, data_category_concept_curie) VALUES ('sd-3s8wpdnf71', 'edam:topic_3673');
INSERT INTO cam.studymetadata_data_category (studymetadata_study_id, data_category_concept_curie) VALUES ('sd-46ci4zfldo', 'edam:topic_3170');


--
-- Data for Name: studymetadata_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.studymetadata_external_id (studymetadata_study_id, external_id) VALUES ('sd-2lx98atcp0', 'https://example.org/cam-testdata/small/StudyMetadata/s02');
INSERT INTO cam.studymetadata_external_id (studymetadata_study_id, external_id) VALUES ('sd-3s8wpdnf71', 'https://example.org/cam-testdata/small/StudyMetadata/s01');
INSERT INTO cam.studymetadata_external_id (studymetadata_study_id, external_id) VALUES ('sd-46ci4zfldo', 'https://example.org/cam-testdata/small/StudyMetadata/farm');


--
-- Data for Name: studymetadata_participant_lifespan_stage; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.studymetadata_participant_lifespan_stage (studymetadata_study_id, participant_lifespan_stage) VALUES ('sd-2lx98atcp0', 'NCIT:C199314');
INSERT INTO cam.studymetadata_participant_lifespan_stage (studymetadata_study_id, participant_lifespan_stage) VALUES ('sd-2lx98atcp0', 'NCIT:C89345');
INSERT INTO cam.studymetadata_participant_lifespan_stage (studymetadata_study_id, participant_lifespan_stage) VALUES ('sd-3s8wpdnf71', 'NCIT:C89345');
INSERT INTO cam.studymetadata_participant_lifespan_stage (studymetadata_study_id, participant_lifespan_stage) VALUES ('sd-3s8wpdnf71', 'NCIT:C89889');
INSERT INTO cam.studymetadata_participant_lifespan_stage (studymetadata_study_id, participant_lifespan_stage) VALUES ('sd-46ci4zfldo', 'NCIT:C89889');


--
-- Data for Name: studymetadata_research_domain; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.studymetadata_research_domain (studymetadata_study_id, research_domain_concept_curie) VALUES ('sd-2lx98atcp0', 'mesh:D006330');
INSERT INTO cam.studymetadata_research_domain (studymetadata_study_id, research_domain_concept_curie) VALUES ('sd-3s8wpdnf71', 'mesh:D013568');
INSERT INTO cam.studymetadata_research_domain (studymetadata_study_id, research_domain_concept_curie) VALUES ('sd-46ci4zfldo', 'mesh:D001520');


--
-- Data for Name: studymetadata_study_design; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.studymetadata_study_design (studymetadata_study_id, study_design_concept_curie) VALUES ('sd-2lx98atcp0', 'mesh:D008137');
INSERT INTO cam.studymetadata_study_design (studymetadata_study_id, study_design_concept_curie) VALUES ('sd-2lx98atcp0', 'mesh:D016022');
INSERT INTO cam.studymetadata_study_design (studymetadata_study_id, study_design_concept_curie) VALUES ('sd-3s8wpdnf71', 'mesh:D003430');
INSERT INTO cam.studymetadata_study_design (studymetadata_study_id, study_design_concept_curie) VALUES ('sd-3s8wpdnf71', 'mesh:D008137');
INSERT INTO cam.studymetadata_study_design (studymetadata_study_id, study_design_concept_curie) VALUES ('sd-46ci4zfldo', 'mesh:D016022');


--
-- Data for Name: subject; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-0mz8ptoiqy', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-0y0gjl36rz', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-0yxamgf21w', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-1ohce2h4jo', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-223dzfx7g4', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-2px245swmn', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-2qhnztec9g', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-2tcvf9d0mr', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-3746e85sta', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-3heturwy6c', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-455yp3stzr', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-54i7xpb3so', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-6vj8yjqt9f', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-72iwinqiw2', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-8737trkhec', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-89rj8wzflm', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-9gk8jq9c8a', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-9mylk1ozmd', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-a15eslmrz3', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-e1qowyg6qe', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-f39hc6n8dq', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-fhfb8mfhx3', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-g7k8bawahu', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-hmejx0uz9s', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-j86rjc1yiy', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-ju11ude3rq', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-k6m1krw8rg', 'CAMO:0000025', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-l98koluj11', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-ljkuzx3y8h', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-ljv5blx4vb', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-lo3ubn20z3', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-m9q9s4y6en', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-oic36wj8i0', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-onkaogf9n1', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-op1524v7uh', 'CAMO:0000025', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-p8lz6kia0j', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-p9wydbuq5q', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-pkqb7v1zxd', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-q5abjhzige', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-r22hejnzwv', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-r8x9pj0tys', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-rxqwqab2pf', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-sdhpmoh9yq', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-sv38knyk22', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-t3ll8jhskm', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-ti0pzgxycp', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-tyk26seuny', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-undm70vrd3', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-vvn9rj70ad', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-wjcidufzz8', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-x2oc43ni3s', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-xoyf6cflcc', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-yuolgzovn5', 'CAMO:0000024', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subject (subject_id, subject_type, organism_type, access_policy_id, study_id) VALUES ('pt-z07ixekmp1', 'CAMO:0000024', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');


--
-- Data for Name: subject_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-0mz8ptoiqy', 'https://example.org/cam-testdata/small/Subject/s02-f0004-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-0y0gjl36rz', 'https://example.org/cam-testdata/small/Subject/s02-f0002-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-0yxamgf21w', 'https://example.org/cam-testdata/small/Subject/s02-f0007-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-1ohce2h4jo', 'https://example.org/cam-testdata/small/Subject/s02-f0009-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-223dzfx7g4', 'https://example.org/cam-testdata/small/Subject/s01-f0002-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-2px245swmn', 'https://example.org/cam-testdata/small/Subject/s02-f0010-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-2qhnztec9g', 'https://example.org/cam-testdata/small/Subject/s02-f0010-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-2tcvf9d0mr', 'https://example.org/cam-testdata/small/Subject/s02-f0003-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-3746e85sta', 'https://example.org/cam-testdata/small/Subject/s01-f0006-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-3heturwy6c', 'https://example.org/cam-testdata/small/Subject/s02-f0011-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-455yp3stzr', 'https://example.org/cam-testdata/small/Subject/s01-f0011-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-54i7xpb3so', 'https://example.org/cam-testdata/small/Subject/s02-f0011-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-6vj8yjqt9f', 'https://example.org/cam-testdata/small/Subject/s02-f0003-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-72iwinqiw2', 'https://example.org/cam-testdata/small/Subject/s01-f0010-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-8737trkhec', 'https://example.org/cam-testdata/small/Subject/s02-f0011-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-89rj8wzflm', 'https://example.org/cam-testdata/small/Subject/s01-f0008-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-9gk8jq9c8a', 'https://example.org/cam-testdata/small/Subject/s01-f0006-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-9mylk1ozmd', 'https://example.org/cam-testdata/small/Subject/s02-f0003-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-a15eslmrz3', 'https://example.org/cam-testdata/small/Subject/s01-f0004-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-e1qowyg6qe', 'https://example.org/cam-testdata/small/Subject/s01-f0011-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-f39hc6n8dq', 'https://example.org/cam-testdata/small/Subject/s02-f0012-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-fhfb8mfhx3', 'https://example.org/cam-testdata/small/Subject/s02-f0008-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-g7k8bawahu', 'https://example.org/cam-testdata/small/Subject/s02-returning-s01-f0005-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-hmejx0uz9s', 'https://example.org/cam-testdata/small/Subject/s02-f0009-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-j86rjc1yiy', 'https://example.org/cam-testdata/small/Subject/s02-f0012-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-ju11ude3rq', 'https://example.org/cam-testdata/small/Subject/s01-f0005-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-k6m1krw8rg', 'https://example.org/cam-testdata/small/Subject/s01-f0012-sibling');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-l98koluj11', 'https://example.org/cam-testdata/small/Subject/s02-f0002-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-ljkuzx3y8h', 'https://example.org/cam-testdata/small/Subject/s02-returning-s01-f0011-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-ljv5blx4vb', 'https://example.org/cam-testdata/small/Subject/s02-f0006-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-lo3ubn20z3', 'https://example.org/cam-testdata/small/Subject/s01-f0001-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-m9q9s4y6en', 'https://example.org/cam-testdata/small/Subject/s01-f0010-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-oic36wj8i0', 'https://example.org/cam-testdata/small/Subject/s01-f0006-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-onkaogf9n1', 'https://example.org/cam-testdata/small/Subject/s01-f0010-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-op1524v7uh', 'https://example.org/cam-testdata/small/Subject/s02-f0005-sibling');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-p8lz6kia0j', 'https://example.org/cam-testdata/small/Subject/s01-f0002-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-p9wydbuq5q', 'https://example.org/cam-testdata/small/Subject/s01-f0011-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-pkqb7v1zxd', 'https://example.org/cam-testdata/small/Subject/s02-f0006-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-q5abjhzige', 'https://example.org/cam-testdata/small/Subject/s02-f0001-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-r22hejnzwv', 'https://example.org/cam-testdata/small/Subject/s02-f0001-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-r8x9pj0tys', 'https://example.org/cam-testdata/small/Subject/s02-f0009-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-rxqwqab2pf', 'https://example.org/cam-testdata/small/Subject/s01-f0002-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-sdhpmoh9yq', 'https://example.org/cam-testdata/small/Subject/s01-f0004-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-sv38knyk22', 'https://example.org/cam-testdata/small/Subject/s01-f0007-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-t3ll8jhskm', 'https://example.org/cam-testdata/small/Subject/s02-f0001-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-ti0pzgxycp', 'https://example.org/cam-testdata/small/Subject/s01-f0009-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-tyk26seuny', 'https://example.org/cam-testdata/small/Subject/s02-f0004-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-undm70vrd3', 'https://example.org/cam-testdata/small/Subject/s02-f0002-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-vvn9rj70ad', 'https://example.org/cam-testdata/small/Subject/s02-f0005-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-wjcidufzz8', 'https://example.org/cam-testdata/small/Subject/s02-f0012-mother');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-x2oc43ni3s', 'https://example.org/cam-testdata/small/Subject/s01-f0004-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-xoyf6cflcc', 'https://example.org/cam-testdata/small/Subject/s01-f0003-proband');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-yuolgzovn5', 'https://example.org/cam-testdata/small/Subject/s02-f0004-father');
INSERT INTO cam.subject_external_id (subject_subject_id, external_id) VALUES ('pt-z07ixekmp1', 'https://example.org/cam-testdata/small/Subject/s01-f0012-proband');


--
-- Data for Name: subjectassertion; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-07v25k1nxc', 'pt-oic36wj8i0', 'en-ww2ja9pj9i', 'CAMO:0000019', 'CAMO:0000011', 7577, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-0e6mj0pur7', 'pt-pkqb7v1zxd', 'en-7u8yj7j9a2', 'CAMO:0000017', 'CAMO:0000011', NULL, 6815, NULL, NULL, 41.7, NULL, 'ucum:kg/m2', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-0okceq8gjg', 'pt-sv38knyk22', 'en-71pdhbpci8', 'CAMO:0000017', 'CAMO:0000010', 2314, 652, 1540, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-0r346kcct6', 'pt-89rj8wzflm', 'en-bpadpmgmn4', 'CAMO:0000017', 'CAMO:0000014', NULL, 4946, NULL, NULL, 102.6, NULL, 'ucum:cm', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-0s0uft0zh1', 'pt-p8lz6kia0j', 'en-9fepya0v24', 'CAMO:0000017', 'CAMO:0000014', 1288, 212, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-0zq5rwg1js', 'pt-sv38knyk22', 'en-71pdhbpci8', 'CAMO:0000016', 'CAMO:0000014', 2314, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-15cq2qptkv', 'pt-3746e85sta', 'en-qaspjjc6xk', 'CAMO:0000019', 'CAMO:0000011', 9809, 125, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-19oq3nxuu5', 'pt-p9wydbuq5q', 'en-3r27knw98z', 'CAMO:0000017', 'CAMO:0000014', 12492, 5540, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-1gkfv4658t', 'pt-undm70vrd3', 'en-piitsol95e', 'CAMO:0000017', 'CAMO:0000011', 10869, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-2fu8tc9u3d', 'pt-1ohce2h4jo', 'en-3gzh6x06zc', 'CAMO:0000019', 'CAMO:0000014', 18135, 4281, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-2j4z228mgu', 'pt-9mylk1ozmd', NULL, 'CAMO:0000017', 'CAMO:0000010', 1082, 765, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-2o9t6ziazg', 'pt-lo3ubn20z3', 'en-zm09xauzpg', 'CAMO:0000017', 'CAMO:0000011', NULL, 3575, NULL, NULL, 75.3, NULL, 'ucum:kg', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-2t5wknpu1t', 'pt-8737trkhec', 'en-8hv34ena0p', 'CAMO:0000019', 'CAMO:0000014', 10337, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-2th1055nmz', 'pt-q5abjhzige', 'en-fllm9cpfrm', 'CAMO:0000017', 'CAMO:0000014', 17160, 5857, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-39ngxcctf0', 'pt-r8x9pj0tys', NULL, 'CAMO:0000017', 'CAMO:0000014', 11740, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-3pczgmm2wt', 'pt-j86rjc1yiy', 'en-43d39bonyc', 'CAMO:0000019', 'CAMO:0000010', 11671, 9357, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-3q1wqowbls', 'pt-wjcidufzz8', 'en-nv2jnkrhov', 'CAMO:0000019', 'CAMO:0000010', 11482, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-43ksy5k8qe', 'pt-q5abjhzige', 'en-fllm9cpfrm', 'CAMO:0000017', 'CAMO:0000011', 17160, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-4r9dxkahf2', 'pt-sdhpmoh9yq', 'en-4ftj1wn9eu', 'CAMO:0000019', 'CAMO:0000010', 12396, 5299, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-56cuke5l8x', 'pt-sv38knyk22', 'en-wmnvmcugkg', 'CAMO:0000016', 'CAMO:0000014', 1657, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-5df8ksfbaj', 'pt-0yxamgf21w', 'en-u93vrde8oe', 'CAMO:0000019', 'CAMO:0000014', 6212, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-5gf0na3qx6', 'pt-p8lz6kia0j', NULL, 'CAMO:0000019', 'CAMO:0000011', 782, 114, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-5j07z09qcl', 'pt-f39hc6n8dq', 'en-vw8088hbev', 'CAMO:0000016', 'CAMO:0000014', NULL, 620, NULL, NULL, 110.2, NULL, 'ucum:cm', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-5ocwif8f7h', 'pt-72iwinqiw2', 'en-vwr8pv583f', 'CAMO:0000017', 'CAMO:0000014', 9857, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-5p6v69rwhm', 'pt-8737trkhec', 'en-8hv34ena0p', 'CAMO:0000016', 'CAMO:0000010', 10337, 4609, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-5sb1sy59d2', 'pt-2qhnztec9g', 'en-8k56b91q99', 'CAMO:0000016', 'CAMO:0000010', NULL, 4395, NULL, NULL, 25.6, NULL, 'ucum:kg/m2', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-5zzox8519x', 'pt-yuolgzovn5', 'en-462rqvpjnl', 'CAMO:0000017', 'CAMO:0000014', 12183, 824, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-624mh51411', 'pt-g7k8bawahu', 'en-7fmm7lgyl3', 'CAMO:0000016', 'CAMO:0000014', 3247, 3105, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-64w3zhkcw3', 'pt-f39hc6n8dq', 'en-ianln70jil', 'CAMO:0000016', 'CAMO:0000011', 509, 258, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-6lmo0ess49', 'pt-0y0gjl36rz', NULL, 'CAMO:0000017', 'CAMO:0000011', NULL, 13960, NULL, NULL, 51, NULL, 'ucum:cm', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-8hq7l06k88', 'pt-rxqwqab2pf', 'en-5rb4xuwxbw', 'CAMO:0000019', 'CAMO:0000011', 16073, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-8vpra2ayrg', 'pt-ti0pzgxycp', 'en-p7bwjxjr89', 'CAMO:0000016', 'CAMO:0000010', 5732, 3879, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-941d3lg2xt', 'pt-2qhnztec9g', 'en-8k56b91q99', 'CAMO:0000019', 'CAMO:0000010', 4395, 3668, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-9ok8np4pct', 'pt-sdhpmoh9yq', 'en-4ftj1wn9eu', 'CAMO:0000016', 'CAMO:0000014', 12396, 11012, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-9r0gkm9a0v', 'pt-g7k8bawahu', NULL, 'CAMO:0000019', 'CAMO:0000010', 3247, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-9wv520nakf', 'pt-f39hc6n8dq', 'en-ianln70jil', 'CAMO:0000016', 'CAMO:0000014', NULL, 509, NULL, NULL, 3.7, NULL, 'ucum:kg', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-a1mdiqw21i', 'pt-sdhpmoh9yq', 'en-4ftj1wn9eu', 'CAMO:0000016', 'CAMO:0000010', 12396, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-a8n11ck7py', 'pt-r22hejnzwv', NULL, 'CAMO:0000019', 'CAMO:0000011', NULL, 1450, NULL, NULL, 71.3, NULL, 'ucum:kg', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-bivhr56z0q', 'pt-ljv5blx4vb', 'en-zuhsbjz5wa', 'CAMO:0000017', 'CAMO:0000011', 17035, 9709, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-cfpxagn5v4', 'pt-hmejx0uz9s', 'en-uoiadmev43', 'CAMO:0000019', 'CAMO:0000014', NULL, 2504, NULL, NULL, 71.6, NULL, 'ucum:cm', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-cnrubgx669', 'pt-3heturwy6c', 'en-r7bzto7yv0', 'CAMO:0000017', 'CAMO:0000011', 16383, 14203, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-cuc7ut368f', 'pt-ljv5blx4vb', 'en-zuhsbjz5wa', 'CAMO:0000016', 'CAMO:0000014', 17035, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-e1rrc4zryl', 'pt-l98koluj11', 'en-eeg8biszms', 'CAMO:0000016', 'CAMO:0000011', 2706, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-eq5hugzgbc', 'pt-r22hejnzwv', 'en-m7srkh9qay', 'CAMO:0000016', 'CAMO:0000014', 2078, 925, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-esjw78dqrh', 'pt-t3ll8jhskm', 'en-fxlvq5v9oq', 'CAMO:0000016', 'CAMO:0000014', NULL, 11566, NULL, NULL, 107.1, NULL, 'ucum:cm', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-f01pyvexdh', 'pt-e1qowyg6qe', 'en-uy3d597ur6', 'CAMO:0000017', 'CAMO:0000014', NULL, 4950, NULL, NULL, 173.1, NULL, 'ucum:cm', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-fek3o3rksv', 'pt-sdhpmoh9yq', 'en-4ftj1wn9eu', 'CAMO:0000019', 'CAMO:0000011', 12396, 11076, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-fl2ptdrb84', 'pt-wjcidufzz8', 'en-apthh6nh01', 'CAMO:0000016', 'CAMO:0000014', 11937, 3314, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-fquhcpaw0s', 'pt-pkqb7v1zxd', 'en-2e0c9af4hv', 'CAMO:0000017', 'CAMO:0000010', 5931, 3385, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-g0px7jqssh', 'pt-z07ixekmp1', NULL, 'CAMO:0000019', 'CAMO:0000011', 6181, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-h2qtdap1m7', 'pt-0y0gjl36rz', 'en-vm322d7vf8', 'CAMO:0000016', 'CAMO:0000010', 14106, 5001, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-htk7avml6x', 'pt-223dzfx7g4', 'en-dnj7mbpxwy', 'CAMO:0000019', 'CAMO:0000011', 17634, 4693, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-hv17llr2lv', 'pt-g7k8bawahu', 'en-cmnfpzmxej', 'CAMO:0000019', 'CAMO:0000011', 3779, 1628, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-ih2t2v0e6t', 'pt-g7k8bawahu', 'en-7fmm7lgyl3', 'CAMO:0000017', 'CAMO:0000010', NULL, 3247, NULL, NULL, 7, NULL, 'ucum:kg', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-irbaooji7l', 'pt-p8lz6kia0j', 'en-snfsdthc3l', 'CAMO:0000019', 'CAMO:0000014', 782, 767, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-iw1m17fhef', 'pt-r8x9pj0tys', 'en-0ajbzdihrl', 'CAMO:0000019', 'CAMO:0000010', 13312, 13209, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-jj27upzz1q', 'pt-89rj8wzflm', 'en-bpadpmgmn4', 'CAMO:0000019', 'CAMO:0000011', 4946, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-jraowe8b90', 'pt-sdhpmoh9yq', NULL, 'CAMO:0000017', 'CAMO:0000010', NULL, 12396, NULL, NULL, 13, NULL, 'ucum:kg/m2', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-lex7fimy1n', 'pt-p9wydbuq5q', 'en-3r27knw98z', 'CAMO:0000016', 'CAMO:0000011', NULL, 12492, NULL, NULL, 60.4, NULL, 'ucum:cm', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-lvr7yp042d', 'pt-2tcvf9d0mr', NULL, 'CAMO:0000016', 'CAMO:0000011', 17957, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-mu4skpipg9', 'pt-3746e85sta', 'en-qaspjjc6xk', 'CAMO:0000016', 'CAMO:0000014', 9809, 4286, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-n8okp00pmo', 'pt-2px245swmn', 'en-7099746o3f', 'CAMO:0000016', 'CAMO:0000011', NULL, 13074, NULL, NULL, 121.9, NULL, 'ucum:cm', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-nikc1k9awp', 'pt-3746e85sta', NULL, 'CAMO:0000017', 'CAMO:0000014', 9809, 7018, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-nj8g6isnrb', 'pt-0y0gjl36rz', 'en-vm322d7vf8', 'CAMO:0000019', 'CAMO:0000010', NULL, 14106, NULL, NULL, 122.3, NULL, 'ucum:kg', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-nq4g3evmuk', 'pt-0mz8ptoiqy', 'en-spobtehzht', 'CAMO:0000019', 'CAMO:0000011', 17617, 11412, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-nyjs6o9qfw', 'pt-2qhnztec9g', 'en-8k56b91q99', 'CAMO:0000017', 'CAMO:0000014', 4395, 3124, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-o77ffqj9yp', 'pt-pkqb7v1zxd', 'en-zpk2a5e9x0', 'CAMO:0000017', 'CAMO:0000010', 6618, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-ol5qernx3h', 'pt-x2oc43ni3s', 'en-fzvv6gtysy', 'CAMO:0000017', 'CAMO:0000010', NULL, 3282, NULL, NULL, 12.1, NULL, 'ucum:kg', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-ptf2wu7x70', 'pt-hmejx0uz9s', 'en-n43dh26vft', 'CAMO:0000016', 'CAMO:0000011', 2113, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-q11pz25xjt', 'pt-rxqwqab2pf', 'en-5rb4xuwxbw', 'CAMO:0000017', 'CAMO:0000010', 16073, 9118, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-r0xke2o5t0', 'pt-0y0gjl36rz', 'en-0yzxa17due', 'CAMO:0000017', 'CAMO:0000011', 13960, 529, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-rql34wy0vs', 'pt-2tcvf9d0mr', 'en-j4tyrlcsdx', 'CAMO:0000017', 'CAMO:0000010', NULL, 18205, NULL, NULL, 30.3, NULL, 'ucum:kg/m2', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-sq9wxvt5qd', 'pt-onkaogf9n1', 'en-aguhbqalry', 'CAMO:0000019', 'CAMO:0000011', 4694, 2448, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-sulm1z02ef', 'pt-onkaogf9n1', 'en-aguhbqalry', 'CAMO:0000016', 'CAMO:0000014', NULL, 4694, NULL, NULL, 36.1, NULL, 'ucum:kg/m2', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-txfn4v2b9k', 'pt-1ohce2h4jo', 'en-3gzh6x06zc', 'CAMO:0000016', 'CAMO:0000014', 18135, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-tyjzteh4t3', 'pt-0y0gjl36rz', 'en-0yzxa17due', 'CAMO:0000019', 'CAMO:0000014', NULL, 13960, NULL, NULL, 127.6, NULL, 'ucum:kg', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-u2sp9zacus', 'pt-e1qowyg6qe', 'en-uy3d597ur6', 'CAMO:0000016', 'CAMO:0000014', NULL, 4950, NULL, NULL, 117.8, NULL, 'ucum:cm', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-u3cv6g91yn', 'pt-vvn9rj70ad', 'en-iuq1y5pok6', 'CAMO:0000016', 'CAMO:0000014', 4567, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-ubrbx6q6xi', 'pt-tyk26seuny', 'en-33pjcj2zyr', 'CAMO:0000019', 'CAMO:0000014', NULL, 4886, NULL, NULL, 144.2, NULL, 'ucum:cm', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-uieesu2hpm', 'pt-hmejx0uz9s', 'en-uoiadmev43', 'CAMO:0000017', 'CAMO:0000011', 2504, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-vzkq4zuefe', 'pt-54i7xpb3so', 'en-qartmoyz85', 'CAMO:0000019', 'CAMO:0000010', NULL, 4715, NULL, NULL, 146.9, NULL, 'ucum:kg', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-whg2cuw90l', 'pt-2qhnztec9g', 'en-8k56b91q99', 'CAMO:0000016', 'CAMO:0000010', 4395, 2990, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-wuv1f67ft6', 'pt-223dzfx7g4', NULL, 'CAMO:0000019', 'CAMO:0000014', NULL, 17634, NULL, NULL, 68.4, NULL, 'ucum:cm', NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-xa73tbpyx3', 'pt-x2oc43ni3s', 'en-fzvv6gtysy', 'CAMO:0000017', 'CAMO:0000011', 3282, 269, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-xbt5jd77l3', 'pt-hmejx0uz9s', NULL, 'CAMO:0000016', 'CAMO:0000014', NULL, 1690, NULL, NULL, 31.5, NULL, 'ucum:kg', NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-xfo2wc2xv5', 'pt-g7k8bawahu', 'en-cmnfpzmxej', 'CAMO:0000017', 'CAMO:0000011', 3779, 3093, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-xzea0tg5nn', 'pt-455yp3stzr', NULL, 'CAMO:0000017', 'CAMO:0000014', 8651, 7834, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-y6owd4p9jf', 'pt-tyk26seuny', 'en-jeiqsk3o75', 'CAMO:0000019', 'CAMO:0000011', 6009, 4531, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-yap6f4l0fa', 'pt-r8x9pj0tys', 'en-7b47r8p2wu', 'CAMO:0000016', 'CAMO:0000011', 12183, 6617, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-ycsswekqji', 'pt-ti0pzgxycp', 'en-p7bwjxjr89', 'CAMO:0000017', 'CAMO:0000010', 5732, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-yi5ioecqje', 'pt-xoyf6cflcc', 'en-hty32ttirv', 'CAMO:0000016', 'CAMO:0000010', 5145, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-ykf3jetwvd', 'pt-g7k8bawahu', 'en-7fmm7lgyl3', 'CAMO:0000019', 'CAMO:0000010', 3247, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-ypnbvvn2kj', 'pt-p8lz6kia0j', 'en-snfsdthc3l', 'CAMO:0000019', 'CAMO:0000011', 782, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-z5aoibr9md', 'pt-6vj8yjqt9f', 'en-wk37ruji9h', 'CAMO:0000017', 'CAMO:0000014', 10108, 5913, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-zlpaom14md', 'pt-sdhpmoh9yq', 'en-4ftj1wn9eu', 'CAMO:0000016', 'CAMO:0000014', 12396, 5026, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-zonwncqlsv', 'pt-3746e85sta', 'en-qaspjjc6xk', 'CAMO:0000019', 'CAMO:0000014', 9809, 5642, NULL, NULL, NULL, NULL, NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.subjectassertion (assertion_id, subject_id, encounter_id, asserter_type, assertion_source_type, age_at_assertion, age_at_event, age_at_resolution, concept_source, value_number, value_source, value_unit, value_unit_source, access_policy_id, study_id) VALUES ('ob-zxkwmvdrni', 'pt-2qhnztec9g', 'en-8k56b91q99', 'CAMO:0000016', 'CAMO:0000010', 4395, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: subjectassertion_concept; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-07v25k1nxc', 'MONDO:0008608');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-0e6mj0pur7', 'loinc:39156-5');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-0okceq8gjg', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-0r346kcct6', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-0s0uft0zh1', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-0zq5rwg1js', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-15cq2qptkv', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-19oq3nxuu5', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-1gkfv4658t', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-2fu8tc9u3d', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-2j4z228mgu', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-2o9t6ziazg', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-2t5wknpu1t', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-2th1055nmz', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-39ngxcctf0', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-3pczgmm2wt', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-3q1wqowbls', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-43ksy5k8qe', 'HP:0001629');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-4r9dxkahf2', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-56cuke5l8x', 'HP:0001629');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-5df8ksfbaj', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-5gf0na3qx6', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-5j07z09qcl', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-5ocwif8f7h', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-5p6v69rwhm', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-5sb1sy59d2', 'loinc:39156-5');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-5zzox8519x', 'MONDO:0008608');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-624mh51411', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-64w3zhkcw3', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-6lmo0ess49', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-8hq7l06k88', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-8vpra2ayrg', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-941d3lg2xt', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-9ok8np4pct', 'MONDO:0008608');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-9r0gkm9a0v', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-9wv520nakf', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-a1mdiqw21i', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-a8n11ck7py', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-bivhr56z0q', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-cfpxagn5v4', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-cnrubgx669', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-cuc7ut368f', 'HP:0001629');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-e1rrc4zryl', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-eq5hugzgbc', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-esjw78dqrh', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-f01pyvexdh', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-fek3o3rksv', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-fl2ptdrb84', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-fquhcpaw0s', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-g0px7jqssh', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-h2qtdap1m7', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-htk7avml6x', 'HP:0001629');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-hv17llr2lv', 'HP:0001629');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-ih2t2v0e6t', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-irbaooji7l', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-iw1m17fhef', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-jj27upzz1q', 'MONDO:0008608');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-jraowe8b90', 'loinc:39156-5');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-lex7fimy1n', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-lvr7yp042d', 'MONDO:0008608');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-mu4skpipg9', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-n8okp00pmo', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-nikc1k9awp', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-nj8g6isnrb', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-nq4g3evmuk', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-nyjs6o9qfw', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-o77ffqj9yp', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-ol5qernx3h', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-ptf2wu7x70', 'HP:0001629');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-q11pz25xjt', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-r0xke2o5t0', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-rql34wy0vs', 'loinc:39156-5');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-sq9wxvt5qd', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-sulm1z02ef', 'loinc:39156-5');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-txfn4v2b9k', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-tyjzteh4t3', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-u2sp9zacus', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-u3cv6g91yn', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-ubrbx6q6xi', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-uieesu2hpm', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-vzkq4zuefe', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-whg2cuw90l', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-wuv1f67ft6', 'loinc:8302-2');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-xa73tbpyx3', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-xbt5jd77l3', 'loinc:29463-7');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-xfo2wc2xv5', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-xzea0tg5nn', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-y6owd4p9jf', 'HP:0000821');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-yap6f4l0fa', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-ycsswekqji', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-yi5ioecqje', 'HP:0001252');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-ykf3jetwvd', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-ypnbvvn2kj', 'MONDO:0002070');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-z5aoibr9md', 'HP:0006695');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-zlpaom14md', 'HP:0030148');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-zonwncqlsv', 'HP:0001631');
INSERT INTO cam.subjectassertion_concept (subjectassertion_assertion_id, concept_concept_curie) VALUES ('ob-zxkwmvdrni', 'HP:0001631');


--
-- Data for Name: subjectassertion_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-07v25k1nxc', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-0e6mj0pur7', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-0okceq8gjg', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0007-proband-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-0r346kcct6', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0008-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-0s0uft0zh1', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-0zq5rwg1js', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0007-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-15cq2qptkv', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-19oq3nxuu5', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-father-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-1gkfv4658t', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-2fu8tc9u3d', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-2j4z228mgu', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-2o9t6ziazg', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0001-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-2t5wknpu1t', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-2th1055nmz', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-39ngxcctf0', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-father-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-3pczgmm2wt', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-3q1wqowbls', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-43ksy5k8qe', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-4r9dxkahf2', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a4');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-56cuke5l8x', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0007-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-5df8ksfbaj', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0007-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-5gf0na3qx6', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a4');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-5j07z09qcl', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-5ocwif8f7h', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0010-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-5p6v69rwhm', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-5sb1sy59d2', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-5zzox8519x', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-624mh51411', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a5');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-64w3zhkcw3', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-proband-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-6lmo0ess49', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a4');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-8hq7l06k88', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-8vpra2ayrg', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0009-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-941d3lg2xt', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-9ok8np4pct', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-9r0gkm9a0v', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a4');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-9wv520nakf', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-a1mdiqw21i', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-a8n11ck7py', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-bivhr56z0q', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-cfpxagn5v4', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a4');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-cnrubgx669', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-cuc7ut368f', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-e1rrc4zryl', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-eq5hugzgbc', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-esjw78dqrh', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0001-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-f01pyvexdh', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-fek3o3rksv', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-fl2ptdrb84', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0012-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-fquhcpaw0s', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-g0px7jqssh', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0012-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-h2qtdap1m7', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-htk7avml6x', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-hv17llr2lv', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a6');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-ih2t2v0e6t', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-irbaooji7l', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-iw1m17fhef', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-jj27upzz1q', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0008-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-jraowe8b90', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a5');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-lex7fimy1n', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-lvr7yp042d', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-mu4skpipg9', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-n8okp00pmo', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-nikc1k9awp', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-nj8g6isnrb', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a5');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-nq4g3evmuk', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-nyjs6o9qfw', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a5');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-o77ffqj9yp', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0006-proband-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-ol5qernx3h', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-ptf2wu7x70', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-q11pz25xjt', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-r0xke2o5t0', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-rql34wy0vs', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-mother-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-sq9wxvt5qd', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0010-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-sulm1z02ef', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0010-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-txfn4v2b9k', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-tyjzteh4t3', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0002-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-u2sp9zacus', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-u3cv6g91yn', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0005-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-ubrbx6q6xi', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-uieesu2hpm', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-vzkq4zuefe', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0011-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-whg2cuw90l', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-wuv1f67ft6', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-father-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-xa73tbpyx3', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-xbt5jd77l3', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-xfo2wc2xv5', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-xzea0tg5nn', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0011-mother-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-y6owd4p9jf', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0004-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-yap6f4l0fa', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0009-father-a3');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-ycsswekqji', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0009-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-yi5ioecqje', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0003-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-ykf3jetwvd', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-returning-s01-f0005-proband-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-ypnbvvn2kj', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0002-proband-a2');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-z5aoibr9md', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0003-father-a1');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-zlpaom14md', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0004-father-a6');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-zonwncqlsv', 'https://example.org/cam-testdata/small/SubjectAssertion/s01-f0006-mother-a4');
INSERT INTO cam.subjectassertion_external_id (subjectassertion_assertion_id, external_id) VALUES ('ob-zxkwmvdrni', 'https://example.org/cam-testdata/small/SubjectAssertion/s02-f0010-proband-a4');


--
-- Data for Name: subjectassertion_value_concept; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-07v25k1nxc', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-0okceq8gjg', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-0s0uft0zh1', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-0zq5rwg1js', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-15cq2qptkv', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-19oq3nxuu5', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-1gkfv4658t', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-2fu8tc9u3d', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-2j4z228mgu', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-2t5wknpu1t', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-2th1055nmz', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-39ngxcctf0', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-3pczgmm2wt', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-3q1wqowbls', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-43ksy5k8qe', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-4r9dxkahf2', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-56cuke5l8x', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-5df8ksfbaj', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-5gf0na3qx6', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-5ocwif8f7h', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-5p6v69rwhm', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-5zzox8519x', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-624mh51411', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-64w3zhkcw3', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-8hq7l06k88', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-8vpra2ayrg', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-941d3lg2xt', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-9ok8np4pct', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-9r0gkm9a0v', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-a1mdiqw21i', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-bivhr56z0q', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-cnrubgx669', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-cuc7ut368f', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-e1rrc4zryl', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-eq5hugzgbc', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-fek3o3rksv', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-fl2ptdrb84', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-fquhcpaw0s', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-g0px7jqssh', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-h2qtdap1m7', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-htk7avml6x', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-hv17llr2lv', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-irbaooji7l', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-iw1m17fhef', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-jj27upzz1q', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-lvr7yp042d', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-mu4skpipg9', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-nikc1k9awp', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-nq4g3evmuk', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-nyjs6o9qfw', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-o77ffqj9yp', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-ptf2wu7x70', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-q11pz25xjt', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-r0xke2o5t0', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-sq9wxvt5qd', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-txfn4v2b9k', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-u3cv6g91yn', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-uieesu2hpm', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-whg2cuw90l', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-xa73tbpyx3', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-xfo2wc2xv5', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-xzea0tg5nn', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-y6owd4p9jf', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-yap6f4l0fa', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-ycsswekqji', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-yi5ioecqje', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-ykf3jetwvd', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-ypnbvvn2kj', 'snomedct:410516002');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-z5aoibr9md', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-zlpaom14md', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-zonwncqlsv', 'snomedct:410515003');
INSERT INTO cam.subjectassertion_value_concept (subjectassertion_assertion_id, value_concept_concept_curie) VALUES ('ob-zxkwmvdrni', 'snomedct:410516002');


--
-- Data for Name: synonym; Type: TABLE DATA; Schema: cam; Owner: -
--



--
-- Data for Name: transcriptomicsassay; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S01-F0006-FATHER-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 99373471, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'HWJWRDSXY', 2, NULL, 'di-06jca3xq42', 'OBI:0003090', NULL, 'ad-x5ubww6slu', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S02-F0003-PROBAND-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 52258683, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'H8H5ZDSXY', 4, NULL, 'di-2izmbwf21i', 'OBI:0003090', NULL, 'ad-1yrfxczm23', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S01-F0012-PROBAND-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 78362192, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'H3H4ZDSXY', 1, NULL, 'di-5t9wtg4dfn', 'OBI:0003090', NULL, 'ad-x5ubww6slu', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S02-F0004-FATHER-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 86507410, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'HK56DDSXY', 2, NULL, 'di-crasecn9p2', 'OBI:0003090', NULL, 'ad-1yrfxczm23', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S01-F0002-PROBAND-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 81685858, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'H4VU9DSXY', 3, NULL, 'di-eg9up5x700', 'OBI:0003090', NULL, 'ad-x5ubww6slu', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S01-F0011-MOTHER-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 93112580, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'HJHVKDSXY', 1, NULL, 'di-k59lmfshxk', 'OBI:0003090', NULL, 'ad-x5ubww6slu', 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S02-F0010-PROBAND-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 70603727, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'H9PC1DSXY', 4, NULL, 'di-nvwow0b3rz', 'OBI:0003090', NULL, 'ad-1yrfxczm23', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S02-RETURNING-S01-F0005-PROBAND-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 85398268, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'HUX2CDSXY', 1, NULL, 'di-o7cll5v0dg', 'OBI:0003090', NULL, 'ad-1yrfxczm23', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S02-F0003-MOTHER-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 98880638, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'H2RQXDSXY', 2, NULL, 'di-pl0j3oioax', 'OBI:0003090', NULL, 'ad-1yrfxczm23', 'co-yly4xno8c0', 'sd-2lx98atcp0');
INSERT INTO cam.transcriptomicsassay (library_strand, library_selection, library_name, experiment_strategy, is_paired_end, platform, instrument_model, total_reads, is_adapter_trimmed, adapter_sequencing, quality_scale, reference_genome, workflow_type, workflow_tool, workflow_version, workflow_endpoint, flow_cell, lane_number, sequencing_mode, assay_id, assay_type, assay_source, activity_definition_id, access_policy_id, study_id) VALUES ('NCIT:C150428', 'NCIT:C163988', 'LIB-S02-F0011-PROBAND-RNASEQ', 'NCIT:C192768', true, 'NCIT:C146817', 'OBI:0002129', 64726719, true, NULL, NULL, 'loinc:LA26806-2', 'rna-seq', 'kfdrc-rnaseq-workflow', 'v4.0.0', NULL, 'HJ91CDSXY', 2, NULL, 'di-v4fhtfkke0', 'OBI:0003090', NULL, 'ad-1yrfxczm23', 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: transcriptomicsassay_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-06jca3xq42', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0006-father-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-2izmbwf21i', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0003-proband-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-5t9wtg4dfn', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0012-proband-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-crasecn9p2', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0004-father-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-eg9up5x700', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0002-proband-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-k59lmfshxk', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s01-f0011-mother-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-nvwow0b3rz', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0010-proband-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-o7cll5v0dg', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-returning-s01-f0005-proband-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-pl0j3oioax', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0003-mother-rnaseq');
INSERT INTO cam.transcriptomicsassay_external_id (transcriptomicsassay_assay_id, external_id) VALUES ('di-v4fhtfkke0', 'https://example.org/cam-testdata/small/TranscriptomicsAssay/s02-f0011-proband-rnaseq');


--
-- Data for Name: transcriptomicsassay_file_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-06jca3xq42', 'dr-p5qqgqi01e');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-2izmbwf21i', 'dr-fb5r2gqpkq');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-5t9wtg4dfn', 'dr-rqz27f28ok');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-crasecn9p2', 'dr-a646k39w4v');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-eg9up5x700', 'dr-4i1ocaghm9');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-k59lmfshxk', 'dr-r0ne5bv7k4');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-nvwow0b3rz', 'dr-z2ep1dtny2');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-o7cll5v0dg', 'dr-1edr5zycs7');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-pl0j3oioax', 'dr-lb7czn3uvn');
INSERT INTO cam.transcriptomicsassay_file_id (transcriptomicsassay_assay_id, file_id_file_id) VALUES ('di-v4fhtfkke0', 'dr-yfikl8pkvb');


--
-- Data for Name: transcriptomicsassay_sample_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-06jca3xq42', 'bs-mmwh4u6xgb');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-2izmbwf21i', 'bs-8yrxmmgyc3');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-5t9wtg4dfn', 'bs-q5a6b9u1zn');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-crasecn9p2', 'bs-lvyp2a2swe');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-eg9up5x700', 'bs-8w1pmyml8t');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-k59lmfshxk', 'bs-xfa4h8iruu');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-nvwow0b3rz', 'bs-fgxpylqpw2');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-o7cll5v0dg', 'bs-y8mi9al2z2');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-pl0j3oioax', 'bs-z08ja02mb2');
INSERT INTO cam.transcriptomicsassay_sample_id (transcriptomicsassay_assay_id, sample_id_sample_id) VALUES ('di-v4fhtfkke0', 'bs-wjfv7ftvkq');


--
-- Data for Name: transcriptomicsassay_subject_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-06jca3xq42', 'pt-9gk8jq9c8a');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-2izmbwf21i', 'pt-9mylk1ozmd');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-5t9wtg4dfn', 'pt-z07ixekmp1');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-crasecn9p2', 'pt-yuolgzovn5');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-eg9up5x700', 'pt-p8lz6kia0j');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-k59lmfshxk', 'pt-455yp3stzr');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-nvwow0b3rz', 'pt-2qhnztec9g');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-o7cll5v0dg', 'pt-g7k8bawahu');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-pl0j3oioax', 'pt-2tcvf9d0mr');
INSERT INTO cam.transcriptomicsassay_subject_id (transcriptomicsassay_assay_id, subject_id_subject_id) VALUES ('di-v4fhtfkke0', 'pt-54i7xpb3so');


--
-- Data for Name: virtualbiorepository; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.virtualbiorepository (vbr_id, name, institution, website, vbr_readme, access_policy_id, study_id) VALUES ('or-gi4q7opjnl', 'Barnstead Cold Storage Shed', 'Sunny Acres Feline Research Cooperative', NULL, NULL, 'co-tam2ciyi45', 'sd-3s8wpdnf71');
INSERT INTO cam.virtualbiorepository (vbr_id, name, institution, website, vbr_readme, access_policy_id, study_id) VALUES ('or-qldlz7ot0k', 'Willow Creek Sample Silo', 'Millpond Institute of Feline Studies', NULL, NULL, 'co-yly4xno8c0', 'sd-2lx98atcp0');


--
-- Data for Name: virtualbiorepository_contact; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.virtualbiorepository_contact (virtualbiorepository_vbr_id, contact_id) VALUES ('or-gi4q7opjnl', 1474227128);
INSERT INTO cam.virtualbiorepository_contact (virtualbiorepository_vbr_id, contact_id) VALUES ('or-qldlz7ot0k', 1864588521);


--
-- Data for Name: virtualbiorepository_external_id; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.virtualbiorepository_external_id (virtualbiorepository_vbr_id, external_id) VALUES ('or-gi4q7opjnl', 'https://example.org/cam-testdata/small/VirtualBiorepository/s01-vbr');
INSERT INTO cam.virtualbiorepository_external_id (virtualbiorepository_vbr_id, external_id) VALUES ('or-qldlz7ot0k', 'https://example.org/cam-testdata/small/VirtualBiorepository/s02-vbr');


--
-- Data for Name: vocabulary; Type: TABLE DATA; Schema: cam; Owner: -
--

INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('CAMO', 'Common Access Model Ontology', 'http://purl.obolibrary.org/obo/CAMO_', NULL, 'http://purl.obolibrary.org/obo/CAMO', 'Organized terms in support of a shared data model.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('CDCREC', 'CDC Rec', 'https://cdc.gov#', NULL, 'urn:oid:2.16.840.1.113883.6.238', 'The U.S. Centers for Disease Control and Prevention (CDC) has prepared a code set for use in coding race and ethnicity data. This code set is based on current federal standards for classifying data on race and ethnicity, specifically the minimum race and ethnicity categories defined by the U.S. Office of Management and Budget (OMB) and a more detailed set of race and ethnicity categories maintained by the U.S. Bureau of the Census (BC).', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('DUO', 'Data Use Ontology', 'http://purl.obolibrary.org/obo/DUO_', NULL, 'http://purl.obolibrary.org/obo/duo.owl', 'DUO is an ontology which represent data use conditions.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('HP', 'Human Phenotype Ontology', 'http://purl.obolibrary.org/obo/HP_', NULL, 'http://purl.obolibrary.org/obo/hp.owl', 'The Human Phenotype Ontology (HPO) aims to provide a standardized vocabulary of phenotypic abnormalities encountered in human disease. Each term in the HPO describes a phenotypic abnormality, such as atrial septal defect. The HPO is currently being developed using the medical literature, Orphanet, DECIPHER, and OMIM.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('KIN', 'KIN - The Family History Relations Ontology', 'http://purl.org/ga4gh/kin.owl#KIN_', NULL, 'http://purl.org/ga4gh/kin.owl', 'KIN is a family relations ontology developed as part of the Global Alliance for Genomics and Health Pedigree Standard project. It allows using an OWL reasoner to automatically validate a family history graph and infer new relations.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('MONDO', 'Mondo Disease Ontology', 'http://purl.obolibrary.org/obo/MONDO_', NULL, 'http://purl.obolibrary.org/obo/mondo.owl', 'The Mondo Disease Ontology (Mondo) aims to harmonize disease definitions across the world.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('MS', 'Mass spectrometry ontology', 'http://purl.obolibrary.org/obo/MS_', NULL, 'http://purl.obolibrary.org/obo/ms.owl', 'The PSI-Mass Spectrometry (MS) CV contains all the terms used in the PSI MS-related data standards. The CV contains a logical hierarchical structure to ensure ease of maintenance and the development of software that makes use of complex semantics. The CV contains terms required for a complete description of an MS analysis pipeline used in proteomics, including sample labeling, digestion enzymes, instrumentation parts and parameters, software used for identification and quantification of peptides/proteins and the parameters and scores used to determine their significance.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('NCIT', 'National Cancer Institute Thesaurus', 'http://purl.obolibrary.org/obo/NCIT_', NULL, 'http://purl.obolibrary.org/obo/ncit.owl', 'NCI Thesaurus (NCIt) provides reference terminology covering vocabulary for clinical care, translational and basic research, and public information and administrative activities, providing a stable and unique identification code.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('OBI', 'Ontology for Biomedical Investigations', 'http://purl.obolibrary.org/obo/OBI_', NULL, 'http://purl.obolibrary.org/obo/obi.owl', 'The Ontology for Biomedical Investigations (OBI) project is developing an integrated ontology for the description of biological and clinical investigations. The ontology will represent the design of an investigation, the protocols and instrumentation used, the material used, the data generated and the type analysis performed on it. Currently OBI is being built under the Basic Formal Ontology (BFO).', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('UBERON', 'Uber Anatomy Ontology', 'http://purl.obolibrary.org/obo/UBERON_', NULL, 'http://purl.obolibrary.org/obo/uberon.owl', 'Uberon is an integrated cross-species anatomy ontology representing a variety of entities classified according to traditional anatomical criteria such as structure, function and developmental lineage. The ontology includes comprehensive relationships to taxon-specific anatomical ontologies, allowing integration of functional, phenotype and expression data.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('edam', 'EDAM Ontology', 'http://edamontology.org/', NULL, 'http://edamontology.org/', 'EDAM is an ontology of general bioinformatics concepts, including topics, data types, formats, identifiers and operations. EDAM provides a controlled vocabulary for the description, in semantic terms, of things such as: web services (e.g. WSDL files), applications, tool collections and packages, work-benches and workflow software, databases and ontologies, XSD data schema and data objects, data syntax and file formats, web portals and pages, resource catalogues and documents (such as scientific publications).', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('loinc', 'Logical Observation Identifiers Names and Codes', 'https://loinc.org/rdf/', NULL, 'http://loinc.org', 'The international standard for identifying health measurements, observations, and documents.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('mesh', 'Medical Subject Headings', 'http://id.nlm.nih.gov/mesh/', NULL, 'http://terminology.hl7.org/CodeSystem/MSH', 'MeSH (Medical Subject Headings) is the National Library of Medicine''s controlled vocabulary thesaurus. It consists of sets of terms naming descriptors in a hierarchical structure that permits searching at various levels of specificity. This thesaurus is used by NLM for indexing articles from biomedical journals, cataloguing of books, documents, etc.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('snomedct', 'Systematized Nomenclature of Medicine - Clinical Terms', 'http://snomed.info/id/', NULL, 'http://snomed.info/sct', 'SNOMED CT (Systematized Nomenclature of Medicine -- Clinical Terms), is a systematically organized computer processable collection of medical terminology covering most areas of clinical information such as diseases, findings, procedures, microorganisms, pharmaceuticals, etc.', NULL, NULL);
INSERT INTO cam.vocabulary (vocabulary_prefix, name, vocabulary_uri, vocabulary_id, fhir_system, description, version, vocabulary_source) VALUES ('ucum', 'Unified Code for Units of Measure', 'https://units-of-measurement.org/', NULL, 'http://unitsofmeasure.org', 'Unified Code for Units of Measure (UCUM) is a code system intended to include all units of measures being contemporarily used in international science, engineering, and business.', NULL, NULL);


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

