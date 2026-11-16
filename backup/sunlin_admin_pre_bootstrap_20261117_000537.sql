--
-- PostgreSQL database dump
--

\restrict VerEu3tBbTv9yTCzmZEBNhe0EPTKvvcsanBqmd7rqX4hfKNL1BAfNkddugIKwjB

-- Dumped from database version 18.6 (Ubuntu 18.6-0ubuntu0.26.04.1)
-- Dumped by pg_dump version 18.6 (Ubuntu 18.6-0ubuntu0.26.04.1)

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: sunlin_admin
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO sunlin_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: act_evt_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_evt_log (
    log_nr_ integer NOT NULL,
    type_ character varying(64),
    proc_def_id_ character varying(64),
    proc_inst_id_ character varying(64),
    execution_id_ character varying(64),
    task_id_ character varying(64),
    time_stamp_ timestamp without time zone NOT NULL,
    user_id_ character varying(255),
    data_ bytea,
    lock_owner_ character varying(255),
    lock_time_ timestamp without time zone,
    is_processed_ smallint DEFAULT 0
);


ALTER TABLE public.act_evt_log OWNER TO sunlin_admin;

--
-- Name: act_evt_log_log_nr__seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.act_evt_log_log_nr__seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.act_evt_log_log_nr__seq OWNER TO sunlin_admin;

--
-- Name: act_evt_log_log_nr__seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sunlin_admin
--

ALTER SEQUENCE public.act_evt_log_log_nr__seq OWNED BY public.act_evt_log.log_nr_;


--
-- Name: act_ge_bytearray; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ge_bytearray (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    name_ character varying(255),
    deployment_id_ character varying(64),
    bytes_ bytea,
    generated_ boolean
);


ALTER TABLE public.act_ge_bytearray OWNER TO sunlin_admin;

--
-- Name: act_ge_property; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ge_property (
    name_ character varying(64) NOT NULL,
    value_ character varying(300),
    rev_ integer
);


ALTER TABLE public.act_ge_property OWNER TO sunlin_admin;

--
-- Name: act_hi_actinst; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_actinst (
    id_ character varying(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_def_id_ character varying(64) NOT NULL,
    proc_inst_id_ character varying(64) NOT NULL,
    execution_id_ character varying(64) NOT NULL,
    act_id_ character varying(255) NOT NULL,
    task_id_ character varying(64),
    call_proc_inst_id_ character varying(64),
    act_name_ character varying(255),
    act_type_ character varying(255) NOT NULL,
    assignee_ character varying(255),
    completed_by_ character varying(255),
    start_time_ timestamp without time zone NOT NULL,
    end_time_ timestamp without time zone,
    transaction_order_ integer,
    duration_ bigint,
    delete_reason_ character varying(4000),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_hi_actinst OWNER TO sunlin_admin;

--
-- Name: act_hi_attachment; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_attachment (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    user_id_ character varying(255),
    name_ character varying(255),
    description_ character varying(4000),
    type_ character varying(255),
    task_id_ character varying(64),
    proc_inst_id_ character varying(64),
    url_ character varying(4000),
    content_id_ character varying(64),
    time_ timestamp without time zone
);


ALTER TABLE public.act_hi_attachment OWNER TO sunlin_admin;

--
-- Name: act_hi_comment; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_comment (
    id_ character varying(64) NOT NULL,
    type_ character varying(255),
    time_ timestamp without time zone NOT NULL,
    user_id_ character varying(255),
    task_id_ character varying(64),
    proc_inst_id_ character varying(64),
    action_ character varying(255),
    message_ character varying(4000),
    full_msg_ bytea
);


ALTER TABLE public.act_hi_comment OWNER TO sunlin_admin;

--
-- Name: act_hi_detail; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_detail (
    id_ character varying(64) NOT NULL,
    type_ character varying(255) NOT NULL,
    proc_inst_id_ character varying(64),
    execution_id_ character varying(64),
    task_id_ character varying(64),
    act_inst_id_ character varying(64),
    name_ character varying(255) NOT NULL,
    var_type_ character varying(64),
    rev_ integer,
    time_ timestamp without time zone NOT NULL,
    bytearray_id_ character varying(64),
    double_ double precision,
    long_ bigint,
    text_ character varying(4000),
    text2_ character varying(4000)
);


ALTER TABLE public.act_hi_detail OWNER TO sunlin_admin;

--
-- Name: act_hi_entitylink; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_entitylink (
    id_ character varying(64) NOT NULL,
    link_type_ character varying(255),
    create_time_ timestamp without time zone,
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    parent_element_id_ character varying(255),
    ref_scope_id_ character varying(255),
    ref_scope_type_ character varying(255),
    ref_scope_definition_id_ character varying(255),
    root_scope_id_ character varying(255),
    root_scope_type_ character varying(255),
    hierarchy_type_ character varying(255)
);


ALTER TABLE public.act_hi_entitylink OWNER TO sunlin_admin;

--
-- Name: act_hi_identitylink; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_identitylink (
    id_ character varying(64) NOT NULL,
    group_id_ character varying(255),
    type_ character varying(255),
    user_id_ character varying(255),
    task_id_ character varying(64),
    create_time_ timestamp without time zone,
    proc_inst_id_ character varying(64),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255)
);


ALTER TABLE public.act_hi_identitylink OWNER TO sunlin_admin;

--
-- Name: act_hi_procinst; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_procinst (
    id_ character varying(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_inst_id_ character varying(64) NOT NULL,
    business_key_ character varying(255),
    proc_def_id_ character varying(64) NOT NULL,
    start_time_ timestamp without time zone NOT NULL,
    end_time_ timestamp without time zone,
    duration_ bigint,
    start_user_id_ character varying(255),
    start_act_id_ character varying(255),
    end_act_id_ character varying(255),
    super_process_instance_id_ character varying(64),
    delete_reason_ character varying(4000),
    tenant_id_ character varying(255) DEFAULT ''::character varying,
    name_ character varying(255),
    callback_id_ character varying(255),
    callback_type_ character varying(255),
    reference_id_ character varying(255),
    reference_type_ character varying(255),
    propagated_stage_inst_id_ character varying(255),
    business_status_ character varying(255),
    end_user_id_ character varying(255),
    state_ character varying(255)
);


ALTER TABLE public.act_hi_procinst OWNER TO sunlin_admin;

--
-- Name: act_hi_taskinst; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_taskinst (
    id_ character varying(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_def_id_ character varying(64),
    task_def_id_ character varying(64),
    task_def_key_ character varying(255),
    proc_inst_id_ character varying(64),
    execution_id_ character varying(64),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    propagated_stage_inst_id_ character varying(255),
    state_ character varying(255),
    name_ character varying(255),
    parent_task_id_ character varying(64),
    description_ character varying(4000),
    owner_ character varying(255),
    assignee_ character varying(255),
    start_time_ timestamp without time zone NOT NULL,
    in_progress_time_ timestamp without time zone,
    in_progress_started_by_ character varying(255),
    claim_time_ timestamp without time zone,
    claimed_by_ character varying(255),
    suspended_time_ timestamp without time zone,
    suspended_by_ character varying(255),
    end_time_ timestamp without time zone,
    completed_by_ character varying(255),
    duration_ bigint,
    delete_reason_ character varying(4000),
    priority_ integer,
    in_progress_due_date_ timestamp without time zone,
    due_date_ timestamp without time zone,
    form_key_ character varying(255),
    category_ character varying(255),
    tenant_id_ character varying(255) DEFAULT ''::character varying,
    last_updated_time_ timestamp without time zone
);


ALTER TABLE public.act_hi_taskinst OWNER TO sunlin_admin;

--
-- Name: act_hi_tsk_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_tsk_log (
    id_ integer NOT NULL,
    type_ character varying(64),
    task_id_ character varying(64) NOT NULL,
    time_stamp_ timestamp without time zone NOT NULL,
    user_id_ character varying(255),
    data_ character varying(4000),
    execution_id_ character varying(64),
    proc_inst_id_ character varying(64),
    proc_def_id_ character varying(64),
    scope_id_ character varying(255),
    scope_definition_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_hi_tsk_log OWNER TO sunlin_admin;

--
-- Name: act_hi_tsk_log_id__seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.act_hi_tsk_log_id__seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.act_hi_tsk_log_id__seq OWNER TO sunlin_admin;

--
-- Name: act_hi_tsk_log_id__seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sunlin_admin
--

ALTER SEQUENCE public.act_hi_tsk_log_id__seq OWNED BY public.act_hi_tsk_log.id_;


--
-- Name: act_hi_varinst; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_hi_varinst (
    id_ character varying(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_inst_id_ character varying(64),
    execution_id_ character varying(64),
    task_id_ character varying(64),
    name_ character varying(255) NOT NULL,
    var_type_ character varying(100),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    bytearray_id_ character varying(64),
    double_ double precision,
    long_ bigint,
    text_ character varying(4000),
    text2_ character varying(4000),
    meta_info_ character varying(4000),
    create_time_ timestamp without time zone,
    last_updated_time_ timestamp without time zone
);


ALTER TABLE public.act_hi_varinst OWNER TO sunlin_admin;

--
-- Name: act_id_bytearray; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_bytearray (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    name_ character varying(255),
    bytes_ bytea
);


ALTER TABLE public.act_id_bytearray OWNER TO sunlin_admin;

--
-- Name: act_id_group; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_group (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    name_ character varying(255),
    type_ character varying(255)
);


ALTER TABLE public.act_id_group OWNER TO sunlin_admin;

--
-- Name: act_id_info; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_info (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    user_id_ character varying(64),
    type_ character varying(64),
    key_ character varying(255),
    value_ character varying(255),
    password_ bytea,
    parent_id_ character varying(255)
);


ALTER TABLE public.act_id_info OWNER TO sunlin_admin;

--
-- Name: act_id_membership; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_membership (
    user_id_ character varying(64) NOT NULL,
    group_id_ character varying(64) NOT NULL
);


ALTER TABLE public.act_id_membership OWNER TO sunlin_admin;

--
-- Name: act_id_priv; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_priv (
    id_ character varying(64) NOT NULL,
    name_ character varying(255) NOT NULL
);


ALTER TABLE public.act_id_priv OWNER TO sunlin_admin;

--
-- Name: act_id_priv_mapping; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_priv_mapping (
    id_ character varying(64) NOT NULL,
    priv_id_ character varying(64) NOT NULL,
    user_id_ character varying(255),
    group_id_ character varying(255)
);


ALTER TABLE public.act_id_priv_mapping OWNER TO sunlin_admin;

--
-- Name: act_id_property; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_property (
    name_ character varying(64) NOT NULL,
    value_ character varying(300),
    rev_ integer
);


ALTER TABLE public.act_id_property OWNER TO sunlin_admin;

--
-- Name: act_id_token; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_token (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    token_value_ character varying(255),
    token_date_ timestamp without time zone,
    ip_address_ character varying(255),
    user_agent_ character varying(255),
    user_id_ character varying(255),
    token_data_ character varying(2000)
);


ALTER TABLE public.act_id_token OWNER TO sunlin_admin;

--
-- Name: act_id_user; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_id_user (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    first_ character varying(255),
    last_ character varying(255),
    display_name_ character varying(255),
    email_ character varying(255),
    pwd_ character varying(255),
    picture_id_ character varying(64),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_id_user OWNER TO sunlin_admin;

--
-- Name: act_procdef_info; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_procdef_info (
    id_ character varying(64) NOT NULL,
    proc_def_id_ character varying(64) NOT NULL,
    rev_ integer,
    info_json_id_ character varying(64)
);


ALTER TABLE public.act_procdef_info OWNER TO sunlin_admin;

--
-- Name: act_re_deployment; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_re_deployment (
    id_ character varying(64) NOT NULL,
    name_ character varying(255),
    category_ character varying(255),
    key_ character varying(255),
    tenant_id_ character varying(255) DEFAULT ''::character varying,
    deploy_time_ timestamp without time zone,
    derived_from_ character varying(64),
    derived_from_root_ character varying(64),
    parent_deployment_id_ character varying(255),
    engine_version_ character varying(255)
);


ALTER TABLE public.act_re_deployment OWNER TO sunlin_admin;

--
-- Name: act_re_model; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_re_model (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    name_ character varying(255),
    key_ character varying(255),
    category_ character varying(255),
    create_time_ timestamp without time zone,
    last_update_time_ timestamp without time zone,
    version_ integer,
    meta_info_ character varying(4000),
    deployment_id_ character varying(64),
    editor_source_value_id_ character varying(64),
    editor_source_extra_value_id_ character varying(64),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_re_model OWNER TO sunlin_admin;

--
-- Name: act_re_procdef; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_re_procdef (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    category_ character varying(255),
    name_ character varying(255),
    key_ character varying(255) NOT NULL,
    version_ integer NOT NULL,
    deployment_id_ character varying(64),
    resource_name_ character varying(4000),
    dgrm_resource_name_ character varying(4000),
    description_ character varying(4000),
    has_start_form_key_ boolean,
    has_graphical_notation_ boolean,
    suspension_state_ integer,
    tenant_id_ character varying(255) DEFAULT ''::character varying,
    derived_from_ character varying(64),
    derived_from_root_ character varying(64),
    derived_version_ integer DEFAULT 0 NOT NULL,
    engine_version_ character varying(255)
);


ALTER TABLE public.act_re_procdef OWNER TO sunlin_admin;

--
-- Name: act_ru_actinst; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_actinst (
    id_ character varying(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_def_id_ character varying(64) NOT NULL,
    proc_inst_id_ character varying(64) NOT NULL,
    execution_id_ character varying(64) NOT NULL,
    act_id_ character varying(255) NOT NULL,
    task_id_ character varying(64),
    call_proc_inst_id_ character varying(64),
    act_name_ character varying(255),
    act_type_ character varying(255) NOT NULL,
    assignee_ character varying(255),
    completed_by_ character varying(255),
    start_time_ timestamp without time zone NOT NULL,
    end_time_ timestamp without time zone,
    duration_ bigint,
    transaction_order_ integer,
    delete_reason_ character varying(4000),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_actinst OWNER TO sunlin_admin;

--
-- Name: act_ru_deadletter_job; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_deadletter_job (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    category_ character varying(255),
    type_ character varying(255) NOT NULL,
    exclusive_ boolean,
    execution_id_ character varying(64),
    process_instance_id_ character varying(64),
    proc_def_id_ character varying(64),
    element_id_ character varying(255),
    element_name_ character varying(255),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    correlation_id_ character varying(255),
    exception_stack_id_ character varying(64),
    exception_msg_ character varying(4000),
    duedate_ timestamp without time zone,
    repeat_ character varying(255),
    handler_type_ character varying(255),
    handler_cfg_ character varying(4000),
    custom_values_id_ character varying(64),
    create_time_ timestamp without time zone,
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_deadletter_job OWNER TO sunlin_admin;

--
-- Name: act_ru_entitylink; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_entitylink (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    create_time_ timestamp without time zone,
    link_type_ character varying(255),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    parent_element_id_ character varying(255),
    ref_scope_id_ character varying(255),
    ref_scope_type_ character varying(255),
    ref_scope_definition_id_ character varying(255),
    root_scope_id_ character varying(255),
    root_scope_type_ character varying(255),
    hierarchy_type_ character varying(255)
);


ALTER TABLE public.act_ru_entitylink OWNER TO sunlin_admin;

--
-- Name: act_ru_event_subscr; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_event_subscr (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    event_type_ character varying(255) NOT NULL,
    event_name_ character varying(255),
    execution_id_ character varying(64),
    proc_inst_id_ character varying(64),
    activity_id_ character varying(64),
    configuration_ character varying(255),
    created_ timestamp without time zone NOT NULL,
    proc_def_id_ character varying(64),
    sub_scope_id_ character varying(64),
    scope_id_ character varying(64),
    scope_definition_id_ character varying(64),
    scope_definition_key_ character varying(255),
    scope_type_ character varying(64),
    lock_time_ timestamp without time zone,
    lock_owner_ character varying(255),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_event_subscr OWNER TO sunlin_admin;

--
-- Name: act_ru_execution; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_execution (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    proc_inst_id_ character varying(64),
    business_key_ character varying(255),
    parent_id_ character varying(64),
    proc_def_id_ character varying(64),
    super_exec_ character varying(64),
    root_proc_inst_id_ character varying(64),
    act_id_ character varying(255),
    is_active_ boolean,
    is_concurrent_ boolean,
    is_scope_ boolean,
    is_event_scope_ boolean,
    is_mi_root_ boolean,
    suspension_state_ integer,
    cached_ent_state_ integer,
    tenant_id_ character varying(255) DEFAULT ''::character varying,
    name_ character varying(255),
    start_act_id_ character varying(255),
    start_time_ timestamp without time zone,
    start_user_id_ character varying(255),
    lock_time_ timestamp without time zone,
    lock_owner_ character varying(255),
    is_count_enabled_ boolean,
    evt_subscr_count_ integer,
    task_count_ integer,
    job_count_ integer,
    timer_job_count_ integer,
    susp_job_count_ integer,
    deadletter_job_count_ integer,
    external_worker_job_count_ integer,
    var_count_ integer,
    id_link_count_ integer,
    callback_id_ character varying(255),
    callback_type_ character varying(255),
    reference_id_ character varying(255),
    reference_type_ character varying(255),
    propagated_stage_inst_id_ character varying(255),
    business_status_ character varying(255)
);


ALTER TABLE public.act_ru_execution OWNER TO sunlin_admin;

--
-- Name: act_ru_external_job; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_external_job (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    category_ character varying(255),
    type_ character varying(255) NOT NULL,
    lock_exp_time_ timestamp without time zone,
    lock_owner_ character varying(255),
    exclusive_ boolean,
    execution_id_ character varying(64),
    process_instance_id_ character varying(64),
    proc_def_id_ character varying(64),
    element_id_ character varying(255),
    element_name_ character varying(255),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    correlation_id_ character varying(255),
    retries_ integer,
    exception_stack_id_ character varying(64),
    exception_msg_ character varying(4000),
    duedate_ timestamp without time zone,
    repeat_ character varying(255),
    handler_type_ character varying(255),
    handler_cfg_ character varying(4000),
    custom_values_id_ character varying(64),
    create_time_ timestamp without time zone,
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_external_job OWNER TO sunlin_admin;

--
-- Name: act_ru_history_job; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_history_job (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    lock_exp_time_ timestamp without time zone,
    lock_owner_ character varying(255),
    retries_ integer,
    exception_stack_id_ character varying(64),
    exception_msg_ character varying(4000),
    handler_type_ character varying(255),
    handler_cfg_ character varying(4000),
    custom_values_id_ character varying(64),
    adv_handler_cfg_id_ character varying(64),
    create_time_ timestamp without time zone,
    scope_type_ character varying(255),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_history_job OWNER TO sunlin_admin;

--
-- Name: act_ru_identitylink; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_identitylink (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    group_id_ character varying(255),
    type_ character varying(255),
    user_id_ character varying(255),
    task_id_ character varying(64),
    proc_inst_id_ character varying(64),
    proc_def_id_ character varying(64),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255)
);


ALTER TABLE public.act_ru_identitylink OWNER TO sunlin_admin;

--
-- Name: act_ru_job; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_job (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    category_ character varying(255),
    type_ character varying(255) NOT NULL,
    lock_exp_time_ timestamp without time zone,
    lock_owner_ character varying(255),
    exclusive_ boolean,
    execution_id_ character varying(64),
    process_instance_id_ character varying(64),
    proc_def_id_ character varying(64),
    element_id_ character varying(255),
    element_name_ character varying(255),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    correlation_id_ character varying(255),
    retries_ integer,
    exception_stack_id_ character varying(64),
    exception_msg_ character varying(4000),
    duedate_ timestamp without time zone,
    repeat_ character varying(255),
    handler_type_ character varying(255),
    handler_cfg_ character varying(4000),
    custom_values_id_ character varying(64),
    create_time_ timestamp without time zone,
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_job OWNER TO sunlin_admin;

--
-- Name: act_ru_suspended_job; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_suspended_job (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    category_ character varying(255),
    type_ character varying(255) NOT NULL,
    exclusive_ boolean,
    execution_id_ character varying(64),
    process_instance_id_ character varying(64),
    proc_def_id_ character varying(64),
    element_id_ character varying(255),
    element_name_ character varying(255),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    correlation_id_ character varying(255),
    retries_ integer,
    exception_stack_id_ character varying(64),
    exception_msg_ character varying(4000),
    duedate_ timestamp without time zone,
    repeat_ character varying(255),
    handler_type_ character varying(255),
    handler_cfg_ character varying(4000),
    custom_values_id_ character varying(64),
    create_time_ timestamp without time zone,
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_suspended_job OWNER TO sunlin_admin;

--
-- Name: act_ru_task; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_task (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    execution_id_ character varying(64),
    proc_inst_id_ character varying(64),
    proc_def_id_ character varying(64),
    task_def_id_ character varying(64),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    propagated_stage_inst_id_ character varying(255),
    state_ character varying(255),
    name_ character varying(255),
    parent_task_id_ character varying(64),
    description_ character varying(4000),
    task_def_key_ character varying(255),
    owner_ character varying(255),
    assignee_ character varying(255),
    delegation_ character varying(64),
    priority_ integer,
    create_time_ timestamp without time zone,
    in_progress_time_ timestamp without time zone,
    in_progress_started_by_ character varying(255),
    claim_time_ timestamp without time zone,
    claimed_by_ character varying(255),
    suspended_time_ timestamp without time zone,
    suspended_by_ character varying(255),
    in_progress_due_date_ timestamp without time zone,
    due_date_ timestamp without time zone,
    category_ character varying(255),
    suspension_state_ integer,
    tenant_id_ character varying(255) DEFAULT ''::character varying,
    form_key_ character varying(255),
    is_count_enabled_ boolean,
    var_count_ integer,
    id_link_count_ integer,
    sub_task_count_ integer
);


ALTER TABLE public.act_ru_task OWNER TO sunlin_admin;

--
-- Name: act_ru_timer_job; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_timer_job (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    category_ character varying(255),
    type_ character varying(255) NOT NULL,
    lock_exp_time_ timestamp without time zone,
    lock_owner_ character varying(255),
    exclusive_ boolean,
    execution_id_ character varying(64),
    process_instance_id_ character varying(64),
    proc_def_id_ character varying(64),
    element_id_ character varying(255),
    element_name_ character varying(255),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    scope_definition_id_ character varying(255),
    correlation_id_ character varying(255),
    retries_ integer,
    exception_stack_id_ character varying(64),
    exception_msg_ character varying(4000),
    duedate_ timestamp without time zone,
    repeat_ character varying(255),
    handler_type_ character varying(255),
    handler_cfg_ character varying(4000),
    custom_values_id_ character varying(64),
    create_time_ timestamp without time zone,
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.act_ru_timer_job OWNER TO sunlin_admin;

--
-- Name: act_ru_variable; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.act_ru_variable (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    type_ character varying(255) NOT NULL,
    name_ character varying(255) NOT NULL,
    execution_id_ character varying(64),
    proc_inst_id_ character varying(64),
    task_id_ character varying(64),
    scope_id_ character varying(255),
    sub_scope_id_ character varying(255),
    scope_type_ character varying(255),
    bytearray_id_ character varying(64),
    double_ double precision,
    long_ bigint,
    text_ character varying(4000),
    text2_ character varying(4000),
    meta_info_ character varying(4000)
);


ALTER TABLE public.act_ru_variable OWNER TO sunlin_admin;

--
-- Name: dual; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.dual (
    id smallint
);


ALTER TABLE public.dual OWNER TO sunlin_admin;

--
-- Name: TABLE dual; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.dual IS '数据库连接的表';


--
-- Name: flw_channel_definition; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.flw_channel_definition (
    id_ character varying(255) NOT NULL,
    name_ character varying(255),
    version_ integer,
    key_ character varying(255),
    category_ character varying(255),
    type_ character varying(255),
    implementation_ character varying(255),
    deployment_id_ character varying(255),
    create_time_ timestamp(3) without time zone,
    tenant_id_ character varying(255),
    resource_name_ character varying(255),
    description_ character varying(255)
);


ALTER TABLE public.flw_channel_definition OWNER TO sunlin_admin;

--
-- Name: flw_event_definition; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.flw_event_definition (
    id_ character varying(255) NOT NULL,
    name_ character varying(255),
    version_ integer,
    key_ character varying(255),
    category_ character varying(255),
    deployment_id_ character varying(255),
    tenant_id_ character varying(255),
    resource_name_ character varying(255),
    description_ character varying(255)
);


ALTER TABLE public.flw_event_definition OWNER TO sunlin_admin;

--
-- Name: flw_event_deployment; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.flw_event_deployment (
    id_ character varying(255) NOT NULL,
    name_ character varying(255),
    category_ character varying(255),
    deploy_time_ timestamp(3) without time zone,
    tenant_id_ character varying(255),
    parent_deployment_id_ character varying(255)
);


ALTER TABLE public.flw_event_deployment OWNER TO sunlin_admin;

--
-- Name: flw_event_resource; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.flw_event_resource (
    id_ character varying(255) NOT NULL,
    name_ character varying(255),
    deployment_id_ character varying(255),
    resource_bytes_ bytea
);


ALTER TABLE public.flw_event_resource OWNER TO sunlin_admin;

--
-- Name: flw_ru_batch; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.flw_ru_batch (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    type_ character varying(64) NOT NULL,
    search_key_ character varying(255),
    search_key2_ character varying(255),
    create_time_ timestamp without time zone NOT NULL,
    complete_time_ timestamp without time zone,
    status_ character varying(255),
    batch_doc_id_ character varying(64),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.flw_ru_batch OWNER TO sunlin_admin;

--
-- Name: flw_ru_batch_part; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.flw_ru_batch_part (
    id_ character varying(64) NOT NULL,
    rev_ integer,
    batch_id_ character varying(64),
    type_ character varying(64) NOT NULL,
    scope_id_ character varying(64),
    sub_scope_id_ character varying(64),
    scope_type_ character varying(64),
    search_key_ character varying(255),
    search_key2_ character varying(255),
    create_time_ timestamp without time zone NOT NULL,
    complete_time_ timestamp without time zone,
    status_ character varying(255),
    result_doc_id_ character varying(64),
    tenant_id_ character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.flw_ru_batch_part OWNER TO sunlin_admin;

--
-- Name: infra_api_access_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_api_access_log (
    id bigint NOT NULL,
    trace_id character varying(64) DEFAULT ''::character varying NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name character varying(50) NOT NULL,
    request_method character varying(16) DEFAULT ''::character varying NOT NULL,
    request_url character varying(255) DEFAULT ''::character varying NOT NULL,
    request_params text,
    response_body text,
    user_ip character varying(50) NOT NULL,
    user_agent character varying(512) NOT NULL,
    operate_module character varying(50) DEFAULT NULL::character varying,
    operate_name character varying(50) DEFAULT NULL::character varying,
    operate_type smallint DEFAULT 0,
    begin_time timestamp without time zone NOT NULL,
    end_time timestamp without time zone NOT NULL,
    duration integer NOT NULL,
    result_code integer DEFAULT 0 NOT NULL,
    result_msg character varying(512) DEFAULT ''::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_api_access_log OWNER TO sunlin_admin;

--
-- Name: TABLE infra_api_access_log; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_api_access_log IS 'API 访问日志表';


--
-- Name: COLUMN infra_api_access_log.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.id IS '日志主键';


--
-- Name: COLUMN infra_api_access_log.trace_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.trace_id IS '链路追踪编号';


--
-- Name: COLUMN infra_api_access_log.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.user_id IS '用户编号';


--
-- Name: COLUMN infra_api_access_log.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.user_type IS '用户类型';


--
-- Name: COLUMN infra_api_access_log.application_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.application_name IS '应用名';


--
-- Name: COLUMN infra_api_access_log.request_method; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.request_method IS '请求方法名';


--
-- Name: COLUMN infra_api_access_log.request_url; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.request_url IS '请求地址';


--
-- Name: COLUMN infra_api_access_log.request_params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.request_params IS '请求参数';


--
-- Name: COLUMN infra_api_access_log.response_body; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.response_body IS '响应结果';


--
-- Name: COLUMN infra_api_access_log.user_ip; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.user_ip IS '用户 IP';


--
-- Name: COLUMN infra_api_access_log.user_agent; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.user_agent IS '浏览器 UA';


--
-- Name: COLUMN infra_api_access_log.operate_module; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.operate_module IS '操作模块';


--
-- Name: COLUMN infra_api_access_log.operate_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.operate_name IS '操作名';


--
-- Name: COLUMN infra_api_access_log.operate_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.operate_type IS '操作分类';


--
-- Name: COLUMN infra_api_access_log.begin_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.begin_time IS '开始请求时间';


--
-- Name: COLUMN infra_api_access_log.end_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.end_time IS '结束请求时间';


--
-- Name: COLUMN infra_api_access_log.duration; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.duration IS '执行时长';


--
-- Name: COLUMN infra_api_access_log.result_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.result_code IS '结果码';


--
-- Name: COLUMN infra_api_access_log.result_msg; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.result_msg IS '结果提示';


--
-- Name: COLUMN infra_api_access_log.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.creator IS '创建者';


--
-- Name: COLUMN infra_api_access_log.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.create_time IS '创建时间';


--
-- Name: COLUMN infra_api_access_log.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.updater IS '更新者';


--
-- Name: COLUMN infra_api_access_log.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.update_time IS '更新时间';


--
-- Name: COLUMN infra_api_access_log.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.deleted IS '是否删除';


--
-- Name: COLUMN infra_api_access_log.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_access_log.tenant_id IS '租户编号';


--
-- Name: infra_api_access_log_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_api_access_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_api_access_log_seq OWNER TO sunlin_admin;

--
-- Name: infra_api_error_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_api_error_log (
    id bigint NOT NULL,
    trace_id character varying(64) NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name character varying(50) NOT NULL,
    request_method character varying(16) NOT NULL,
    request_url character varying(255) NOT NULL,
    request_params character varying(8000) NOT NULL,
    user_ip character varying(50) NOT NULL,
    user_agent character varying(512) NOT NULL,
    exception_time timestamp without time zone NOT NULL,
    exception_name character varying(128) DEFAULT ''::character varying NOT NULL,
    exception_message text NOT NULL,
    exception_root_cause_message text NOT NULL,
    exception_stack_trace text NOT NULL,
    exception_class_name character varying(512) NOT NULL,
    exception_file_name character varying(512) NOT NULL,
    exception_method_name character varying(512) NOT NULL,
    exception_line_number integer NOT NULL,
    process_status smallint NOT NULL,
    process_time timestamp without time zone,
    process_user_id integer DEFAULT 0,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_api_error_log OWNER TO sunlin_admin;

--
-- Name: TABLE infra_api_error_log; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_api_error_log IS '系统异常日志';


--
-- Name: COLUMN infra_api_error_log.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.id IS '编号';


--
-- Name: COLUMN infra_api_error_log.trace_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.trace_id IS '链路追踪编号';


--
-- Name: COLUMN infra_api_error_log.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.user_id IS '用户编号';


--
-- Name: COLUMN infra_api_error_log.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.user_type IS '用户类型';


--
-- Name: COLUMN infra_api_error_log.application_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.application_name IS '应用名';


--
-- Name: COLUMN infra_api_error_log.request_method; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.request_method IS '请求方法名';


--
-- Name: COLUMN infra_api_error_log.request_url; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.request_url IS '请求地址';


--
-- Name: COLUMN infra_api_error_log.request_params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.request_params IS '请求参数';


--
-- Name: COLUMN infra_api_error_log.user_ip; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.user_ip IS '用户 IP';


--
-- Name: COLUMN infra_api_error_log.user_agent; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.user_agent IS '浏览器 UA';


--
-- Name: COLUMN infra_api_error_log.exception_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_time IS '异常发生时间';


--
-- Name: COLUMN infra_api_error_log.exception_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_name IS '异常名';


--
-- Name: COLUMN infra_api_error_log.exception_message; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_message IS '异常导致的消息';


--
-- Name: COLUMN infra_api_error_log.exception_root_cause_message; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_root_cause_message IS '异常导致的根消息';


--
-- Name: COLUMN infra_api_error_log.exception_stack_trace; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_stack_trace IS '异常的栈轨迹';


--
-- Name: COLUMN infra_api_error_log.exception_class_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_class_name IS '异常发生的类全名';


--
-- Name: COLUMN infra_api_error_log.exception_file_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_file_name IS '异常发生的类文件';


--
-- Name: COLUMN infra_api_error_log.exception_method_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_method_name IS '异常发生的方法名';


--
-- Name: COLUMN infra_api_error_log.exception_line_number; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.exception_line_number IS '异常发生的方法所在行';


--
-- Name: COLUMN infra_api_error_log.process_status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.process_status IS '处理状态';


--
-- Name: COLUMN infra_api_error_log.process_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.process_time IS '处理时间';


--
-- Name: COLUMN infra_api_error_log.process_user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.process_user_id IS '处理用户编号';


--
-- Name: COLUMN infra_api_error_log.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.creator IS '创建者';


--
-- Name: COLUMN infra_api_error_log.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.create_time IS '创建时间';


--
-- Name: COLUMN infra_api_error_log.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.updater IS '更新者';


--
-- Name: COLUMN infra_api_error_log.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.update_time IS '更新时间';


--
-- Name: COLUMN infra_api_error_log.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.deleted IS '是否删除';


--
-- Name: COLUMN infra_api_error_log.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_api_error_log.tenant_id IS '租户编号';


--
-- Name: infra_api_error_log_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_api_error_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_api_error_log_seq OWNER TO sunlin_admin;

--
-- Name: infra_codegen_column; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_codegen_column (
    id bigint NOT NULL,
    table_id bigint NOT NULL,
    column_name character varying(200) NOT NULL,
    data_type character varying(100) NOT NULL,
    column_comment character varying(500) NOT NULL,
    nullable boolean NOT NULL,
    primary_key boolean NOT NULL,
    ordinal_position integer NOT NULL,
    java_type character varying(32) NOT NULL,
    java_field character varying(64) NOT NULL,
    dict_type character varying(200) DEFAULT ''::character varying,
    example character varying(64) DEFAULT NULL::character varying,
    create_operation boolean NOT NULL,
    update_operation boolean NOT NULL,
    list_operation boolean NOT NULL,
    list_operation_condition character varying(32) DEFAULT '='::character varying NOT NULL,
    list_operation_result boolean NOT NULL,
    html_type character varying(32) NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_codegen_column OWNER TO sunlin_admin;

--
-- Name: TABLE infra_codegen_column; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_codegen_column IS '代码生成表字段定义';


--
-- Name: COLUMN infra_codegen_column.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.id IS '编号';


--
-- Name: COLUMN infra_codegen_column.table_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.table_id IS '表编号';


--
-- Name: COLUMN infra_codegen_column.column_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.column_name IS '字段名';


--
-- Name: COLUMN infra_codegen_column.data_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.data_type IS '字段类型';


--
-- Name: COLUMN infra_codegen_column.column_comment; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.column_comment IS '字段描述';


--
-- Name: COLUMN infra_codegen_column.nullable; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.nullable IS '是否允许为空';


--
-- Name: COLUMN infra_codegen_column.primary_key; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.primary_key IS '是否主键';


--
-- Name: COLUMN infra_codegen_column.ordinal_position; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.ordinal_position IS '排序';


--
-- Name: COLUMN infra_codegen_column.java_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.java_type IS 'Java 属性类型';


--
-- Name: COLUMN infra_codegen_column.java_field; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.java_field IS 'Java 属性名';


--
-- Name: COLUMN infra_codegen_column.dict_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.dict_type IS '字典类型';


--
-- Name: COLUMN infra_codegen_column.example; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.example IS '数据示例';


--
-- Name: COLUMN infra_codegen_column.create_operation; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.create_operation IS '是否为 Create 创建操作的字段';


--
-- Name: COLUMN infra_codegen_column.update_operation; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.update_operation IS '是否为 Update 更新操作的字段';


--
-- Name: COLUMN infra_codegen_column.list_operation; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.list_operation IS '是否为 List 查询操作的字段';


--
-- Name: COLUMN infra_codegen_column.list_operation_condition; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.list_operation_condition IS 'List 查询操作的条件类型';


--
-- Name: COLUMN infra_codegen_column.list_operation_result; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.list_operation_result IS '是否为 List 查询操作的返回字段';


--
-- Name: COLUMN infra_codegen_column.html_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.html_type IS '显示类型';


--
-- Name: COLUMN infra_codegen_column.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.creator IS '创建者';


--
-- Name: COLUMN infra_codegen_column.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.create_time IS '创建时间';


--
-- Name: COLUMN infra_codegen_column.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.updater IS '更新者';


--
-- Name: COLUMN infra_codegen_column.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.update_time IS '更新时间';


--
-- Name: COLUMN infra_codegen_column.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_column.deleted IS '是否删除';


--
-- Name: infra_codegen_column_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_codegen_column_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_codegen_column_seq OWNER TO sunlin_admin;

--
-- Name: infra_codegen_table; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_codegen_table (
    id bigint NOT NULL,
    data_source_config_id bigint NOT NULL,
    scene smallint DEFAULT 1 NOT NULL,
    table_name character varying(200) DEFAULT ''::character varying NOT NULL,
    table_comment character varying(500) DEFAULT ''::character varying NOT NULL,
    remark character varying(500) DEFAULT NULL::character varying,
    module_name character varying(30) NOT NULL,
    business_name character varying(30) NOT NULL,
    class_name character varying(100) DEFAULT ''::character varying NOT NULL,
    class_comment character varying(50) NOT NULL,
    author character varying(50) NOT NULL,
    template_type smallint DEFAULT 1 NOT NULL,
    front_type smallint NOT NULL,
    parent_menu_id bigint,
    master_table_id bigint,
    sub_join_column_id bigint,
    sub_join_many boolean,
    tree_parent_column_id bigint,
    tree_name_column_id bigint,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_codegen_table OWNER TO sunlin_admin;

--
-- Name: TABLE infra_codegen_table; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_codegen_table IS '代码生成表定义';


--
-- Name: COLUMN infra_codegen_table.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.id IS '编号';


--
-- Name: COLUMN infra_codegen_table.data_source_config_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.data_source_config_id IS '数据源配置的编号';


--
-- Name: COLUMN infra_codegen_table.scene; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.scene IS '生成场景';


--
-- Name: COLUMN infra_codegen_table.table_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.table_name IS '表名称';


--
-- Name: COLUMN infra_codegen_table.table_comment; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.table_comment IS '表描述';


--
-- Name: COLUMN infra_codegen_table.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.remark IS '备注';


--
-- Name: COLUMN infra_codegen_table.module_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.module_name IS '模块名';


--
-- Name: COLUMN infra_codegen_table.business_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.business_name IS '业务名';


--
-- Name: COLUMN infra_codegen_table.class_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.class_name IS '类名称';


--
-- Name: COLUMN infra_codegen_table.class_comment; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.class_comment IS '类描述';


--
-- Name: COLUMN infra_codegen_table.author; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.author IS '作者';


--
-- Name: COLUMN infra_codegen_table.template_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.template_type IS '模板类型';


--
-- Name: COLUMN infra_codegen_table.front_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.front_type IS '前端类型';


--
-- Name: COLUMN infra_codegen_table.parent_menu_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.parent_menu_id IS '父菜单编号';


--
-- Name: COLUMN infra_codegen_table.master_table_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.master_table_id IS '主表的编号';


--
-- Name: COLUMN infra_codegen_table.sub_join_column_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.sub_join_column_id IS '子表关联主表的字段编号';


--
-- Name: COLUMN infra_codegen_table.sub_join_many; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.sub_join_many IS '主表与子表是否一对多';


--
-- Name: COLUMN infra_codegen_table.tree_parent_column_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.tree_parent_column_id IS '树表的父字段编号';


--
-- Name: COLUMN infra_codegen_table.tree_name_column_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.tree_name_column_id IS '树表的名字字段编号';


--
-- Name: COLUMN infra_codegen_table.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.creator IS '创建者';


--
-- Name: COLUMN infra_codegen_table.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.create_time IS '创建时间';


--
-- Name: COLUMN infra_codegen_table.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.updater IS '更新者';


--
-- Name: COLUMN infra_codegen_table.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.update_time IS '更新时间';


--
-- Name: COLUMN infra_codegen_table.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_codegen_table.deleted IS '是否删除';


--
-- Name: infra_codegen_table_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_codegen_table_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_codegen_table_seq OWNER TO sunlin_admin;

--
-- Name: infra_config; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_config (
    id bigint NOT NULL,
    category character varying(50) NOT NULL,
    type smallint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    config_key character varying(100) DEFAULT ''::character varying NOT NULL,
    value character varying(500) DEFAULT ''::character varying NOT NULL,
    visible boolean NOT NULL,
    remark character varying(500) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_config OWNER TO sunlin_admin;

--
-- Name: TABLE infra_config; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_config IS '参数配置表';


--
-- Name: COLUMN infra_config.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.id IS '参数主键';


--
-- Name: COLUMN infra_config.category; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.category IS '参数分组';


--
-- Name: COLUMN infra_config.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.type IS '参数类型';


--
-- Name: COLUMN infra_config.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.name IS '参数名称';


--
-- Name: COLUMN infra_config.config_key; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.config_key IS '参数键名';


--
-- Name: COLUMN infra_config.value; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.value IS '参数键值';


--
-- Name: COLUMN infra_config.visible; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.visible IS '是否可见';


--
-- Name: COLUMN infra_config.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.remark IS '备注';


--
-- Name: COLUMN infra_config.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.creator IS '创建者';


--
-- Name: COLUMN infra_config.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.create_time IS '创建时间';


--
-- Name: COLUMN infra_config.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.updater IS '更新者';


--
-- Name: COLUMN infra_config.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.update_time IS '更新时间';


--
-- Name: COLUMN infra_config.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_config.deleted IS '是否删除';


--
-- Name: infra_config_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_config_seq
    START WITH 14
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_config_seq OWNER TO sunlin_admin;

--
-- Name: infra_data_source_config; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_data_source_config (
    id bigint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    url character varying(1024) NOT NULL,
    username character varying(255) NOT NULL,
    password character varying(255) DEFAULT ''::character varying NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_data_source_config OWNER TO sunlin_admin;

--
-- Name: TABLE infra_data_source_config; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_data_source_config IS '数据源配置表';


--
-- Name: COLUMN infra_data_source_config.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.id IS '主键编号';


--
-- Name: COLUMN infra_data_source_config.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.name IS '参数名称';


--
-- Name: COLUMN infra_data_source_config.url; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.url IS '数据源连接';


--
-- Name: COLUMN infra_data_source_config.username; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.username IS '用户名';


--
-- Name: COLUMN infra_data_source_config.password; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.password IS '密码';


--
-- Name: COLUMN infra_data_source_config.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.creator IS '创建者';


--
-- Name: COLUMN infra_data_source_config.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.create_time IS '创建时间';


--
-- Name: COLUMN infra_data_source_config.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.updater IS '更新者';


--
-- Name: COLUMN infra_data_source_config.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.update_time IS '更新时间';


--
-- Name: COLUMN infra_data_source_config.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_data_source_config.deleted IS '是否删除';


--
-- Name: infra_data_source_config_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_data_source_config_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_data_source_config_seq OWNER TO sunlin_admin;

--
-- Name: infra_file; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_file (
    id bigint NOT NULL,
    config_id bigint,
    name character varying(256) DEFAULT NULL::character varying,
    path character varying(512) NOT NULL,
    url character varying(1024) NOT NULL,
    type character varying(128) DEFAULT NULL::character varying,
    size integer NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_file OWNER TO sunlin_admin;

--
-- Name: TABLE infra_file; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_file IS '文件表';


--
-- Name: COLUMN infra_file.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.id IS '文件编号';


--
-- Name: COLUMN infra_file.config_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.config_id IS '配置编号';


--
-- Name: COLUMN infra_file.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.name IS '文件名';


--
-- Name: COLUMN infra_file.path; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.path IS '文件路径';


--
-- Name: COLUMN infra_file.url; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.url IS '文件 URL';


--
-- Name: COLUMN infra_file.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.type IS '文件类型';


--
-- Name: COLUMN infra_file.size; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.size IS '文件大小';


--
-- Name: COLUMN infra_file.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.creator IS '创建者';


--
-- Name: COLUMN infra_file.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.create_time IS '创建时间';


--
-- Name: COLUMN infra_file.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.updater IS '更新者';


--
-- Name: COLUMN infra_file.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.update_time IS '更新时间';


--
-- Name: COLUMN infra_file.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file.deleted IS '是否删除';


--
-- Name: infra_file_config; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_file_config (
    id bigint NOT NULL,
    name character varying(63) NOT NULL,
    storage smallint NOT NULL,
    remark character varying(255) DEFAULT NULL::character varying,
    master boolean NOT NULL,
    config character varying(4096) NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_file_config OWNER TO sunlin_admin;

--
-- Name: TABLE infra_file_config; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_file_config IS '文件配置表';


--
-- Name: COLUMN infra_file_config.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.id IS '编号';


--
-- Name: COLUMN infra_file_config.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.name IS '配置名';


--
-- Name: COLUMN infra_file_config.storage; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.storage IS '存储器';


--
-- Name: COLUMN infra_file_config.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.remark IS '备注';


--
-- Name: COLUMN infra_file_config.master; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.master IS '是否为主配置';


--
-- Name: COLUMN infra_file_config.config; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.config IS '存储配置';


--
-- Name: COLUMN infra_file_config.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.creator IS '创建者';


--
-- Name: COLUMN infra_file_config.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.create_time IS '创建时间';


--
-- Name: COLUMN infra_file_config.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.updater IS '更新者';


--
-- Name: COLUMN infra_file_config.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.update_time IS '更新时间';


--
-- Name: COLUMN infra_file_config.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_config.deleted IS '是否删除';


--
-- Name: infra_file_config_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_file_config_seq
    START WITH 36
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_file_config_seq OWNER TO sunlin_admin;

--
-- Name: infra_file_content; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_file_content (
    id bigint NOT NULL,
    config_id bigint NOT NULL,
    path character varying(512) NOT NULL,
    content bytea NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_file_content OWNER TO sunlin_admin;

--
-- Name: TABLE infra_file_content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_file_content IS '文件表';


--
-- Name: COLUMN infra_file_content.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.id IS '编号';


--
-- Name: COLUMN infra_file_content.config_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.config_id IS '配置编号';


--
-- Name: COLUMN infra_file_content.path; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.path IS '文件路径';


--
-- Name: COLUMN infra_file_content.content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.content IS '文件内容';


--
-- Name: COLUMN infra_file_content.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.creator IS '创建者';


--
-- Name: COLUMN infra_file_content.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.create_time IS '创建时间';


--
-- Name: COLUMN infra_file_content.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.updater IS '更新者';


--
-- Name: COLUMN infra_file_content.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.update_time IS '更新时间';


--
-- Name: COLUMN infra_file_content.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_file_content.deleted IS '是否删除';


--
-- Name: infra_file_content_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_file_content_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_file_content_seq OWNER TO sunlin_admin;

--
-- Name: infra_file_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_file_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_file_seq OWNER TO sunlin_admin;

--
-- Name: infra_job; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_job (
    id bigint NOT NULL,
    name character varying(32) NOT NULL,
    status smallint NOT NULL,
    handler_name character varying(64) NOT NULL,
    handler_param character varying(255) DEFAULT NULL::character varying,
    cron_expression character varying(32) NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    retry_interval integer DEFAULT 0 NOT NULL,
    monitor_timeout integer DEFAULT 0 NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_job OWNER TO sunlin_admin;

--
-- Name: TABLE infra_job; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_job IS '定时任务表';


--
-- Name: COLUMN infra_job.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.id IS '任务编号';


--
-- Name: COLUMN infra_job.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.name IS '任务名称';


--
-- Name: COLUMN infra_job.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.status IS '任务状态';


--
-- Name: COLUMN infra_job.handler_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.handler_name IS '处理器的名字';


--
-- Name: COLUMN infra_job.handler_param; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.handler_param IS '处理器的参数';


--
-- Name: COLUMN infra_job.cron_expression; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.cron_expression IS 'CRON 表达式';


--
-- Name: COLUMN infra_job.retry_count; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.retry_count IS '重试次数';


--
-- Name: COLUMN infra_job.retry_interval; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.retry_interval IS '重试间隔';


--
-- Name: COLUMN infra_job.monitor_timeout; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.monitor_timeout IS '监控超时时间';


--
-- Name: COLUMN infra_job.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.creator IS '创建者';


--
-- Name: COLUMN infra_job.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.create_time IS '创建时间';


--
-- Name: COLUMN infra_job.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.updater IS '更新者';


--
-- Name: COLUMN infra_job.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.update_time IS '更新时间';


--
-- Name: COLUMN infra_job.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job.deleted IS '是否删除';


--
-- Name: infra_job_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.infra_job_log (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    handler_name character varying(64) NOT NULL,
    handler_param character varying(255) DEFAULT NULL::character varying,
    execute_index smallint DEFAULT 1 NOT NULL,
    begin_time timestamp without time zone NOT NULL,
    end_time timestamp without time zone,
    duration integer,
    status smallint NOT NULL,
    result character varying(4000) DEFAULT ''::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.infra_job_log OWNER TO sunlin_admin;

--
-- Name: TABLE infra_job_log; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.infra_job_log IS '定时任务日志表';


--
-- Name: COLUMN infra_job_log.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.id IS '日志编号';


--
-- Name: COLUMN infra_job_log.job_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.job_id IS '任务编号';


--
-- Name: COLUMN infra_job_log.handler_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.handler_name IS '处理器的名字';


--
-- Name: COLUMN infra_job_log.handler_param; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.handler_param IS '处理器的参数';


--
-- Name: COLUMN infra_job_log.execute_index; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.execute_index IS '第几次执行';


--
-- Name: COLUMN infra_job_log.begin_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.begin_time IS '开始执行时间';


--
-- Name: COLUMN infra_job_log.end_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.end_time IS '结束执行时间';


--
-- Name: COLUMN infra_job_log.duration; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.duration IS '执行时长';


--
-- Name: COLUMN infra_job_log.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.status IS '任务状态';


--
-- Name: COLUMN infra_job_log.result; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.result IS '结果数据';


--
-- Name: COLUMN infra_job_log.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.creator IS '创建者';


--
-- Name: COLUMN infra_job_log.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.create_time IS '创建时间';


--
-- Name: COLUMN infra_job_log.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.updater IS '更新者';


--
-- Name: COLUMN infra_job_log.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.update_time IS '更新时间';


--
-- Name: COLUMN infra_job_log.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.infra_job_log.deleted IS '是否删除';


--
-- Name: infra_job_log_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_job_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_job_log_seq OWNER TO sunlin_admin;

--
-- Name: infra_job_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.infra_job_seq
    START WITH 12909
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.infra_job_seq OWNER TO sunlin_admin;

--
-- Name: sunlin_demo01_contact; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.sunlin_demo01_contact (
    id bigint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    sex smallint NOT NULL,
    birthday timestamp without time zone NOT NULL,
    description character varying(255) NOT NULL,
    avatar character varying(512) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.sunlin_demo01_contact OWNER TO sunlin_admin;

--
-- Name: TABLE sunlin_demo01_contact; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.sunlin_demo01_contact IS '示例联系人表';


--
-- Name: COLUMN sunlin_demo01_contact.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.id IS '编号';


--
-- Name: COLUMN sunlin_demo01_contact.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.name IS '名字';


--
-- Name: COLUMN sunlin_demo01_contact.sex; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.sex IS '性别';


--
-- Name: COLUMN sunlin_demo01_contact.birthday; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.birthday IS '出生年';


--
-- Name: COLUMN sunlin_demo01_contact.description; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.description IS '简介';


--
-- Name: COLUMN sunlin_demo01_contact.avatar; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.avatar IS '头像';


--
-- Name: COLUMN sunlin_demo01_contact.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.creator IS '创建者';


--
-- Name: COLUMN sunlin_demo01_contact.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.create_time IS '创建时间';


--
-- Name: COLUMN sunlin_demo01_contact.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.updater IS '更新者';


--
-- Name: COLUMN sunlin_demo01_contact.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.update_time IS '更新时间';


--
-- Name: COLUMN sunlin_demo01_contact.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.deleted IS '是否删除';


--
-- Name: COLUMN sunlin_demo01_contact.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo01_contact.tenant_id IS '租户编号';


--
-- Name: sunlin_demo01_contact_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.sunlin_demo01_contact_seq
    START WITH 2
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sunlin_demo01_contact_seq OWNER TO sunlin_admin;

--
-- Name: sunlin_demo02_category; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.sunlin_demo02_category (
    id bigint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    parent_id bigint NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.sunlin_demo02_category OWNER TO sunlin_admin;

--
-- Name: TABLE sunlin_demo02_category; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.sunlin_demo02_category IS '示例分类表';


--
-- Name: COLUMN sunlin_demo02_category.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.id IS '编号';


--
-- Name: COLUMN sunlin_demo02_category.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.name IS '名字';


--
-- Name: COLUMN sunlin_demo02_category.parent_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.parent_id IS '父级编号';


--
-- Name: COLUMN sunlin_demo02_category.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.creator IS '创建者';


--
-- Name: COLUMN sunlin_demo02_category.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.create_time IS '创建时间';


--
-- Name: COLUMN sunlin_demo02_category.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.updater IS '更新者';


--
-- Name: COLUMN sunlin_demo02_category.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.update_time IS '更新时间';


--
-- Name: COLUMN sunlin_demo02_category.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.deleted IS '是否删除';


--
-- Name: COLUMN sunlin_demo02_category.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo02_category.tenant_id IS '租户编号';


--
-- Name: sunlin_demo02_category_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.sunlin_demo02_category_seq
    START WITH 8
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sunlin_demo02_category_seq OWNER TO sunlin_admin;

--
-- Name: sunlin_demo03_course; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.sunlin_demo03_course (
    id bigint NOT NULL,
    student_id bigint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    score smallint NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.sunlin_demo03_course OWNER TO sunlin_admin;

--
-- Name: TABLE sunlin_demo03_course; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.sunlin_demo03_course IS '学生课程表';


--
-- Name: COLUMN sunlin_demo03_course.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.id IS '编号';


--
-- Name: COLUMN sunlin_demo03_course.student_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.student_id IS '学生编号';


--
-- Name: COLUMN sunlin_demo03_course.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.name IS '名字';


--
-- Name: COLUMN sunlin_demo03_course.score; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.score IS '分数';


--
-- Name: COLUMN sunlin_demo03_course.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.creator IS '创建者';


--
-- Name: COLUMN sunlin_demo03_course.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.create_time IS '创建时间';


--
-- Name: COLUMN sunlin_demo03_course.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.updater IS '更新者';


--
-- Name: COLUMN sunlin_demo03_course.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.update_time IS '更新时间';


--
-- Name: COLUMN sunlin_demo03_course.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.deleted IS '是否删除';


--
-- Name: COLUMN sunlin_demo03_course.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_course.tenant_id IS '租户编号';


--
-- Name: sunlin_demo03_course_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.sunlin_demo03_course_seq
    START WITH 21
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sunlin_demo03_course_seq OWNER TO sunlin_admin;

--
-- Name: sunlin_demo03_grade; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.sunlin_demo03_grade (
    id bigint NOT NULL,
    student_id bigint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    teacher character varying(255) NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.sunlin_demo03_grade OWNER TO sunlin_admin;

--
-- Name: TABLE sunlin_demo03_grade; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.sunlin_demo03_grade IS '学生班级表';


--
-- Name: COLUMN sunlin_demo03_grade.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.id IS '编号';


--
-- Name: COLUMN sunlin_demo03_grade.student_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.student_id IS '学生编号';


--
-- Name: COLUMN sunlin_demo03_grade.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.name IS '名字';


--
-- Name: COLUMN sunlin_demo03_grade.teacher; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.teacher IS '班主任';


--
-- Name: COLUMN sunlin_demo03_grade.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.creator IS '创建者';


--
-- Name: COLUMN sunlin_demo03_grade.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.create_time IS '创建时间';


--
-- Name: COLUMN sunlin_demo03_grade.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.updater IS '更新者';


--
-- Name: COLUMN sunlin_demo03_grade.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.update_time IS '更新时间';


--
-- Name: COLUMN sunlin_demo03_grade.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.deleted IS '是否删除';


--
-- Name: COLUMN sunlin_demo03_grade.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_grade.tenant_id IS '租户编号';


--
-- Name: sunlin_demo03_grade_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.sunlin_demo03_grade_seq
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sunlin_demo03_grade_seq OWNER TO sunlin_admin;

--
-- Name: sunlin_demo03_student; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.sunlin_demo03_student (
    id bigint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    sex smallint NOT NULL,
    birthday timestamp without time zone NOT NULL,
    description character varying(255) NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.sunlin_demo03_student OWNER TO sunlin_admin;

--
-- Name: TABLE sunlin_demo03_student; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.sunlin_demo03_student IS '学生表';


--
-- Name: COLUMN sunlin_demo03_student.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.id IS '编号';


--
-- Name: COLUMN sunlin_demo03_student.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.name IS '名字';


--
-- Name: COLUMN sunlin_demo03_student.sex; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.sex IS '性别';


--
-- Name: COLUMN sunlin_demo03_student.birthday; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.birthday IS '出生日期';


--
-- Name: COLUMN sunlin_demo03_student.description; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.description IS '简介';


--
-- Name: COLUMN sunlin_demo03_student.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.creator IS '创建者';


--
-- Name: COLUMN sunlin_demo03_student.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.create_time IS '创建时间';


--
-- Name: COLUMN sunlin_demo03_student.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.updater IS '更新者';


--
-- Name: COLUMN sunlin_demo03_student.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.update_time IS '更新时间';


--
-- Name: COLUMN sunlin_demo03_student.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.deleted IS '是否删除';


--
-- Name: COLUMN sunlin_demo03_student.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.sunlin_demo03_student.tenant_id IS '租户编号';


--
-- Name: sunlin_demo03_student_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.sunlin_demo03_student_seq
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sunlin_demo03_student_seq OWNER TO sunlin_admin;

--
-- Name: system_dept; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_dept (
    id bigint NOT NULL,
    name character varying(30) DEFAULT ''::character varying NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    sort integer DEFAULT 0 NOT NULL,
    leader_user_id bigint,
    phone character varying(11) DEFAULT NULL::character varying,
    email character varying(50) DEFAULT NULL::character varying,
    status smallint NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_dept OWNER TO sunlin_admin;

--
-- Name: TABLE system_dept; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_dept IS '部门表';


--
-- Name: COLUMN system_dept.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.id IS '部门id';


--
-- Name: COLUMN system_dept.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.name IS '部门名称';


--
-- Name: COLUMN system_dept.parent_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.parent_id IS '父部门id';


--
-- Name: COLUMN system_dept.sort; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.sort IS '显示顺序';


--
-- Name: COLUMN system_dept.leader_user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.leader_user_id IS '负责人';


--
-- Name: COLUMN system_dept.phone; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.phone IS '联系电话';


--
-- Name: COLUMN system_dept.email; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.email IS '邮箱';


--
-- Name: COLUMN system_dept.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.status IS '部门状态（0正常 1停用）';


--
-- Name: COLUMN system_dept.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.creator IS '创建者';


--
-- Name: COLUMN system_dept.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.create_time IS '创建时间';


--
-- Name: COLUMN system_dept.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.updater IS '更新者';


--
-- Name: COLUMN system_dept.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.update_time IS '更新时间';


--
-- Name: COLUMN system_dept.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.deleted IS '是否删除';


--
-- Name: COLUMN system_dept.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dept.tenant_id IS '租户编号';


--
-- Name: system_dept_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_dept_seq
    START WITH 118
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_dept_seq OWNER TO sunlin_admin;

--
-- Name: system_dict_data; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_dict_data (
    id bigint NOT NULL,
    sort integer DEFAULT 0 NOT NULL,
    label character varying(100) DEFAULT ''::character varying NOT NULL,
    value character varying(100) DEFAULT ''::character varying NOT NULL,
    dict_type character varying(100) DEFAULT ''::character varying NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    color_type character varying(100) DEFAULT ''::character varying,
    css_class character varying(100) DEFAULT ''::character varying,
    remark character varying(500) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_dict_data OWNER TO sunlin_admin;

--
-- Name: TABLE system_dict_data; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_dict_data IS '字典数据表';


--
-- Name: COLUMN system_dict_data.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.id IS '字典编码';


--
-- Name: COLUMN system_dict_data.sort; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.sort IS '字典排序';


--
-- Name: COLUMN system_dict_data.label; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.label IS '字典标签';


--
-- Name: COLUMN system_dict_data.value; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.value IS '字典键值';


--
-- Name: COLUMN system_dict_data.dict_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.dict_type IS '字典类型';


--
-- Name: COLUMN system_dict_data.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.status IS '状态（0正常 1停用）';


--
-- Name: COLUMN system_dict_data.color_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.color_type IS '颜色类型';


--
-- Name: COLUMN system_dict_data.css_class; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.css_class IS 'css 样式';


--
-- Name: COLUMN system_dict_data.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.remark IS '备注';


--
-- Name: COLUMN system_dict_data.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.creator IS '创建者';


--
-- Name: COLUMN system_dict_data.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.create_time IS '创建时间';


--
-- Name: COLUMN system_dict_data.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.updater IS '更新者';


--
-- Name: COLUMN system_dict_data.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.update_time IS '更新时间';


--
-- Name: COLUMN system_dict_data.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_data.deleted IS '是否删除';


--
-- Name: system_dict_data_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_dict_data_seq
    START WITH 1635
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_dict_data_seq OWNER TO sunlin_admin;

--
-- Name: system_dict_type; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_dict_type (
    id bigint NOT NULL,
    name character varying(100) DEFAULT ''::character varying NOT NULL,
    type character varying(100) DEFAULT ''::character varying NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark character varying(500) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    deleted_time timestamp without time zone
);


ALTER TABLE public.system_dict_type OWNER TO sunlin_admin;

--
-- Name: TABLE system_dict_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_dict_type IS '字典类型表';


--
-- Name: COLUMN system_dict_type.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.id IS '字典主键';


--
-- Name: COLUMN system_dict_type.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.name IS '字典名称';


--
-- Name: COLUMN system_dict_type.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.type IS '字典类型';


--
-- Name: COLUMN system_dict_type.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.status IS '状态（0正常 1停用）';


--
-- Name: COLUMN system_dict_type.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.remark IS '备注';


--
-- Name: COLUMN system_dict_type.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.creator IS '创建者';


--
-- Name: COLUMN system_dict_type.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.create_time IS '创建时间';


--
-- Name: COLUMN system_dict_type.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.updater IS '更新者';


--
-- Name: COLUMN system_dict_type.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.update_time IS '更新时间';


--
-- Name: COLUMN system_dict_type.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.deleted IS '是否删除';


--
-- Name: COLUMN system_dict_type.deleted_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_dict_type.deleted_time IS '删除时间';


--
-- Name: system_dict_type_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_dict_type_seq
    START WITH 353
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_dict_type_seq OWNER TO sunlin_admin;

--
-- Name: system_login_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_login_log (
    id bigint NOT NULL,
    log_type bigint NOT NULL,
    trace_id character varying(64) DEFAULT ''::character varying NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    username character varying(50) DEFAULT ''::character varying NOT NULL,
    result smallint NOT NULL,
    user_ip character varying(50) NOT NULL,
    user_agent character varying(512) NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_login_log OWNER TO sunlin_admin;

--
-- Name: TABLE system_login_log; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_login_log IS '系统访问记录';


--
-- Name: COLUMN system_login_log.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.id IS '访问ID';


--
-- Name: COLUMN system_login_log.log_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.log_type IS '日志类型';


--
-- Name: COLUMN system_login_log.trace_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.trace_id IS '链路追踪编号';


--
-- Name: COLUMN system_login_log.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.user_id IS '用户编号';


--
-- Name: COLUMN system_login_log.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.user_type IS '用户类型';


--
-- Name: COLUMN system_login_log.username; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.username IS '用户账号';


--
-- Name: COLUMN system_login_log.result; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.result IS '登陆结果';


--
-- Name: COLUMN system_login_log.user_ip; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.user_ip IS '用户 IP';


--
-- Name: COLUMN system_login_log.user_agent; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.user_agent IS '浏览器 UA';


--
-- Name: COLUMN system_login_log.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.creator IS '创建者';


--
-- Name: COLUMN system_login_log.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.create_time IS '创建时间';


--
-- Name: COLUMN system_login_log.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.updater IS '更新者';


--
-- Name: COLUMN system_login_log.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.update_time IS '更新时间';


--
-- Name: COLUMN system_login_log.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.deleted IS '是否删除';


--
-- Name: COLUMN system_login_log.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_login_log.tenant_id IS '租户编号';


--
-- Name: system_login_log_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_login_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_login_log_seq OWNER TO sunlin_admin;

--
-- Name: system_mail_account; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_mail_account (
    id bigint NOT NULL,
    mail character varying(255) NOT NULL,
    username character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    host character varying(255) NOT NULL,
    port integer NOT NULL,
    ssl_enable boolean DEFAULT false NOT NULL,
    starttls_enable boolean DEFAULT false NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_mail_account OWNER TO sunlin_admin;

--
-- Name: TABLE system_mail_account; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_mail_account IS '邮箱账号表';


--
-- Name: COLUMN system_mail_account.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.id IS '主键';


--
-- Name: COLUMN system_mail_account.mail; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.mail IS '邮箱';


--
-- Name: COLUMN system_mail_account.username; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.username IS '用户名';


--
-- Name: COLUMN system_mail_account.password; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.password IS '密码';


--
-- Name: COLUMN system_mail_account.host; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.host IS 'SMTP 服务器域名';


--
-- Name: COLUMN system_mail_account.port; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.port IS 'SMTP 服务器端口';


--
-- Name: COLUMN system_mail_account.ssl_enable; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.ssl_enable IS '是否开启 SSL';


--
-- Name: COLUMN system_mail_account.starttls_enable; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.starttls_enable IS '是否开启 STARTTLS';


--
-- Name: COLUMN system_mail_account.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.creator IS '创建者';


--
-- Name: COLUMN system_mail_account.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.create_time IS '创建时间';


--
-- Name: COLUMN system_mail_account.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.updater IS '更新者';


--
-- Name: COLUMN system_mail_account.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.update_time IS '更新时间';


--
-- Name: COLUMN system_mail_account.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_account.deleted IS '是否删除';


--
-- Name: system_mail_account_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_mail_account_seq
    START WITH 5
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_mail_account_seq OWNER TO sunlin_admin;

--
-- Name: system_mail_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_mail_log (
    id bigint NOT NULL,
    user_id bigint,
    user_type smallint,
    to_mails character varying(1024) NOT NULL,
    cc_mails character varying(1024) DEFAULT NULL::character varying,
    bcc_mails character varying(1024) DEFAULT NULL::character varying,
    account_id bigint NOT NULL,
    from_mail character varying(255) NOT NULL,
    template_id bigint NOT NULL,
    template_code character varying(63) NOT NULL,
    template_nickname character varying(255) DEFAULT NULL::character varying,
    template_title character varying(255) NOT NULL,
    template_content text NOT NULL,
    template_params character varying(255) NOT NULL,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time timestamp without time zone,
    send_message_id character varying(255) DEFAULT NULL::character varying,
    send_exception character varying(4096) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_mail_log OWNER TO sunlin_admin;

--
-- Name: TABLE system_mail_log; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_mail_log IS '邮件日志表';


--
-- Name: COLUMN system_mail_log.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.id IS '编号';


--
-- Name: COLUMN system_mail_log.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.user_id IS '用户编号';


--
-- Name: COLUMN system_mail_log.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.user_type IS '用户类型';


--
-- Name: COLUMN system_mail_log.to_mails; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.to_mails IS '接收邮箱地址';


--
-- Name: COLUMN system_mail_log.cc_mails; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.cc_mails IS '抄送邮箱地址';


--
-- Name: COLUMN system_mail_log.bcc_mails; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.bcc_mails IS '密送邮箱地址';


--
-- Name: COLUMN system_mail_log.account_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.account_id IS '邮箱账号编号';


--
-- Name: COLUMN system_mail_log.from_mail; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.from_mail IS '发送邮箱地址';


--
-- Name: COLUMN system_mail_log.template_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.template_id IS '模板编号';


--
-- Name: COLUMN system_mail_log.template_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.template_code IS '模板编码';


--
-- Name: COLUMN system_mail_log.template_nickname; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.template_nickname IS '模版发送人名称';


--
-- Name: COLUMN system_mail_log.template_title; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.template_title IS '邮件标题';


--
-- Name: COLUMN system_mail_log.template_content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.template_content IS '邮件内容';


--
-- Name: COLUMN system_mail_log.template_params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.template_params IS '邮件参数';


--
-- Name: COLUMN system_mail_log.send_status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.send_status IS '发送状态';


--
-- Name: COLUMN system_mail_log.send_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.send_time IS '发送时间';


--
-- Name: COLUMN system_mail_log.send_message_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.send_message_id IS '发送返回的消息 ID';


--
-- Name: COLUMN system_mail_log.send_exception; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.send_exception IS '发送异常';


--
-- Name: COLUMN system_mail_log.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.creator IS '创建者';


--
-- Name: COLUMN system_mail_log.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.create_time IS '创建时间';


--
-- Name: COLUMN system_mail_log.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.updater IS '更新者';


--
-- Name: COLUMN system_mail_log.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.update_time IS '更新时间';


--
-- Name: COLUMN system_mail_log.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_log.deleted IS '是否删除';


--
-- Name: system_mail_log_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_mail_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_mail_log_seq OWNER TO sunlin_admin;

--
-- Name: system_mail_template; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_mail_template (
    id bigint NOT NULL,
    name character varying(63) NOT NULL,
    code character varying(63) NOT NULL,
    account_id bigint NOT NULL,
    nickname character varying(255) DEFAULT NULL::character varying,
    title character varying(255) NOT NULL,
    content character varying(10240) NOT NULL,
    params character varying(255) NOT NULL,
    status smallint NOT NULL,
    remark character varying(255) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_mail_template OWNER TO sunlin_admin;

--
-- Name: TABLE system_mail_template; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_mail_template IS '邮件模版表';


--
-- Name: COLUMN system_mail_template.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.id IS '编号';


--
-- Name: COLUMN system_mail_template.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.name IS '模板名称';


--
-- Name: COLUMN system_mail_template.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.code IS '模板编码';


--
-- Name: COLUMN system_mail_template.account_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.account_id IS '发送的邮箱账号编号';


--
-- Name: COLUMN system_mail_template.nickname; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.nickname IS '发送人名称';


--
-- Name: COLUMN system_mail_template.title; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.title IS '模板标题';


--
-- Name: COLUMN system_mail_template.content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.content IS '模板内容';


--
-- Name: COLUMN system_mail_template.params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.params IS '参数数组';


--
-- Name: COLUMN system_mail_template.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.status IS '开启状态';


--
-- Name: COLUMN system_mail_template.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.remark IS '备注';


--
-- Name: COLUMN system_mail_template.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.creator IS '创建者';


--
-- Name: COLUMN system_mail_template.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.create_time IS '创建时间';


--
-- Name: COLUMN system_mail_template.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.updater IS '更新者';


--
-- Name: COLUMN system_mail_template.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.update_time IS '更新时间';


--
-- Name: COLUMN system_mail_template.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_mail_template.deleted IS '是否删除';


--
-- Name: system_mail_template_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_mail_template_seq
    START WITH 16
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_mail_template_seq OWNER TO sunlin_admin;

--
-- Name: system_menu; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_menu (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    permission character varying(100) DEFAULT ''::character varying NOT NULL,
    type smallint NOT NULL,
    sort integer DEFAULT 0 NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    path character varying(200) DEFAULT ''::character varying,
    icon character varying(100) DEFAULT '#'::character varying,
    component character varying(255) DEFAULT NULL::character varying,
    component_name character varying(255) DEFAULT NULL::character varying,
    status smallint DEFAULT 0 NOT NULL,
    visible boolean DEFAULT true NOT NULL,
    keep_alive boolean DEFAULT true NOT NULL,
    always_show boolean DEFAULT true NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_menu OWNER TO sunlin_admin;

--
-- Name: TABLE system_menu; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_menu IS '菜单权限表';


--
-- Name: COLUMN system_menu.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.id IS '菜单ID';


--
-- Name: COLUMN system_menu.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.name IS '菜单名称';


--
-- Name: COLUMN system_menu.permission; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.permission IS '权限标识';


--
-- Name: COLUMN system_menu.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.type IS '菜单类型';


--
-- Name: COLUMN system_menu.sort; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.sort IS '显示顺序';


--
-- Name: COLUMN system_menu.parent_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.parent_id IS '父菜单ID';


--
-- Name: COLUMN system_menu.path; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.path IS '路由地址';


--
-- Name: COLUMN system_menu.icon; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.icon IS '菜单图标';


--
-- Name: COLUMN system_menu.component; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.component IS '组件路径';


--
-- Name: COLUMN system_menu.component_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.component_name IS '组件名';


--
-- Name: COLUMN system_menu.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.status IS '菜单状态';


--
-- Name: COLUMN system_menu.visible; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.visible IS '是否可见';


--
-- Name: COLUMN system_menu.keep_alive; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.keep_alive IS '是否缓存';


--
-- Name: COLUMN system_menu.always_show; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.always_show IS '是否总是显示';


--
-- Name: COLUMN system_menu.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.creator IS '创建者';


--
-- Name: COLUMN system_menu.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.create_time IS '创建时间';


--
-- Name: COLUMN system_menu.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.updater IS '更新者';


--
-- Name: COLUMN system_menu.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.update_time IS '更新时间';


--
-- Name: COLUMN system_menu.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_menu.deleted IS '是否删除';


--
-- Name: system_menu_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_menu_seq
    START WITH 12940
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_menu_seq OWNER TO sunlin_admin;

--
-- Name: system_notice; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_notice (
    id bigint NOT NULL,
    title character varying(50) NOT NULL,
    content text NOT NULL,
    type smallint NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_notice OWNER TO sunlin_admin;

--
-- Name: TABLE system_notice; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_notice IS '通知公告表';


--
-- Name: COLUMN system_notice.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.id IS '公告ID';


--
-- Name: COLUMN system_notice.title; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.title IS '公告标题';


--
-- Name: COLUMN system_notice.content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.content IS '公告内容';


--
-- Name: COLUMN system_notice.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.type IS '公告类型（1通知 2公告）';


--
-- Name: COLUMN system_notice.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.status IS '公告状态（0正常 1关闭）';


--
-- Name: COLUMN system_notice.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.creator IS '创建者';


--
-- Name: COLUMN system_notice.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.create_time IS '创建时间';


--
-- Name: COLUMN system_notice.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.updater IS '更新者';


--
-- Name: COLUMN system_notice.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.update_time IS '更新时间';


--
-- Name: COLUMN system_notice.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.deleted IS '是否删除';


--
-- Name: COLUMN system_notice.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notice.tenant_id IS '租户编号';


--
-- Name: system_notice_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_notice_seq
    START WITH 5
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_notice_seq OWNER TO sunlin_admin;

--
-- Name: system_notify_message; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_notify_message (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    template_id bigint NOT NULL,
    template_code character varying(64) NOT NULL,
    template_nickname character varying(63) NOT NULL,
    template_content character varying(1024) NOT NULL,
    template_type integer NOT NULL,
    template_params character varying(255) NOT NULL,
    read_status boolean NOT NULL,
    read_time timestamp without time zone,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_notify_message OWNER TO sunlin_admin;

--
-- Name: TABLE system_notify_message; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_notify_message IS '站内信消息表';


--
-- Name: COLUMN system_notify_message.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.id IS '用户ID';


--
-- Name: COLUMN system_notify_message.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.user_id IS '用户id';


--
-- Name: COLUMN system_notify_message.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.user_type IS '用户类型';


--
-- Name: COLUMN system_notify_message.template_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.template_id IS '模版编号';


--
-- Name: COLUMN system_notify_message.template_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.template_code IS '模板编码';


--
-- Name: COLUMN system_notify_message.template_nickname; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.template_nickname IS '模版发送人名称';


--
-- Name: COLUMN system_notify_message.template_content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.template_content IS '模版内容';


--
-- Name: COLUMN system_notify_message.template_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.template_type IS '模版类型';


--
-- Name: COLUMN system_notify_message.template_params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.template_params IS '模版参数';


--
-- Name: COLUMN system_notify_message.read_status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.read_status IS '是否已读';


--
-- Name: COLUMN system_notify_message.read_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.read_time IS '阅读时间';


--
-- Name: COLUMN system_notify_message.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.creator IS '创建者';


--
-- Name: COLUMN system_notify_message.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.create_time IS '创建时间';


--
-- Name: COLUMN system_notify_message.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.updater IS '更新者';


--
-- Name: COLUMN system_notify_message.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.update_time IS '更新时间';


--
-- Name: COLUMN system_notify_message.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.deleted IS '是否删除';


--
-- Name: COLUMN system_notify_message.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_message.tenant_id IS '租户编号';


--
-- Name: system_notify_message_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_notify_message_seq
    START WITH 97
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_notify_message_seq OWNER TO sunlin_admin;

--
-- Name: system_notify_template; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_notify_template (
    id bigint NOT NULL,
    name character varying(63) NOT NULL,
    code character varying(64) NOT NULL,
    nickname character varying(255) NOT NULL,
    content character varying(1024) NOT NULL,
    type smallint NOT NULL,
    params character varying(255) DEFAULT NULL::character varying,
    status smallint NOT NULL,
    remark character varying(255) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_notify_template OWNER TO sunlin_admin;

--
-- Name: TABLE system_notify_template; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_notify_template IS '站内信模板表';


--
-- Name: COLUMN system_notify_template.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.id IS '主键';


--
-- Name: COLUMN system_notify_template.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.name IS '模板名称';


--
-- Name: COLUMN system_notify_template.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.code IS '模版编码';


--
-- Name: COLUMN system_notify_template.nickname; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.nickname IS '发送人名称';


--
-- Name: COLUMN system_notify_template.content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.content IS '模版内容';


--
-- Name: COLUMN system_notify_template.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.type IS '类型';


--
-- Name: COLUMN system_notify_template.params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.params IS '参数数组';


--
-- Name: COLUMN system_notify_template.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.status IS '状态';


--
-- Name: COLUMN system_notify_template.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.remark IS '备注';


--
-- Name: COLUMN system_notify_template.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.creator IS '创建者';


--
-- Name: COLUMN system_notify_template.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.create_time IS '创建时间';


--
-- Name: COLUMN system_notify_template.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.updater IS '更新者';


--
-- Name: COLUMN system_notify_template.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.update_time IS '更新时间';


--
-- Name: COLUMN system_notify_template.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_notify_template.deleted IS '是否删除';


--
-- Name: system_notify_template_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_notify_template_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_notify_template_seq OWNER TO sunlin_admin;

--
-- Name: system_oauth2_access_token; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_oauth2_access_token (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    user_info character varying(512) NOT NULL,
    access_token character varying(255) NOT NULL,
    refresh_token character varying(32) NOT NULL,
    client_id character varying(255) NOT NULL,
    scopes character varying(255) DEFAULT NULL::character varying,
    expires_time timestamp without time zone NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_oauth2_access_token OWNER TO sunlin_admin;

--
-- Name: TABLE system_oauth2_access_token; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_oauth2_access_token IS 'OAuth2 访问令牌';


--
-- Name: COLUMN system_oauth2_access_token.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.id IS '编号';


--
-- Name: COLUMN system_oauth2_access_token.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.user_id IS '用户编号';


--
-- Name: COLUMN system_oauth2_access_token.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.user_type IS '用户类型';


--
-- Name: COLUMN system_oauth2_access_token.user_info; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.user_info IS '用户信息';


--
-- Name: COLUMN system_oauth2_access_token.access_token; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.access_token IS '访问令牌';


--
-- Name: COLUMN system_oauth2_access_token.refresh_token; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.refresh_token IS '刷新令牌';


--
-- Name: COLUMN system_oauth2_access_token.client_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.client_id IS '客户端编号';


--
-- Name: COLUMN system_oauth2_access_token.scopes; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.scopes IS '授权范围';


--
-- Name: COLUMN system_oauth2_access_token.expires_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.expires_time IS '过期时间';


--
-- Name: COLUMN system_oauth2_access_token.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.creator IS '创建者';


--
-- Name: COLUMN system_oauth2_access_token.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.create_time IS '创建时间';


--
-- Name: COLUMN system_oauth2_access_token.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.updater IS '更新者';


--
-- Name: COLUMN system_oauth2_access_token.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.update_time IS '更新时间';


--
-- Name: COLUMN system_oauth2_access_token.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.deleted IS '是否删除';


--
-- Name: COLUMN system_oauth2_access_token.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_access_token.tenant_id IS '租户编号';


--
-- Name: system_oauth2_access_token_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_oauth2_access_token_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_oauth2_access_token_seq OWNER TO sunlin_admin;

--
-- Name: system_oauth2_approve; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_oauth2_approve (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    client_id character varying(255) NOT NULL,
    scope character varying(255) DEFAULT ''::character varying NOT NULL,
    approved boolean DEFAULT false NOT NULL,
    expires_time timestamp without time zone NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_oauth2_approve OWNER TO sunlin_admin;

--
-- Name: TABLE system_oauth2_approve; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_oauth2_approve IS 'OAuth2 批准表';


--
-- Name: COLUMN system_oauth2_approve.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.id IS '编号';


--
-- Name: COLUMN system_oauth2_approve.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.user_id IS '用户编号';


--
-- Name: COLUMN system_oauth2_approve.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.user_type IS '用户类型';


--
-- Name: COLUMN system_oauth2_approve.client_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.client_id IS '客户端编号';


--
-- Name: COLUMN system_oauth2_approve.scope; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.scope IS '授权范围';


--
-- Name: COLUMN system_oauth2_approve.approved; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.approved IS '是否接受';


--
-- Name: COLUMN system_oauth2_approve.expires_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.expires_time IS '过期时间';


--
-- Name: COLUMN system_oauth2_approve.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.creator IS '创建者';


--
-- Name: COLUMN system_oauth2_approve.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.create_time IS '创建时间';


--
-- Name: COLUMN system_oauth2_approve.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.updater IS '更新者';


--
-- Name: COLUMN system_oauth2_approve.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.update_time IS '更新时间';


--
-- Name: COLUMN system_oauth2_approve.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.deleted IS '是否删除';


--
-- Name: COLUMN system_oauth2_approve.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_approve.tenant_id IS '租户编号';


--
-- Name: system_oauth2_approve_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_oauth2_approve_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_oauth2_approve_seq OWNER TO sunlin_admin;

--
-- Name: system_oauth2_client; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_oauth2_client (
    id bigint NOT NULL,
    client_id character varying(255) NOT NULL,
    secret character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    logo character varying(255) NOT NULL,
    description character varying(255) DEFAULT NULL::character varying,
    status smallint NOT NULL,
    access_token_validity_seconds integer NOT NULL,
    refresh_token_validity_seconds integer NOT NULL,
    redirect_uris character varying(255) NOT NULL,
    authorized_grant_types character varying(255) NOT NULL,
    scopes character varying(255) DEFAULT NULL::character varying,
    auto_approve_scopes character varying(255) DEFAULT NULL::character varying,
    authorities character varying(255) DEFAULT NULL::character varying,
    resource_ids character varying(255) DEFAULT NULL::character varying,
    additional_information character varying(4096) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_oauth2_client OWNER TO sunlin_admin;

--
-- Name: TABLE system_oauth2_client; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_oauth2_client IS 'OAuth2 客户端表';


--
-- Name: COLUMN system_oauth2_client.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.id IS '编号';


--
-- Name: COLUMN system_oauth2_client.client_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.client_id IS '客户端编号';


--
-- Name: COLUMN system_oauth2_client.secret; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.secret IS '客户端密钥';


--
-- Name: COLUMN system_oauth2_client.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.name IS '应用名';


--
-- Name: COLUMN system_oauth2_client.logo; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.logo IS '应用图标';


--
-- Name: COLUMN system_oauth2_client.description; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.description IS '应用描述';


--
-- Name: COLUMN system_oauth2_client.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.status IS '状态';


--
-- Name: COLUMN system_oauth2_client.access_token_validity_seconds; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.access_token_validity_seconds IS '访问令牌的有效期';


--
-- Name: COLUMN system_oauth2_client.refresh_token_validity_seconds; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.refresh_token_validity_seconds IS '刷新令牌的有效期';


--
-- Name: COLUMN system_oauth2_client.redirect_uris; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.redirect_uris IS '可重定向的 URI 地址';


--
-- Name: COLUMN system_oauth2_client.authorized_grant_types; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.authorized_grant_types IS '授权类型';


--
-- Name: COLUMN system_oauth2_client.scopes; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.scopes IS '授权范围';


--
-- Name: COLUMN system_oauth2_client.auto_approve_scopes; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.auto_approve_scopes IS '自动通过的授权范围';


--
-- Name: COLUMN system_oauth2_client.authorities; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.authorities IS '权限';


--
-- Name: COLUMN system_oauth2_client.resource_ids; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.resource_ids IS '资源';


--
-- Name: COLUMN system_oauth2_client.additional_information; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.additional_information IS '附加信息';


--
-- Name: COLUMN system_oauth2_client.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.creator IS '创建者';


--
-- Name: COLUMN system_oauth2_client.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.create_time IS '创建时间';


--
-- Name: COLUMN system_oauth2_client.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.updater IS '更新者';


--
-- Name: COLUMN system_oauth2_client.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.update_time IS '更新时间';


--
-- Name: COLUMN system_oauth2_client.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_client.deleted IS '是否删除';


--
-- Name: system_oauth2_client_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_oauth2_client_seq
    START WITH 43
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_oauth2_client_seq OWNER TO sunlin_admin;

--
-- Name: system_oauth2_code; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_oauth2_code (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    code character varying(32) NOT NULL,
    client_id character varying(255) NOT NULL,
    scopes character varying(255) DEFAULT ''::character varying,
    expires_time timestamp without time zone NOT NULL,
    redirect_uri character varying(255) DEFAULT NULL::character varying,
    state character varying(255) DEFAULT ''::character varying NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_oauth2_code OWNER TO sunlin_admin;

--
-- Name: TABLE system_oauth2_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_oauth2_code IS 'OAuth2 授权码表';


--
-- Name: COLUMN system_oauth2_code.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.id IS '编号';


--
-- Name: COLUMN system_oauth2_code.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.user_id IS '用户编号';


--
-- Name: COLUMN system_oauth2_code.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.user_type IS '用户类型';


--
-- Name: COLUMN system_oauth2_code.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.code IS '授权码';


--
-- Name: COLUMN system_oauth2_code.client_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.client_id IS '客户端编号';


--
-- Name: COLUMN system_oauth2_code.scopes; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.scopes IS '授权范围';


--
-- Name: COLUMN system_oauth2_code.expires_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.expires_time IS '过期时间';


--
-- Name: COLUMN system_oauth2_code.redirect_uri; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.redirect_uri IS '可重定向的 URI 地址';


--
-- Name: COLUMN system_oauth2_code.state; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.state IS '状态';


--
-- Name: COLUMN system_oauth2_code.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.creator IS '创建者';


--
-- Name: COLUMN system_oauth2_code.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.create_time IS '创建时间';


--
-- Name: COLUMN system_oauth2_code.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.updater IS '更新者';


--
-- Name: COLUMN system_oauth2_code.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.update_time IS '更新时间';


--
-- Name: COLUMN system_oauth2_code.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.deleted IS '是否删除';


--
-- Name: COLUMN system_oauth2_code.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_code.tenant_id IS '租户编号';


--
-- Name: system_oauth2_code_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_oauth2_code_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_oauth2_code_seq OWNER TO sunlin_admin;

--
-- Name: system_oauth2_refresh_token; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_oauth2_refresh_token (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    refresh_token character varying(32) NOT NULL,
    user_type smallint NOT NULL,
    client_id character varying(255) NOT NULL,
    scopes character varying(255) DEFAULT NULL::character varying,
    expires_time timestamp without time zone NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_oauth2_refresh_token OWNER TO sunlin_admin;

--
-- Name: TABLE system_oauth2_refresh_token; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_oauth2_refresh_token IS 'OAuth2 刷新令牌';


--
-- Name: COLUMN system_oauth2_refresh_token.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.id IS '编号';


--
-- Name: COLUMN system_oauth2_refresh_token.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.user_id IS '用户编号';


--
-- Name: COLUMN system_oauth2_refresh_token.refresh_token; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.refresh_token IS '刷新令牌';


--
-- Name: COLUMN system_oauth2_refresh_token.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.user_type IS '用户类型';


--
-- Name: COLUMN system_oauth2_refresh_token.client_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.client_id IS '客户端编号';


--
-- Name: COLUMN system_oauth2_refresh_token.scopes; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.scopes IS '授权范围';


--
-- Name: COLUMN system_oauth2_refresh_token.expires_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.expires_time IS '过期时间';


--
-- Name: COLUMN system_oauth2_refresh_token.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.creator IS '创建者';


--
-- Name: COLUMN system_oauth2_refresh_token.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.create_time IS '创建时间';


--
-- Name: COLUMN system_oauth2_refresh_token.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.updater IS '更新者';


--
-- Name: COLUMN system_oauth2_refresh_token.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.update_time IS '更新时间';


--
-- Name: COLUMN system_oauth2_refresh_token.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.deleted IS '是否删除';


--
-- Name: COLUMN system_oauth2_refresh_token.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_oauth2_refresh_token.tenant_id IS '租户编号';


--
-- Name: system_oauth2_refresh_token_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_oauth2_refresh_token_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_oauth2_refresh_token_seq OWNER TO sunlin_admin;

--
-- Name: system_operate_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_operate_log (
    id bigint NOT NULL,
    trace_id character varying(64) DEFAULT ''::character varying NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    type character varying(50) NOT NULL,
    sub_type character varying(50) NOT NULL,
    biz_id bigint NOT NULL,
    action character varying(2000) DEFAULT ''::character varying NOT NULL,
    success boolean DEFAULT true NOT NULL,
    extra character varying(2000) DEFAULT ''::character varying NOT NULL,
    request_method character varying(16) DEFAULT ''::character varying,
    request_url character varying(255) DEFAULT ''::character varying,
    user_ip character varying(50) DEFAULT NULL::character varying,
    user_agent character varying(512) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_operate_log OWNER TO sunlin_admin;

--
-- Name: TABLE system_operate_log; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_operate_log IS '操作日志记录 V2 版本';


--
-- Name: COLUMN system_operate_log.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.id IS '日志主键';


--
-- Name: COLUMN system_operate_log.trace_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.trace_id IS '链路追踪编号';


--
-- Name: COLUMN system_operate_log.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.user_id IS '用户编号';


--
-- Name: COLUMN system_operate_log.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.user_type IS '用户类型';


--
-- Name: COLUMN system_operate_log.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.type IS '操作模块类型';


--
-- Name: COLUMN system_operate_log.sub_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.sub_type IS '操作名';


--
-- Name: COLUMN system_operate_log.biz_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.biz_id IS '操作数据模块编号';


--
-- Name: COLUMN system_operate_log.action; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.action IS '操作内容';


--
-- Name: COLUMN system_operate_log.success; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.success IS '操作结果';


--
-- Name: COLUMN system_operate_log.extra; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.extra IS '拓展字段';


--
-- Name: COLUMN system_operate_log.request_method; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.request_method IS '请求方法名';


--
-- Name: COLUMN system_operate_log.request_url; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.request_url IS '请求地址';


--
-- Name: COLUMN system_operate_log.user_ip; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.user_ip IS '用户 IP';


--
-- Name: COLUMN system_operate_log.user_agent; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.user_agent IS '浏览器 UA';


--
-- Name: COLUMN system_operate_log.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.creator IS '创建者';


--
-- Name: COLUMN system_operate_log.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.create_time IS '创建时间';


--
-- Name: COLUMN system_operate_log.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.updater IS '更新者';


--
-- Name: COLUMN system_operate_log.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.update_time IS '更新时间';


--
-- Name: COLUMN system_operate_log.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.deleted IS '是否删除';


--
-- Name: COLUMN system_operate_log.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_operate_log.tenant_id IS '租户编号';


--
-- Name: system_operate_log_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_operate_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_operate_log_seq OWNER TO sunlin_admin;

--
-- Name: system_post; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_post (
    id bigint NOT NULL,
    code character varying(64) NOT NULL,
    name character varying(50) NOT NULL,
    sort integer NOT NULL,
    status smallint NOT NULL,
    remark character varying(500) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_post OWNER TO sunlin_admin;

--
-- Name: TABLE system_post; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_post IS '岗位信息表';


--
-- Name: COLUMN system_post.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.id IS '岗位ID';


--
-- Name: COLUMN system_post.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.code IS '岗位编码';


--
-- Name: COLUMN system_post.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.name IS '岗位名称';


--
-- Name: COLUMN system_post.sort; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.sort IS '显示顺序';


--
-- Name: COLUMN system_post.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.status IS '状态（0正常 1停用）';


--
-- Name: COLUMN system_post.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.remark IS '备注';


--
-- Name: COLUMN system_post.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.creator IS '创建者';


--
-- Name: COLUMN system_post.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.create_time IS '创建时间';


--
-- Name: COLUMN system_post.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.updater IS '更新者';


--
-- Name: COLUMN system_post.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.update_time IS '更新时间';


--
-- Name: COLUMN system_post.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.deleted IS '是否删除';


--
-- Name: COLUMN system_post.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_post.tenant_id IS '租户编号';


--
-- Name: system_post_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_post_seq
    START WITH 8
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_post_seq OWNER TO sunlin_admin;

--
-- Name: system_role; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_role (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    code character varying(100) NOT NULL,
    sort integer NOT NULL,
    data_scope smallint DEFAULT 1 NOT NULL,
    data_scope_dept_ids character varying(500) DEFAULT ''::character varying NOT NULL,
    status smallint NOT NULL,
    type smallint NOT NULL,
    remark character varying(500) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_role OWNER TO sunlin_admin;

--
-- Name: TABLE system_role; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_role IS '角色信息表';


--
-- Name: COLUMN system_role.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.id IS '角色ID';


--
-- Name: COLUMN system_role.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.name IS '角色名称';


--
-- Name: COLUMN system_role.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.code IS '角色权限字符串';


--
-- Name: COLUMN system_role.sort; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.sort IS '显示顺序';


--
-- Name: COLUMN system_role.data_scope; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.data_scope IS '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）';


--
-- Name: COLUMN system_role.data_scope_dept_ids; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.data_scope_dept_ids IS '数据范围(指定部门数组)';


--
-- Name: COLUMN system_role.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.status IS '角色状态（0正常 1停用）';


--
-- Name: COLUMN system_role.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.type IS '角色类型';


--
-- Name: COLUMN system_role.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.remark IS '备注';


--
-- Name: COLUMN system_role.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.creator IS '创建者';


--
-- Name: COLUMN system_role.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.create_time IS '创建时间';


--
-- Name: COLUMN system_role.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.updater IS '更新者';


--
-- Name: COLUMN system_role.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.update_time IS '更新时间';


--
-- Name: COLUMN system_role.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.deleted IS '是否删除';


--
-- Name: COLUMN system_role.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role.tenant_id IS '租户编号';


--
-- Name: system_role_menu; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_role_menu (
    id bigint NOT NULL,
    role_id bigint NOT NULL,
    menu_id bigint NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_role_menu OWNER TO sunlin_admin;

--
-- Name: TABLE system_role_menu; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_role_menu IS '角色和菜单关联表';


--
-- Name: COLUMN system_role_menu.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.id IS '自增编号';


--
-- Name: COLUMN system_role_menu.role_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.role_id IS '角色ID';


--
-- Name: COLUMN system_role_menu.menu_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.menu_id IS '菜单ID';


--
-- Name: COLUMN system_role_menu.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.creator IS '创建者';


--
-- Name: COLUMN system_role_menu.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.create_time IS '创建时间';


--
-- Name: COLUMN system_role_menu.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.updater IS '更新者';


--
-- Name: COLUMN system_role_menu.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.update_time IS '更新时间';


--
-- Name: COLUMN system_role_menu.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.deleted IS '是否删除';


--
-- Name: COLUMN system_role_menu.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_role_menu.tenant_id IS '租户编号';


--
-- Name: system_role_menu_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_role_menu_seq
    START WITH 9100
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_role_menu_seq OWNER TO sunlin_admin;

--
-- Name: system_role_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_role_seq
    START WITH 163
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_role_seq OWNER TO sunlin_admin;

--
-- Name: system_sms_channel; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_sms_channel (
    id bigint NOT NULL,
    signature character varying(12) NOT NULL,
    code character varying(63) NOT NULL,
    status smallint NOT NULL,
    remark character varying(255) DEFAULT NULL::character varying,
    api_key character varying(128) NOT NULL,
    api_secret character varying(128) DEFAULT NULL::character varying,
    callback_url character varying(255) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_sms_channel OWNER TO sunlin_admin;

--
-- Name: TABLE system_sms_channel; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_sms_channel IS '短信渠道';


--
-- Name: COLUMN system_sms_channel.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.id IS '编号';


--
-- Name: COLUMN system_sms_channel.signature; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.signature IS '短信签名';


--
-- Name: COLUMN system_sms_channel.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.code IS '渠道编码';


--
-- Name: COLUMN system_sms_channel.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.status IS '开启状态';


--
-- Name: COLUMN system_sms_channel.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.remark IS '备注';


--
-- Name: COLUMN system_sms_channel.api_key; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.api_key IS '短信 API 的账号';


--
-- Name: COLUMN system_sms_channel.api_secret; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.api_secret IS '短信 API 的秘钥';


--
-- Name: COLUMN system_sms_channel.callback_url; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.callback_url IS '短信发送回调 URL';


--
-- Name: COLUMN system_sms_channel.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.creator IS '创建者';


--
-- Name: COLUMN system_sms_channel.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.create_time IS '创建时间';


--
-- Name: COLUMN system_sms_channel.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.updater IS '更新者';


--
-- Name: COLUMN system_sms_channel.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.update_time IS '更新时间';


--
-- Name: COLUMN system_sms_channel.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_channel.deleted IS '是否删除';


--
-- Name: system_sms_channel_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_sms_channel_seq
    START WITH 8
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_sms_channel_seq OWNER TO sunlin_admin;

--
-- Name: system_sms_code; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_sms_code (
    id bigint NOT NULL,
    mobile character varying(11) NOT NULL,
    code character varying(6) NOT NULL,
    create_ip character varying(15) NOT NULL,
    scene smallint NOT NULL,
    today_index smallint NOT NULL,
    used smallint NOT NULL,
    used_time timestamp without time zone,
    used_ip character varying(255) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_sms_code OWNER TO sunlin_admin;

--
-- Name: TABLE system_sms_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_sms_code IS '手机验证码';


--
-- Name: COLUMN system_sms_code.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.id IS '编号';


--
-- Name: COLUMN system_sms_code.mobile; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.mobile IS '手机号';


--
-- Name: COLUMN system_sms_code.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.code IS '验证码';


--
-- Name: COLUMN system_sms_code.create_ip; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.create_ip IS '创建 IP';


--
-- Name: COLUMN system_sms_code.scene; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.scene IS '发送场景';


--
-- Name: COLUMN system_sms_code.today_index; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.today_index IS '今日发送的第几条';


--
-- Name: COLUMN system_sms_code.used; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.used IS '是否使用';


--
-- Name: COLUMN system_sms_code.used_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.used_time IS '使用时间';


--
-- Name: COLUMN system_sms_code.used_ip; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.used_ip IS '使用 IP';


--
-- Name: COLUMN system_sms_code.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.creator IS '创建者';


--
-- Name: COLUMN system_sms_code.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.create_time IS '创建时间';


--
-- Name: COLUMN system_sms_code.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.updater IS '更新者';


--
-- Name: COLUMN system_sms_code.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.update_time IS '更新时间';


--
-- Name: COLUMN system_sms_code.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.deleted IS '是否删除';


--
-- Name: COLUMN system_sms_code.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_code.tenant_id IS '租户编号';


--
-- Name: system_sms_code_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_sms_code_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_sms_code_seq OWNER TO sunlin_admin;

--
-- Name: system_sms_log; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_sms_log (
    id bigint NOT NULL,
    channel_id bigint NOT NULL,
    channel_code character varying(63) NOT NULL,
    template_id bigint NOT NULL,
    template_code character varying(63) NOT NULL,
    template_type smallint NOT NULL,
    template_content character varying(255) NOT NULL,
    template_params character varying(255) NOT NULL,
    api_template_id character varying(63) NOT NULL,
    mobile character varying(11) NOT NULL,
    user_id bigint,
    user_type smallint,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time timestamp without time zone,
    api_send_code character varying(63) DEFAULT NULL::character varying,
    api_send_msg character varying(255) DEFAULT NULL::character varying,
    api_request_id character varying(255) DEFAULT NULL::character varying,
    api_serial_no character varying(255) DEFAULT NULL::character varying,
    receive_status smallint DEFAULT 0 NOT NULL,
    receive_time timestamp without time zone,
    api_receive_code character varying(63) DEFAULT NULL::character varying,
    api_receive_msg character varying(255) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_sms_log OWNER TO sunlin_admin;

--
-- Name: TABLE system_sms_log; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_sms_log IS '短信日志';


--
-- Name: COLUMN system_sms_log.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.id IS '编号';


--
-- Name: COLUMN system_sms_log.channel_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.channel_id IS '短信渠道编号';


--
-- Name: COLUMN system_sms_log.channel_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.channel_code IS '短信渠道编码';


--
-- Name: COLUMN system_sms_log.template_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.template_id IS '模板编号';


--
-- Name: COLUMN system_sms_log.template_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.template_code IS '模板编码';


--
-- Name: COLUMN system_sms_log.template_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.template_type IS '短信类型';


--
-- Name: COLUMN system_sms_log.template_content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.template_content IS '短信内容';


--
-- Name: COLUMN system_sms_log.template_params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.template_params IS '短信参数';


--
-- Name: COLUMN system_sms_log.api_template_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.api_template_id IS '短信 API 的模板编号';


--
-- Name: COLUMN system_sms_log.mobile; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.mobile IS '手机号';


--
-- Name: COLUMN system_sms_log.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.user_id IS '用户编号';


--
-- Name: COLUMN system_sms_log.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.user_type IS '用户类型';


--
-- Name: COLUMN system_sms_log.send_status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.send_status IS '发送状态';


--
-- Name: COLUMN system_sms_log.send_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.send_time IS '发送时间';


--
-- Name: COLUMN system_sms_log.api_send_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.api_send_code IS '短信 API 发送结果的编码';


--
-- Name: COLUMN system_sms_log.api_send_msg; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.api_send_msg IS '短信 API 发送失败的提示';


--
-- Name: COLUMN system_sms_log.api_request_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.api_request_id IS '短信 API 发送返回的唯一请求 ID';


--
-- Name: COLUMN system_sms_log.api_serial_no; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.api_serial_no IS '短信 API 发送返回的序号';


--
-- Name: COLUMN system_sms_log.receive_status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.receive_status IS '接收状态';


--
-- Name: COLUMN system_sms_log.receive_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.receive_time IS '接收时间';


--
-- Name: COLUMN system_sms_log.api_receive_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.api_receive_code IS 'API 接收结果的编码';


--
-- Name: COLUMN system_sms_log.api_receive_msg; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.api_receive_msg IS 'API 接收结果的说明';


--
-- Name: COLUMN system_sms_log.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.creator IS '创建者';


--
-- Name: COLUMN system_sms_log.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.create_time IS '创建时间';


--
-- Name: COLUMN system_sms_log.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.updater IS '更新者';


--
-- Name: COLUMN system_sms_log.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.update_time IS '更新时间';


--
-- Name: COLUMN system_sms_log.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_log.deleted IS '是否删除';


--
-- Name: system_sms_log_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_sms_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_sms_log_seq OWNER TO sunlin_admin;

--
-- Name: system_sms_template; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_sms_template (
    id bigint NOT NULL,
    type smallint NOT NULL,
    status smallint NOT NULL,
    code character varying(63) NOT NULL,
    name character varying(63) NOT NULL,
    content character varying(255) NOT NULL,
    params character varying(255) NOT NULL,
    remark character varying(255) DEFAULT NULL::character varying,
    api_template_id character varying(63) NOT NULL,
    channel_id bigint NOT NULL,
    channel_code character varying(63) NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_sms_template OWNER TO sunlin_admin;

--
-- Name: TABLE system_sms_template; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_sms_template IS '短信模板';


--
-- Name: COLUMN system_sms_template.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.id IS '编号';


--
-- Name: COLUMN system_sms_template.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.type IS '模板类型';


--
-- Name: COLUMN system_sms_template.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.status IS '开启状态';


--
-- Name: COLUMN system_sms_template.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.code IS '模板编码';


--
-- Name: COLUMN system_sms_template.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.name IS '模板名称';


--
-- Name: COLUMN system_sms_template.content; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.content IS '模板内容';


--
-- Name: COLUMN system_sms_template.params; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.params IS '参数数组';


--
-- Name: COLUMN system_sms_template.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.remark IS '备注';


--
-- Name: COLUMN system_sms_template.api_template_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.api_template_id IS '短信 API 的模板编号';


--
-- Name: COLUMN system_sms_template.channel_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.channel_id IS '短信渠道编号';


--
-- Name: COLUMN system_sms_template.channel_code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.channel_code IS '短信渠道编码';


--
-- Name: COLUMN system_sms_template.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.creator IS '创建者';


--
-- Name: COLUMN system_sms_template.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.create_time IS '创建时间';


--
-- Name: COLUMN system_sms_template.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.updater IS '更新者';


--
-- Name: COLUMN system_sms_template.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.update_time IS '更新时间';


--
-- Name: COLUMN system_sms_template.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_sms_template.deleted IS '是否删除';


--
-- Name: system_sms_template_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_sms_template_seq
    START WITH 20
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_sms_template_seq OWNER TO sunlin_admin;

--
-- Name: system_social_client; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_social_client (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    social_type smallint NOT NULL,
    user_type smallint NOT NULL,
    client_id character varying(255) NOT NULL,
    client_secret character varying(255) NOT NULL,
    agent_id character varying(255) DEFAULT NULL::character varying,
    public_key character varying(2048) DEFAULT NULL::character varying,
    status smallint NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_social_client OWNER TO sunlin_admin;

--
-- Name: TABLE system_social_client; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_social_client IS '社交客户端表';


--
-- Name: COLUMN system_social_client.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.id IS '编号';


--
-- Name: COLUMN system_social_client.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.name IS '应用名';


--
-- Name: COLUMN system_social_client.social_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.social_type IS '社交平台的类型';


--
-- Name: COLUMN system_social_client.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.user_type IS '用户类型';


--
-- Name: COLUMN system_social_client.client_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.client_id IS '客户端编号';


--
-- Name: COLUMN system_social_client.client_secret; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.client_secret IS '客户端密钥';


--
-- Name: COLUMN system_social_client.agent_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.agent_id IS '代理编号';


--
-- Name: COLUMN system_social_client.public_key; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.public_key IS 'publicKey 公钥';


--
-- Name: COLUMN system_social_client.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.status IS '状态';


--
-- Name: COLUMN system_social_client.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.creator IS '创建者';


--
-- Name: COLUMN system_social_client.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.create_time IS '创建时间';


--
-- Name: COLUMN system_social_client.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.updater IS '更新者';


--
-- Name: COLUMN system_social_client.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.update_time IS '更新时间';


--
-- Name: COLUMN system_social_client.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.deleted IS '是否删除';


--
-- Name: COLUMN system_social_client.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_client.tenant_id IS '租户编号';


--
-- Name: system_social_client_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_social_client_seq
    START WITH 48
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_social_client_seq OWNER TO sunlin_admin;

--
-- Name: system_social_user; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_social_user (
    id bigint NOT NULL,
    type smallint NOT NULL,
    openid character varying(32) NOT NULL,
    token character varying(256) DEFAULT NULL::character varying,
    raw_token_info character varying(1024) NOT NULL,
    nickname character varying(32) NOT NULL,
    avatar character varying(255) DEFAULT NULL::character varying,
    raw_user_info character varying(1024) NOT NULL,
    code character varying(256) NOT NULL,
    state character varying(256) DEFAULT NULL::character varying,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_social_user OWNER TO sunlin_admin;

--
-- Name: TABLE system_social_user; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_social_user IS '社交用户表';


--
-- Name: COLUMN system_social_user.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.id IS '主键(自增策略)';


--
-- Name: COLUMN system_social_user.type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.type IS '社交平台的类型';


--
-- Name: COLUMN system_social_user.openid; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.openid IS '社交 openid';


--
-- Name: COLUMN system_social_user.token; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.token IS '社交 token';


--
-- Name: COLUMN system_social_user.raw_token_info; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.raw_token_info IS '原始 Token 数据，一般是 JSON 格式';


--
-- Name: COLUMN system_social_user.nickname; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.nickname IS '用户昵称';


--
-- Name: COLUMN system_social_user.avatar; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.avatar IS '用户头像';


--
-- Name: COLUMN system_social_user.raw_user_info; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.raw_user_info IS '原始用户数据，一般是 JSON 格式';


--
-- Name: COLUMN system_social_user.code; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.code IS '最后一次的认证 code';


--
-- Name: COLUMN system_social_user.state; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.state IS '最后一次的认证 state';


--
-- Name: COLUMN system_social_user.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.creator IS '创建者';


--
-- Name: COLUMN system_social_user.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.create_time IS '创建时间';


--
-- Name: COLUMN system_social_user.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.updater IS '更新者';


--
-- Name: COLUMN system_social_user.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.update_time IS '更新时间';


--
-- Name: COLUMN system_social_user.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.deleted IS '是否删除';


--
-- Name: COLUMN system_social_user.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user.tenant_id IS '租户编号';


--
-- Name: system_social_user_bind; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_social_user_bind (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    social_type smallint NOT NULL,
    social_user_id bigint NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_social_user_bind OWNER TO sunlin_admin;

--
-- Name: TABLE system_social_user_bind; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_social_user_bind IS '社交绑定表';


--
-- Name: COLUMN system_social_user_bind.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.id IS '主键(自增策略)';


--
-- Name: COLUMN system_social_user_bind.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.user_id IS '用户编号';


--
-- Name: COLUMN system_social_user_bind.user_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.user_type IS '用户类型';


--
-- Name: COLUMN system_social_user_bind.social_type; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.social_type IS '社交平台的类型';


--
-- Name: COLUMN system_social_user_bind.social_user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.social_user_id IS '社交用户的编号';


--
-- Name: COLUMN system_social_user_bind.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.creator IS '创建者';


--
-- Name: COLUMN system_social_user_bind.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.create_time IS '创建时间';


--
-- Name: COLUMN system_social_user_bind.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.updater IS '更新者';


--
-- Name: COLUMN system_social_user_bind.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.update_time IS '更新时间';


--
-- Name: COLUMN system_social_user_bind.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.deleted IS '是否删除';


--
-- Name: COLUMN system_social_user_bind.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_social_user_bind.tenant_id IS '租户编号';


--
-- Name: system_social_user_bind_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_social_user_bind_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_social_user_bind_seq OWNER TO sunlin_admin;

--
-- Name: system_social_user_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_social_user_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_social_user_seq OWNER TO sunlin_admin;

--
-- Name: system_tenant; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_tenant (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    contact_user_id bigint,
    contact_name character varying(30) NOT NULL,
    contact_mobile character varying(500) DEFAULT NULL::character varying,
    status smallint DEFAULT 0 NOT NULL,
    websites character varying(1024) DEFAULT ''::character varying,
    package_id bigint NOT NULL,
    expire_time timestamp without time zone NOT NULL,
    account_count integer NOT NULL,
    creator character varying(64) DEFAULT ''::character varying NOT NULL,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_tenant OWNER TO sunlin_admin;

--
-- Name: TABLE system_tenant; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_tenant IS '租户表';


--
-- Name: COLUMN system_tenant.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.id IS '租户编号';


--
-- Name: COLUMN system_tenant.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.name IS '租户名';


--
-- Name: COLUMN system_tenant.contact_user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.contact_user_id IS '联系人的用户编号';


--
-- Name: COLUMN system_tenant.contact_name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.contact_name IS '联系人';


--
-- Name: COLUMN system_tenant.contact_mobile; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.contact_mobile IS '联系手机';


--
-- Name: COLUMN system_tenant.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.status IS '租户状态';


--
-- Name: COLUMN system_tenant.websites; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.websites IS '绑定域名数组';


--
-- Name: COLUMN system_tenant.package_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.package_id IS '租户套餐编号';


--
-- Name: COLUMN system_tenant.expire_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.expire_time IS '过期时间';


--
-- Name: COLUMN system_tenant.account_count; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.account_count IS '账号数量';


--
-- Name: COLUMN system_tenant.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.creator IS '创建者';


--
-- Name: COLUMN system_tenant.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.create_time IS '创建时间';


--
-- Name: COLUMN system_tenant.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.updater IS '更新者';


--
-- Name: COLUMN system_tenant.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.update_time IS '更新时间';


--
-- Name: COLUMN system_tenant.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant.deleted IS '是否删除';


--
-- Name: system_tenant_package; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_tenant_package (
    id bigint CONSTRAINT system_tenant_package_id_not_null1 NOT NULL,
    name character varying(30) NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark character varying(256) DEFAULT ''::character varying,
    menu_ids character varying(4096) NOT NULL,
    creator character varying(64) DEFAULT ''::character varying NOT NULL,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_tenant_package OWNER TO sunlin_admin;

--
-- Name: TABLE system_tenant_package; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_tenant_package IS '租户套餐表';


--
-- Name: COLUMN system_tenant_package.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.id IS '套餐编号';


--
-- Name: COLUMN system_tenant_package.name; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.name IS '套餐名';


--
-- Name: COLUMN system_tenant_package.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.status IS '租户状态（0正常 1停用）';


--
-- Name: COLUMN system_tenant_package.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.remark IS '备注';


--
-- Name: COLUMN system_tenant_package.menu_ids; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.menu_ids IS '关联的菜单编号';


--
-- Name: COLUMN system_tenant_package.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.creator IS '创建者';


--
-- Name: COLUMN system_tenant_package.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.create_time IS '创建时间';


--
-- Name: COLUMN system_tenant_package.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.updater IS '更新者';


--
-- Name: COLUMN system_tenant_package.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.update_time IS '更新时间';


--
-- Name: COLUMN system_tenant_package.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_tenant_package.deleted IS '是否删除';


--
-- Name: system_tenant_package_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_tenant_package_seq
    START WITH 114
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_tenant_package_seq OWNER TO sunlin_admin;

--
-- Name: system_tenant_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_tenant_seq
    START WITH 123
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_tenant_seq OWNER TO sunlin_admin;

--
-- Name: system_user_post; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_user_post (
    id bigint NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    post_id bigint DEFAULT 0 NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_user_post OWNER TO sunlin_admin;

--
-- Name: TABLE system_user_post; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_user_post IS '用户岗位表';


--
-- Name: COLUMN system_user_post.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.id IS 'id';


--
-- Name: COLUMN system_user_post.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.user_id IS '用户ID';


--
-- Name: COLUMN system_user_post.post_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.post_id IS '岗位ID';


--
-- Name: COLUMN system_user_post.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.creator IS '创建者';


--
-- Name: COLUMN system_user_post.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.create_time IS '创建时间';


--
-- Name: COLUMN system_user_post.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.updater IS '更新者';


--
-- Name: COLUMN system_user_post.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.update_time IS '更新时间';


--
-- Name: COLUMN system_user_post.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.deleted IS '是否删除';


--
-- Name: COLUMN system_user_post.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_post.tenant_id IS '租户编号';


--
-- Name: system_user_post_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_user_post_seq
    START WITH 130
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_user_post_seq OWNER TO sunlin_admin;

--
-- Name: system_user_role; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_user_role (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    role_id bigint NOT NULL,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_user_role OWNER TO sunlin_admin;

--
-- Name: TABLE system_user_role; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_user_role IS '用户和角色关联表';


--
-- Name: COLUMN system_user_role.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.id IS '自增编号';


--
-- Name: COLUMN system_user_role.user_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.user_id IS '用户ID';


--
-- Name: COLUMN system_user_role.role_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.role_id IS '角色ID';


--
-- Name: COLUMN system_user_role.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.creator IS '创建者';


--
-- Name: COLUMN system_user_role.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.create_time IS '创建时间';


--
-- Name: COLUMN system_user_role.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.updater IS '更新者';


--
-- Name: COLUMN system_user_role.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.update_time IS '更新时间';


--
-- Name: COLUMN system_user_role.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.deleted IS '是否删除';


--
-- Name: COLUMN system_user_role.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_user_role.tenant_id IS '租户编号';


--
-- Name: system_user_role_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_user_role_seq
    START WITH 84
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_user_role_seq OWNER TO sunlin_admin;

--
-- Name: system_users; Type: TABLE; Schema: public; Owner: sunlin_admin
--

CREATE TABLE public.system_users (
    id bigint NOT NULL,
    username character varying(30) NOT NULL,
    password character varying(100) DEFAULT ''::character varying NOT NULL,
    nickname character varying(30) NOT NULL,
    remark character varying(500) DEFAULT NULL::character varying,
    dept_id bigint,
    post_ids character varying(255) DEFAULT NULL::character varying,
    email character varying(50) DEFAULT ''::character varying,
    mobile character varying(11) DEFAULT ''::character varying,
    sex smallint DEFAULT 0,
    avatar character varying(512) DEFAULT ''::character varying,
    status smallint DEFAULT 0 NOT NULL,
    login_ip character varying(50) DEFAULT ''::character varying,
    login_date timestamp without time zone,
    creator character varying(64) DEFAULT ''::character varying,
    create_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater character varying(64) DEFAULT ''::character varying,
    update_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.system_users OWNER TO sunlin_admin;

--
-- Name: TABLE system_users; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON TABLE public.system_users IS '用户信息表';


--
-- Name: COLUMN system_users.id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.id IS '用户ID';


--
-- Name: COLUMN system_users.username; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.username IS '用户账号';


--
-- Name: COLUMN system_users.password; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.password IS '密码';


--
-- Name: COLUMN system_users.nickname; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.nickname IS '用户昵称';


--
-- Name: COLUMN system_users.remark; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.remark IS '备注';


--
-- Name: COLUMN system_users.dept_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.dept_id IS '部门ID';


--
-- Name: COLUMN system_users.post_ids; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.post_ids IS '岗位编号数组';


--
-- Name: COLUMN system_users.email; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.email IS '用户邮箱';


--
-- Name: COLUMN system_users.mobile; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.mobile IS '手机号码';


--
-- Name: COLUMN system_users.sex; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.sex IS '用户性别';


--
-- Name: COLUMN system_users.avatar; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.avatar IS '头像地址';


--
-- Name: COLUMN system_users.status; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.status IS '帐号状态（0正常 1停用）';


--
-- Name: COLUMN system_users.login_ip; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.login_ip IS '最后登录IP';


--
-- Name: COLUMN system_users.login_date; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.login_date IS '最后登录时间';


--
-- Name: COLUMN system_users.creator; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.creator IS '创建者';


--
-- Name: COLUMN system_users.create_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.create_time IS '创建时间';


--
-- Name: COLUMN system_users.updater; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.updater IS '更新者';


--
-- Name: COLUMN system_users.update_time; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.update_time IS '更新时间';


--
-- Name: COLUMN system_users.deleted; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.deleted IS '是否删除';


--
-- Name: COLUMN system_users.tenant_id; Type: COMMENT; Schema: public; Owner: sunlin_admin
--

COMMENT ON COLUMN public.system_users.tenant_id IS '租户编号';


--
-- Name: system_users_seq; Type: SEQUENCE; Schema: public; Owner: sunlin_admin
--

CREATE SEQUENCE public.system_users_seq
    START WITH 241
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_users_seq OWNER TO sunlin_admin;

--
-- Name: act_evt_log log_nr_; Type: DEFAULT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_evt_log ALTER COLUMN log_nr_ SET DEFAULT nextval('public.act_evt_log_log_nr__seq'::regclass);


--
-- Name: act_hi_tsk_log id_; Type: DEFAULT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_tsk_log ALTER COLUMN id_ SET DEFAULT nextval('public.act_hi_tsk_log_id__seq'::regclass);


--
-- Data for Name: act_evt_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_evt_log (log_nr_, type_, proc_def_id_, proc_inst_id_, execution_id_, task_id_, time_stamp_, user_id_, data_, lock_owner_, lock_time_, is_processed_) FROM stdin;
\.


--
-- Data for Name: act_ge_bytearray; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ge_bytearray (id_, rev_, name_, deployment_id_, bytes_, generated_) FROM stdin;
\.


--
-- Data for Name: act_ge_property; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ge_property (name_, value_, rev_) FROM stdin;
common.schema.version	8.0.0.0	1
next.dbid	1	1
schema.version	8.0.0.0	1
schema.history	create(8.0.0.0)	1
eventregistry.schema.version	8.0.0.0	1
cfg.execution-related-entities-count	true	1
cfg.task-related-entities-count	true	1
\.


--
-- Data for Name: act_hi_actinst; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_actinst (id_, rev_, proc_def_id_, proc_inst_id_, execution_id_, act_id_, task_id_, call_proc_inst_id_, act_name_, act_type_, assignee_, completed_by_, start_time_, end_time_, transaction_order_, duration_, delete_reason_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_hi_attachment; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_attachment (id_, rev_, user_id_, name_, description_, type_, task_id_, proc_inst_id_, url_, content_id_, time_) FROM stdin;
\.


--
-- Data for Name: act_hi_comment; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_comment (id_, type_, time_, user_id_, task_id_, proc_inst_id_, action_, message_, full_msg_) FROM stdin;
\.


--
-- Data for Name: act_hi_detail; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_detail (id_, type_, proc_inst_id_, execution_id_, task_id_, act_inst_id_, name_, var_type_, rev_, time_, bytearray_id_, double_, long_, text_, text2_) FROM stdin;
\.


--
-- Data for Name: act_hi_entitylink; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_entitylink (id_, link_type_, create_time_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, parent_element_id_, ref_scope_id_, ref_scope_type_, ref_scope_definition_id_, root_scope_id_, root_scope_type_, hierarchy_type_) FROM stdin;
\.


--
-- Data for Name: act_hi_identitylink; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_identitylink (id_, group_id_, type_, user_id_, task_id_, create_time_, proc_inst_id_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_) FROM stdin;
\.


--
-- Data for Name: act_hi_procinst; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_procinst (id_, rev_, proc_inst_id_, business_key_, proc_def_id_, start_time_, end_time_, duration_, start_user_id_, start_act_id_, end_act_id_, super_process_instance_id_, delete_reason_, tenant_id_, name_, callback_id_, callback_type_, reference_id_, reference_type_, propagated_stage_inst_id_, business_status_, end_user_id_, state_) FROM stdin;
\.


--
-- Data for Name: act_hi_taskinst; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_taskinst (id_, rev_, proc_def_id_, task_def_id_, task_def_key_, proc_inst_id_, execution_id_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, propagated_stage_inst_id_, state_, name_, parent_task_id_, description_, owner_, assignee_, start_time_, in_progress_time_, in_progress_started_by_, claim_time_, claimed_by_, suspended_time_, suspended_by_, end_time_, completed_by_, duration_, delete_reason_, priority_, in_progress_due_date_, due_date_, form_key_, category_, tenant_id_, last_updated_time_) FROM stdin;
\.


--
-- Data for Name: act_hi_tsk_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_tsk_log (id_, type_, task_id_, time_stamp_, user_id_, data_, execution_id_, proc_inst_id_, proc_def_id_, scope_id_, scope_definition_id_, sub_scope_id_, scope_type_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_hi_varinst; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_hi_varinst (id_, rev_, proc_inst_id_, execution_id_, task_id_, name_, var_type_, scope_id_, sub_scope_id_, scope_type_, bytearray_id_, double_, long_, text_, text2_, meta_info_, create_time_, last_updated_time_) FROM stdin;
\.


--
-- Data for Name: act_id_bytearray; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_bytearray (id_, rev_, name_, bytes_) FROM stdin;
\.


--
-- Data for Name: act_id_group; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_group (id_, rev_, name_, type_) FROM stdin;
\.


--
-- Data for Name: act_id_info; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_info (id_, rev_, user_id_, type_, key_, value_, password_, parent_id_) FROM stdin;
\.


--
-- Data for Name: act_id_membership; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_membership (user_id_, group_id_) FROM stdin;
\.


--
-- Data for Name: act_id_priv; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_priv (id_, name_) FROM stdin;
\.


--
-- Data for Name: act_id_priv_mapping; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_priv_mapping (id_, priv_id_, user_id_, group_id_) FROM stdin;
\.


--
-- Data for Name: act_id_property; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_property (name_, value_, rev_) FROM stdin;
schema.version	8.0.0.0	1
\.


--
-- Data for Name: act_id_token; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_token (id_, rev_, token_value_, token_date_, ip_address_, user_agent_, user_id_, token_data_) FROM stdin;
\.


--
-- Data for Name: act_id_user; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_id_user (id_, rev_, first_, last_, display_name_, email_, pwd_, picture_id_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_procdef_info; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_procdef_info (id_, proc_def_id_, rev_, info_json_id_) FROM stdin;
\.


--
-- Data for Name: act_re_deployment; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_re_deployment (id_, name_, category_, key_, tenant_id_, deploy_time_, derived_from_, derived_from_root_, parent_deployment_id_, engine_version_) FROM stdin;
\.


--
-- Data for Name: act_re_model; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_re_model (id_, rev_, name_, key_, category_, create_time_, last_update_time_, version_, meta_info_, deployment_id_, editor_source_value_id_, editor_source_extra_value_id_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_re_procdef; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_re_procdef (id_, rev_, category_, name_, key_, version_, deployment_id_, resource_name_, dgrm_resource_name_, description_, has_start_form_key_, has_graphical_notation_, suspension_state_, tenant_id_, derived_from_, derived_from_root_, derived_version_, engine_version_) FROM stdin;
\.


--
-- Data for Name: act_ru_actinst; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_actinst (id_, rev_, proc_def_id_, proc_inst_id_, execution_id_, act_id_, task_id_, call_proc_inst_id_, act_name_, act_type_, assignee_, completed_by_, start_time_, end_time_, duration_, transaction_order_, delete_reason_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_deadletter_job; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_deadletter_job (id_, rev_, category_, type_, exclusive_, execution_id_, process_instance_id_, proc_def_id_, element_id_, element_name_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, correlation_id_, exception_stack_id_, exception_msg_, duedate_, repeat_, handler_type_, handler_cfg_, custom_values_id_, create_time_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_entitylink; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_entitylink (id_, rev_, create_time_, link_type_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, parent_element_id_, ref_scope_id_, ref_scope_type_, ref_scope_definition_id_, root_scope_id_, root_scope_type_, hierarchy_type_) FROM stdin;
\.


--
-- Data for Name: act_ru_event_subscr; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_event_subscr (id_, rev_, event_type_, event_name_, execution_id_, proc_inst_id_, activity_id_, configuration_, created_, proc_def_id_, sub_scope_id_, scope_id_, scope_definition_id_, scope_definition_key_, scope_type_, lock_time_, lock_owner_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_execution; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_execution (id_, rev_, proc_inst_id_, business_key_, parent_id_, proc_def_id_, super_exec_, root_proc_inst_id_, act_id_, is_active_, is_concurrent_, is_scope_, is_event_scope_, is_mi_root_, suspension_state_, cached_ent_state_, tenant_id_, name_, start_act_id_, start_time_, start_user_id_, lock_time_, lock_owner_, is_count_enabled_, evt_subscr_count_, task_count_, job_count_, timer_job_count_, susp_job_count_, deadletter_job_count_, external_worker_job_count_, var_count_, id_link_count_, callback_id_, callback_type_, reference_id_, reference_type_, propagated_stage_inst_id_, business_status_) FROM stdin;
\.


--
-- Data for Name: act_ru_external_job; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_external_job (id_, rev_, category_, type_, lock_exp_time_, lock_owner_, exclusive_, execution_id_, process_instance_id_, proc_def_id_, element_id_, element_name_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, correlation_id_, retries_, exception_stack_id_, exception_msg_, duedate_, repeat_, handler_type_, handler_cfg_, custom_values_id_, create_time_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_history_job; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_history_job (id_, rev_, lock_exp_time_, lock_owner_, retries_, exception_stack_id_, exception_msg_, handler_type_, handler_cfg_, custom_values_id_, adv_handler_cfg_id_, create_time_, scope_type_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_identitylink; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_identitylink (id_, rev_, group_id_, type_, user_id_, task_id_, proc_inst_id_, proc_def_id_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_job; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_job (id_, rev_, category_, type_, lock_exp_time_, lock_owner_, exclusive_, execution_id_, process_instance_id_, proc_def_id_, element_id_, element_name_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, correlation_id_, retries_, exception_stack_id_, exception_msg_, duedate_, repeat_, handler_type_, handler_cfg_, custom_values_id_, create_time_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_suspended_job; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_suspended_job (id_, rev_, category_, type_, exclusive_, execution_id_, process_instance_id_, proc_def_id_, element_id_, element_name_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, correlation_id_, retries_, exception_stack_id_, exception_msg_, duedate_, repeat_, handler_type_, handler_cfg_, custom_values_id_, create_time_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_task; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_task (id_, rev_, execution_id_, proc_inst_id_, proc_def_id_, task_def_id_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, propagated_stage_inst_id_, state_, name_, parent_task_id_, description_, task_def_key_, owner_, assignee_, delegation_, priority_, create_time_, in_progress_time_, in_progress_started_by_, claim_time_, claimed_by_, suspended_time_, suspended_by_, in_progress_due_date_, due_date_, category_, suspension_state_, tenant_id_, form_key_, is_count_enabled_, var_count_, id_link_count_, sub_task_count_) FROM stdin;
\.


--
-- Data for Name: act_ru_timer_job; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_timer_job (id_, rev_, category_, type_, lock_exp_time_, lock_owner_, exclusive_, execution_id_, process_instance_id_, proc_def_id_, element_id_, element_name_, scope_id_, sub_scope_id_, scope_type_, scope_definition_id_, correlation_id_, retries_, exception_stack_id_, exception_msg_, duedate_, repeat_, handler_type_, handler_cfg_, custom_values_id_, create_time_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: act_ru_variable; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.act_ru_variable (id_, rev_, type_, name_, execution_id_, proc_inst_id_, task_id_, scope_id_, sub_scope_id_, scope_type_, bytearray_id_, double_, long_, text_, text2_, meta_info_) FROM stdin;
\.


--
-- Data for Name: dual; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.dual (id) FROM stdin;
1
\.


--
-- Data for Name: flw_channel_definition; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.flw_channel_definition (id_, name_, version_, key_, category_, type_, implementation_, deployment_id_, create_time_, tenant_id_, resource_name_, description_) FROM stdin;
\.


--
-- Data for Name: flw_event_definition; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.flw_event_definition (id_, name_, version_, key_, category_, deployment_id_, tenant_id_, resource_name_, description_) FROM stdin;
\.


--
-- Data for Name: flw_event_deployment; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.flw_event_deployment (id_, name_, category_, deploy_time_, tenant_id_, parent_deployment_id_) FROM stdin;
\.


--
-- Data for Name: flw_event_resource; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.flw_event_resource (id_, name_, deployment_id_, resource_bytes_) FROM stdin;
\.


--
-- Data for Name: flw_ru_batch; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.flw_ru_batch (id_, rev_, type_, search_key_, search_key2_, create_time_, complete_time_, status_, batch_doc_id_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: flw_ru_batch_part; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.flw_ru_batch_part (id_, rev_, batch_id_, type_, scope_id_, sub_scope_id_, scope_type_, search_key_, search_key2_, create_time_, complete_time_, status_, result_doc_id_, tenant_id_) FROM stdin;
\.


--
-- Data for Name: infra_api_access_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_api_access_log (id, trace_id, user_id, user_type, application_name, request_method, request_url, request_params, response_body, user_ip, user_agent, operate_module, operate_name, operate_type, begin_time, end_time, duration, result_code, result_msg, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
\.


--
-- Data for Name: infra_api_error_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_api_error_log (id, trace_id, user_id, user_type, application_name, request_method, request_url, request_params, user_ip, user_agent, exception_time, exception_name, exception_message, exception_root_cause_message, exception_stack_trace, exception_class_name, exception_file_name, exception_method_name, exception_line_number, process_status, process_time, process_user_id, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1		1	2	yudao-server	POST	/admin-api/infra/file/upload	{"query":{},"body":null}	127.0.0.1	curl/8.18.0	2026-11-16 16:32:37.086935	software.amazon.awssdk.services.s3.model.S3Exception	S3Exception: There is a problem with your account that prevents the operation from completing successfully. Please use Contact Us (Service: S3, Status Code: 403, Request ID: eGkAAAB6Vy5seegY) (SDK Attempt Count: 1)	S3Exception: There is a problem with your account that prevents the operation from completing successfully. Please use Contact Us (Service: S3, Status Code: 403, Request ID: eGkAAAB6Vy5seegY) (SDK Attempt Count: 1)	software.amazon.awssdk.services.s3.model.S3Exception: There is a problem with your account that prevents the operation from completing successfully. Please use Contact Us (Service: S3, Status Code: 403, Request ID: eGkAAAB6Vy5seegY) (SDK Attempt Count: 1)\n\tat software.amazon.awssdk.services.s3.model.S3Exception$BuilderImpl.build(S3Exception.java:113)\n\tat software.amazon.awssdk.services.s3.model.S3Exception$BuilderImpl.build(S3Exception.java:61)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.utils.RetryableStageHelper.retryPolicyDisallowedRetryException(RetryableStageHelper.java:251)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.RetryableStage.execute(RetryableStage.java:86)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.RetryableStage.execute(RetryableStage.java:39)\n\tat software.amazon.awssdk.core.internal.http.pipeline.RequestPipelineBuilder$ComposingRequestPipelineStage.execute(RequestPipelineBuilder.java:206)\n\tat software.amazon.awssdk.core.internal.http.StreamManagingStage.execute(StreamManagingStage.java:53)\n\tat software.amazon.awssdk.core.internal.http.StreamManagingStage.execute(StreamManagingStage.java:35)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ApiCallTimeoutTrackingStage.executeWithTimer(ApiCallTimeoutTrackingStage.java:82)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ApiCallTimeoutTrackingStage.execute(ApiCallTimeoutTrackingStage.java:62)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ApiCallTimeoutTrackingStage.execute(ApiCallTimeoutTrackingStage.java:43)\n\tat software.amazon.awssdk.core.internal.http.pipeline.RequestPipelineBuilder$ComposingRequestPipelineStage.execute(RequestPipelineBuilder.java:206)\n\tat software.amazon.awssdk.core.internal.http.pipeline.RequestPipelineBuilder$ComposingRequestPipelineStage.execute(RequestPipelineBuilder.java:206)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ExecutionFailureExceptionReportingStage.execute(ExecutionFailureExceptionReportingStage.java:37)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ExecutionFailureExceptionReportingStage.execute(ExecutionFailureExceptionReportingStage.java:26)\n\tat software.amazon.awssdk.core.internal.http.AmazonSyncHttpClient$RequestExecutionBuilderImpl.execute(AmazonSyncHttpClient.java:213)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.invoke(BaseSyncClientHandler.java:105)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.doExecute(BaseSyncClientHandler.java:176)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.lambda$execute$1(BaseSyncClientHandler.java:82)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.measureApiCall(BaseSyncClientHandler.java:200)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.execute(BaseSyncClientHandler.java:76)\n\tat software.amazon.awssdk.core.client.handler.SdkSyncClientHandler.execute(SdkSyncClien	software.amazon.awssdk.services.s3.model.S3Exception$BuilderImpl	S3Exception.java	build	113	0	\N	0	1	2026-11-16 16:32:37.097711	1	2026-11-16 16:32:37.097711	0	1
2		1	2	yudao-server	POST	/admin-api/infra/file/upload	{"query":{},"body":null}	127.0.0.1	curl/8.18.0	2026-11-16 16:37:06.199627	software.amazon.awssdk.services.s3.model.S3Exception	S3Exception: There is a problem with your account that prevents the operation from completing successfully. Please use Contact Us (Service: S3, Status Code: 403, Request ID: kgIAAAAJr9eqeegY) (SDK Attempt Count: 1)	S3Exception: There is a problem with your account that prevents the operation from completing successfully. Please use Contact Us (Service: S3, Status Code: 403, Request ID: kgIAAAAJr9eqeegY) (SDK Attempt Count: 1)	software.amazon.awssdk.services.s3.model.S3Exception: There is a problem with your account that prevents the operation from completing successfully. Please use Contact Us (Service: S3, Status Code: 403, Request ID: kgIAAAAJr9eqeegY) (SDK Attempt Count: 1)\n\tat software.amazon.awssdk.services.s3.model.S3Exception$BuilderImpl.build(S3Exception.java:113)\n\tat software.amazon.awssdk.services.s3.model.S3Exception$BuilderImpl.build(S3Exception.java:61)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.utils.RetryableStageHelper.retryPolicyDisallowedRetryException(RetryableStageHelper.java:251)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.RetryableStage.execute(RetryableStage.java:86)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.RetryableStage.execute(RetryableStage.java:39)\n\tat software.amazon.awssdk.core.internal.http.pipeline.RequestPipelineBuilder$ComposingRequestPipelineStage.execute(RequestPipelineBuilder.java:206)\n\tat software.amazon.awssdk.core.internal.http.StreamManagingStage.execute(StreamManagingStage.java:53)\n\tat software.amazon.awssdk.core.internal.http.StreamManagingStage.execute(StreamManagingStage.java:35)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ApiCallTimeoutTrackingStage.executeWithTimer(ApiCallTimeoutTrackingStage.java:82)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ApiCallTimeoutTrackingStage.execute(ApiCallTimeoutTrackingStage.java:62)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ApiCallTimeoutTrackingStage.execute(ApiCallTimeoutTrackingStage.java:43)\n\tat software.amazon.awssdk.core.internal.http.pipeline.RequestPipelineBuilder$ComposingRequestPipelineStage.execute(RequestPipelineBuilder.java:206)\n\tat software.amazon.awssdk.core.internal.http.pipeline.RequestPipelineBuilder$ComposingRequestPipelineStage.execute(RequestPipelineBuilder.java:206)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ExecutionFailureExceptionReportingStage.execute(ExecutionFailureExceptionReportingStage.java:37)\n\tat software.amazon.awssdk.core.internal.http.pipeline.stages.ExecutionFailureExceptionReportingStage.execute(ExecutionFailureExceptionReportingStage.java:26)\n\tat software.amazon.awssdk.core.internal.http.AmazonSyncHttpClient$RequestExecutionBuilderImpl.execute(AmazonSyncHttpClient.java:213)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.invoke(BaseSyncClientHandler.java:105)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.doExecute(BaseSyncClientHandler.java:176)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.lambda$execute$1(BaseSyncClientHandler.java:82)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.measureApiCall(BaseSyncClientHandler.java:200)\n\tat software.amazon.awssdk.core.internal.handler.BaseSyncClientHandler.execute(BaseSyncClientHandler.java:76)\n\tat software.amazon.awssdk.core.client.handler.SdkSyncClientHandler.execute(SdkSyncClien	software.amazon.awssdk.services.s3.model.S3Exception$BuilderImpl	S3Exception.java	build	113	0	\N	0	1	2026-11-16 16:37:06.203174	1	2026-11-16 16:37:06.203174	0	1
3		0	2	yudao-server	POST	/admin-api/system/auth/login	{"query":{},"body":"{\\"username\\":\\"SunLin\\",\\"password\\":\\"SunLin@888\\"}"}	127.0.0.1	curl/8.18.0	2026-11-16 16:37:57.894894	org.apache.ibatis.exceptions.PersistenceException	PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。	PSQLException: 这个 statement 已经被关闭。	org.apache.ibatis.exceptions.PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n\tat org.apache.ibatis.exceptions.ExceptionFactory.wrapException(ExceptionFactory.java:30)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:129)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:117)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:344)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy189.selectOne(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:326)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.Mybatis	org.apache.ibatis.exceptions.ExceptionFactory	ExceptionFactory.java	wrapException	30	0	\N	0	\N	2026-11-16 16:37:57.89763	\N	2026-11-16 16:37:57.89763	0	1
4		0	2	yudao-server	POST	/admin-api/system/auth/login	{"query":{},"body":"{\\"username\\":\\"SunLin\\",\\"password\\":\\"SunLin@888\\"}"}	127.0.0.1	curl/8.18.0	2026-11-16 17:36:57.703584	org.apache.ibatis.exceptions.PersistenceException	PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。	PSQLException: 这个 statement 已经被关闭。	org.apache.ibatis.exceptions.PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n\tat org.apache.ibatis.exceptions.ExceptionFactory.wrapException(ExceptionFactory.java:30)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:129)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:117)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:344)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy189.selectOne(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:326)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.Mybatis	org.apache.ibatis.exceptions.ExceptionFactory	ExceptionFactory.java	wrapException	30	0	\N	0	\N	2026-11-16 17:36:57.714714	\N	2026-11-16 17:36:57.714714	0	1
5		0	2	yudao-server	POST	/admin-api/system/auth/login	{"query":{},"body":"{\\"username\\":\\"SunLin\\",\\"password\\":\\"SunLin@888\\"}"}	127.0.0.1	curl/8.18.0	2026-11-16 17:38:31.982186	org.apache.ibatis.exceptions.PersistenceException	PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。	PSQLException: 这个 statement 已经被关闭。	org.apache.ibatis.exceptions.PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n\tat org.apache.ibatis.exceptions.ExceptionFactory.wrapException(ExceptionFactory.java:30)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:129)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:117)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:344)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy189.selectOne(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:326)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.Mybatis	org.apache.ibatis.exceptions.ExceptionFactory	ExceptionFactory.java	wrapException	30	0	\N	0	\N	2026-11-16 17:38:31.992967	\N	2026-11-16 17:38:31.992967	0	1
6		0	2	yudao-server	POST	/admin-api/system/auth/login	{"query":{},"body":"{\\"username\\":\\"SunLin\\",\\"password\\":\\"SunLin@888\\"}"}	127.0.0.1	curl/8.18.0	2026-11-16 17:44:15.747208	org.apache.ibatis.exceptions.PersistenceException	PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。	PSQLException: 这个 statement 已经被关闭。	org.apache.ibatis.exceptions.PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n\tat org.apache.ibatis.exceptions.ExceptionFactory.wrapException(ExceptionFactory.java:30)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:129)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:117)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:344)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy189.selectOne(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:326)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.Mybatis	org.apache.ibatis.exceptions.ExceptionFactory	ExceptionFactory.java	wrapException	30	0	\N	0	\N	2026-11-16 17:44:15.757514	\N	2026-11-16 17:44:15.757514	0	1
7		0	2	yudao-server	POST	/admin-api/system/auth/login	{"query":{},"body":"{\\"username\\":\\"SunLin\\",\\"password\\":\\"SunLin@888\\"}"}	127.0.0.1	curl/8.18.0	2026-11-16 17:44:15.855001	org.apache.ibatis.exceptions.PersistenceException	PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。	PSQLException: 这个 statement 已经被关闭。	org.apache.ibatis.exceptions.PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n\tat org.apache.ibatis.exceptions.ExceptionFactory.wrapException(ExceptionFactory.java:30)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:129)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:117)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:344)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy189.selectOne(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:326)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.Mybatis	org.apache.ibatis.exceptions.ExceptionFactory	ExceptionFactory.java	wrapException	30	0	\N	0	\N	2026-11-16 17:44:15.857047	\N	2026-11-16 17:44:15.857047	0	1
8		0	2	yudao-server	POST	/admin-api/system/auth/login	{"query":{},"body":"{\\"username\\":\\"SunLin\\",\\"password\\":\\"SunLin@888\\"}"}	127.0.0.1	curl/8.18.0	2026-11-16 17:44:15.956815	org.apache.ibatis.exceptions.PersistenceException	PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。	PSQLException: 这个 statement 已经被关闭。	org.apache.ibatis.exceptions.PersistenceException: \n### Error querying database.  Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, tenant_id, create_time, update_time, creator, updater, deleted FROM system_users WHERE deleted = 0 AND (username = ?) AND tenant_id = 1\n### Cause: org.apache.ibatis.type.TypeException: Could not set parameters for mapping: ParameterMapping{property='ew.paramNameValuePairs.MPGENVAL1', mode=IN, javaType=class java.lang.Object, jdbcType=null, numericScale=null, resultMapId='null', jdbcTypeName='null', expression='null'}. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.apache.ibatis.type.TypeException: Error setting non null for parameter #1 with JdbcType null . Try setting a different JdbcType for this parameter or a different configuration property. Cause: org.postgresql.util.PSQLException: 这个 statement 已经被关闭。\n\tat org.apache.ibatis.exceptions.ExceptionFactory.wrapException(ExceptionFactory.java:30)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:129)\n\tat org.apache.ibatis.session.defaults.DefaultSqlSession.selectCursor(DefaultSqlSession.java:117)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:344)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy189.selectOne(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectOne(BaseMapper.java:326)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.Mybatis	org.apache.ibatis.exceptions.ExceptionFactory	ExceptionFactory.java	wrapException	30	0	\N	0	\N	2026-11-16 17:44:15.95874	\N	2026-11-16 17:44:15.95874	0	1
9		0	2	yudao-server	GET	/admin-api/system/dict-data/simple-list	{"query":{},"body":null}	127.0.0.1	curl/8.18.0	2026-11-16 18:04:48.019003	org.springframework.http.converter.HttpMessageNotWritableException	HttpMessageNotWritableException: Could not write JSON: ServletOutputStream failed to write: java.io.IOException: 断开的管道	IOException: 断开的管道	org.springframework.http.converter.HttpMessageNotWritableException: Could not write JSON: ServletOutputStream failed to write: java.io.IOException: 断开的管道\n\tat org.springframework.http.converter.AbstractJacksonHttpMessageConverter.writeInternal(AbstractJacksonHttpMessageConverter.java:444)\n\tat org.springframework.http.converter.AbstractSmartHttpMessageConverter.write(AbstractSmartHttpMessageConverter.java:116)\n\tat org.springframework.web.servlet.mvc.method.annotation.AbstractMessageConverterMethodProcessor.writeWithMessageConverters(AbstractMessageConverterMethodProcessor.java:342)\n\tat org.springframework.web.servlet.mvc.method.annotation.RequestResponseBodyMethodProcessor.handleReturnValue(RequestResponseBodyMethodProcessor.java:213)\n\tat org.springframework.web.method.support.HandlerMethodReturnValueHandlerComposite.handleReturnValue(HandlerMethodReturnValueHandlerComposite.java:77)\n\tat org.springframework.web.servlet.mvc.method.annotation.ServletInvocableHandlerMethod.invokeAndHandle(ServletInvocableHandlerMethod.java:135)\n\tat org.springframework.web.servlet.mvc.method.annotation.RequestMappingHandlerAdapter.invokeHandlerMethod(RequestMappingHandlerAdapter.java:934)\n\tat org.springframework.web.servlet.mvc.method.annotation.RequestMappingHandlerAdapter.handleInternal(RequestMappingHandlerAdapter.java:853)\n\tat org.springframework.web.servlet.mvc.method.AbstractHandlerMethodAdapter.handle(AbstractHandlerMethodAdapter.java:86)\n\tat org.springframework.web.servlet.DispatcherServlet.doDispatch(DispatcherServlet.java:963)\n\tat org.springframework.web.servlet.DispatcherServlet.doService(DispatcherServlet.java:866)\n\tat org.springframework.web.servlet.FrameworkServlet.processRequest(FrameworkServlet.java:1000)\n\tat org.springframework.web.servlet.FrameworkServlet.doGet(FrameworkServlet.java:892)\n\tat jakarta.servlet.http.HttpServlet.service(HttpServlet.java:622)\n\tat org.springframework.web.servlet.FrameworkServlet.service(FrameworkServlet.java:874)\n\tat jakarta.servlet.http.HttpServlet.service(HttpServlet.java:710)\n\tat org.apache.catalina.core.ApplicationFilterChain.doFilter(ApplicationFilterChain.java:132)\n\tat org.apache.tomcat.websocket.server.WsFilter.doFilter(WsFilter.java:59)\n\tat org.apache.catalina.core.ApplicationFilterChain.doFilter(ApplicationFilterChain.java:111)\n\tat com.alibaba.druid.support.jakarta.WebStatFilter.doFilter(WebStatFilter.java:113)\n\tat org.apache.catalina.core.ApplicationFilterChain.doFilter(ApplicationFilterChain.java:111)\n\tat com.sunlin.dit.module.bpm.framework.web.core.FlowableWebFilter.doFilterInternal(FlowableWebFilter.java:30)\n\tat org.springframework.web.filter.OncePerRequestFilter.doFilter(OncePerRequestFilter.java:116)\n\tat org.apache.catalina.core.ApplicationFilterChain.doFilter(ApplicationFilterChain.java:111)\n\tat com.sunlin.dit.framework.tenant.core.security.TenantSecurityWebFilter.doFilterInternal(TenantSecurityWebFilter.java:110)\n\tat org.springframework.web.filter.OncePerRequestFilter.doFilter(OncePerRequestFilter.java:116)\n	org.springframework.http.converter.AbstractJacksonHttpMessageConverter	AbstractJacksonHttpMessageConverter.java	writeInternal	444	0	\N	0	\N	2026-11-16 18:04:48.036565	\N	2026-11-16 18:04:48.036565	0	1
10		1	2	yudao-server	GET	/admin-api/infra/demo01-contact/page	{"query":{"pageNo":"1","pageSize":"10"},"body":null}	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	2026-11-16 20:22:05.962166	org.springframework.jdbc.BadSqlGrammarException	BadSqlGrammarException: \n### Error querying database.  Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo01_contact" does not exist\n  位置：31\n### The error may exist in com/sunlin/dit/module/infra/dal/mysql/demo/demo01/Demo01ContactMapper.java (best guess)\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT COUNT(*) AS total FROM yudao_demo01_contact WHERE deleted = 0 AND tenant_id = 1\n### Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo01_contact" does not exist\n  位置：31\n; bad SQL grammar []	PSQLException: ERROR: relation "yudao_demo01_contact" does not exist\n  位置：31	org.springframework.jdbc.BadSqlGrammarException: \n### Error querying database.  Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo01_contact" does not exist\n  位置：31\n### The error may exist in com/sunlin/dit/module/infra/dal/mysql/demo/demo01/Demo01ContactMapper.java (best guess)\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT COUNT(*) AS total FROM yudao_demo01_contact WHERE deleted = 0 AND tenant_id = 1\n### Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo01_contact" does not exist\n  位置：31\n; bad SQL grammar []\n\tat org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\n\tat org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\n\tat org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\n\tat org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSessionTemplate.java:362)\n\tat jdk.proxy2/jdk.proxy2.$Proxy144.selectList(Unknown Source)\n\tat org.mybatis.spring.SqlSessionTemplate.selectList(SqlSessionTemplate.java:209)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperMethod.executeForMany(MybatisMapperMethod.java:186)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperMethod.execute(MybatisMapperMethod.java:99)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$PlainMethodInvoker.invoke(MybatisMapperProxy.java:156)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy256.selectList(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectPage(BaseMapper.java:487)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy256.selectPage(Unknown Source)\n\tat com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX.selectPage(BaseMapperX.java:67)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy256.selectPage(Unknown Source)\n\tat com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX.selectPage(BaseMapperX.java:54)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.inv	org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator	SQLErrorCodeSQLExceptionTranslator.java	doTranslate	244	0	\N	0	1	2026-11-16 20:22:05.968483	1	2026-11-16 20:22:05.968483	0	1
11		1	2	yudao-server	GET	/admin-api/infra/demo03-student-normal/page	{"query":{"pageNo":"1","pageSize":"10"},"body":null}	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	2026-11-16 20:22:08.438373	org.springframework.jdbc.BadSqlGrammarException	BadSqlGrammarException: \n### Error querying database.  Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n### The error may exist in com/sunlin/dit/module/infra/dal/mysql/demo/demo03/normal/Demo03StudentNormalMapper.java (best guess)\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT COUNT(*) AS total FROM yudao_demo03_student WHERE deleted = 0 AND tenant_id = 1\n### Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n; bad SQL grammar []	PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31	org.springframework.jdbc.BadSqlGrammarException: \n### Error querying database.  Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n### The error may exist in com/sunlin/dit/module/infra/dal/mysql/demo/demo03/normal/Demo03StudentNormalMapper.java (best guess)\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT COUNT(*) AS total FROM yudao_demo03_student WHERE deleted = 0 AND tenant_id = 1\n### Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n; bad SQL grammar []\n\tat org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\n\tat org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\n\tat org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\n\tat org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSessionTemplate.java:362)\n\tat jdk.proxy2/jdk.proxy2.$Proxy144.selectList(Unknown Source)\n\tat org.mybatis.spring.SqlSessionTemplate.selectList(SqlSessionTemplate.java:209)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperMethod.executeForMany(MybatisMapperMethod.java:186)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperMethod.execute(MybatisMapperMethod.java:99)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$PlainMethodInvoker.invoke(MybatisMapperProxy.java:156)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy264.selectList(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectPage(BaseMapper.java:487)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy264.selectPage(Unknown Source)\n\tat com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX.selectPage(BaseMapperX.java:67)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy264.selectPage(Unknown Source)\n\tat com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX.selectPage(BaseMapperX.java:54)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMa	org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator	SQLErrorCodeSQLExceptionTranslator.java	doTranslate	244	0	\N	0	1	2026-11-16 20:22:08.439626	1	2026-11-16 20:22:08.439626	0	1
12		1	2	yudao-server	GET	/admin-api/infra/demo03-student-inner/page	{"query":{"pageNo":"1","pageSize":"10"},"body":null}	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	2026-11-16 20:22:11.254064	org.springframework.jdbc.BadSqlGrammarException	BadSqlGrammarException: \n### Error querying database.  Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n### The error may exist in com/sunlin/dit/module/infra/dal/mysql/demo/demo03/inner/Demo03StudentInnerMapper.java (best guess)\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT COUNT(*) AS total FROM yudao_demo03_student WHERE deleted = 0 AND tenant_id = 1\n### Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n; bad SQL grammar []	PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31	org.springframework.jdbc.BadSqlGrammarException: \n### Error querying database.  Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n### The error may exist in com/sunlin/dit/module/infra/dal/mysql/demo/demo03/inner/Demo03StudentInnerMapper.java (best guess)\n### The error may involve defaultParameterMap\n### The error occurred while setting parameters\n### SQL: SELECT COUNT(*) AS total FROM yudao_demo03_student WHERE deleted = 0 AND tenant_id = 1\n### Cause: org.postgresql.util.PSQLException: ERROR: relation "yudao_demo03_student" does not exist\n  位置：31\n; bad SQL grammar []\n\tat org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator.doTranslate(SQLErrorCodeSQLExceptionTranslator.java:244)\n\tat org.springframework.jdbc.support.AbstractFallbackSQLExceptionTranslator.translate(AbstractFallbackSQLExceptionTranslator.java:102)\n\tat org.mybatis.spring.MyBatisExceptionTranslator.translateExceptionIfPossible(MyBatisExceptionTranslator.java:95)\n\tat org.mybatis.spring.SqlSessionTemplate$SqlSessionInterceptor.invoke(SqlSessionTemplate.java:362)\n\tat jdk.proxy2/jdk.proxy2.$Proxy144.selectList(Unknown Source)\n\tat org.mybatis.spring.SqlSessionTemplate.selectList(SqlSessionTemplate.java:209)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperMethod.executeForMany(MybatisMapperMethod.java:186)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperMethod.execute(MybatisMapperMethod.java:99)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$PlainMethodInvoker.invoke(MybatisMapperProxy.java:156)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy261.selectList(Unknown Source)\n\tat com.baomidou.mybatisplus.core.mapper.BaseMapper.selectPage(BaseMapper.java:487)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy261.selectPage(Unknown Source)\n\tat com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX.selectPage(BaseMapperX.java:67)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy.invoke(MybatisMapperProxy.java:93)\n\tat jdk.proxy2/jdk.proxy2.$Proxy261.selectPage(Unknown Source)\n\tat com.sunlin.dit.framework.mybatis.core.mapper.BaseMapperX.selectPage(BaseMapperX.java:54)\n\tat java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapperProxy$DefaultMethodInvoker.invoke(MybatisMapperProxy.java:172)\n\tat com.baomidou.mybatisplus.core.override.MybatisMapp	org.springframework.jdbc.support.SQLErrorCodeSQLExceptionTranslator	SQLErrorCodeSQLExceptionTranslator.java	doTranslate	244	0	\N	0	1	2026-11-16 20:22:11.256759	1	2026-11-16 20:22:11.256759	0	1
\.


--
-- Data for Name: infra_codegen_column; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_codegen_column (id, table_id, column_name, data_type, column_comment, nullable, primary_key, ordinal_position, java_type, java_field, dict_type, example, create_operation, update_operation, list_operation, list_operation_condition, list_operation_result, html_type, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: infra_codegen_table; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_codegen_table (id, data_source_config_id, scene, table_name, table_comment, remark, module_name, business_name, class_name, class_comment, author, template_type, front_type, parent_menu_id, master_table_id, sub_join_column_id, sub_join_many, tree_parent_column_id, tree_name_column_id, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: infra_config; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) FROM stdin;
2	biz	1	用户管理-账号初始密码	system.user.init-password	123456	f	初始化密码 123456	admin	2021-01-05 17:03:48	1	2024-07-20 17:22:47	0
7	url	2	MySQL 监控的地址	url.druid		t		1	2023-04-07 13:41:16	1	2023-04-07 14:33:38	0
8	url	2	SkyWalking 监控的地址	url.skywalking		t		1	2023-04-07 13:41:16	1	2023-04-07 14:57:03	0
9	url	2	Spring Boot Admin 监控的地址	url.spring-boot-admin		t		1	2023-04-07 13:41:16	1	2023-04-07 14:52:07	0
10	url	2	Swagger 接口文档的地址	url.swagger		t		1	2023-04-07 13:41:16	1	2023-04-07 14:59:00	0
12	test2	2	test3	test4	test5	t	test6	1	2023-12-03 09:55:16	1	2025-04-06 21:00:09	0
13	用户管理-账号初始密码	2	用户管理-注册开关	system.user.register-enabled	true	f		1	2025-04-26 17:23:41	1	2025-04-26 17:23:41	0
\.


--
-- Data for Name: infra_data_source_config; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_data_source_config (id, name, url, username, password, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: infra_file; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_file (id, config_id, name, path, url, type, size, creator, create_time, updater, update_time, deleted) FROM stdin;
1	29	sunlin-upload-test.txt	20261116/sunlin-upload-test.txt	http://127.0.0.1:48080/admin-api/infra/file/29/get/20261116/sunlin-upload-test.txt	text/plain	68	1	2026-11-16 16:40:03.673665	1	2026-11-16 16:40:03.673665	0
2	29	SL-LOGO-avatar.png	20261116/SL-LOGO-avatar.png	http://127.0.0.1:48080/admin-api/infra/file/29/get/20261116/SL-LOGO-avatar.png	image/png	69278	1	2026-11-16 19:20:04.86015	1	2026-11-16 19:20:04.86015	0
\.


--
-- Data for Name: infra_file_config; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) FROM stdin;
4	数据库（示例）	1	我是数据库	f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.db.DBFileClientConfig","domain":"http://127.0.0.1:48080"}	1	2022-03-15 23:56:24	1	2026-09-01 16:54:50	0
24	腾讯云存储（示例）	20	请换成你的密钥！！！	f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"https://cos.ap-shanghai.myqcloud.com","domain":"http://tengxun-oss.iocoder.cn","bucket":"aoteman-1255880240","accessKey":"AKIDAF6WSh1uiIjwqtrOsGSN3WryqTM6cTMt","accessSecret":"X","enablePathStyleAccess":false,"enablePublicAccess":true}	1	2024-11-09 16:03:22	1	2026-07-02 15:35:07	0
25	阿里云存储（示例）	20		f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"oss-cn-beijing.aliyuncs.com","domain":"http://ali-oss.iocoder.cn","bucket":"yunai-aoteman","accessKey":"LTAI5tEQLgnDyjh3WpNcdMKA","accessSecret":"X","enablePathStyleAccess":false,"enablePublicAccess":true}	1	2024-11-09 16:47:08	1	2026-07-02 15:35:07	0
26	火山云存储（示例）	20		f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"tos-s3-cn-beijing.volces.com","domain":null,"bucket":"yunai","accessKey":"AKLTZjc3Zjc4MzZmMjU3NDk0ZTgxYmIyMmFkNTIwMDI1ZGE","accessSecret":"X==","enablePathStyleAccess":false,"enablePublicAccess":true}	1	2024-11-09 16:56:42	1	2026-07-02 15:35:07	0
27	华为云存储（示例）	20		f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"obs.cn-east-3.myhuaweicloud.com","domain":"","bucket":"sunlin","accessKey":"PVDONDEIOTW88LF8DC4U","accessSecret":"X","enablePathStyleAccess":false,"enablePublicAccess":true}	1	2024-11-09 17:18:41	1	2026-07-02 15:35:07	0
28	MinIO 存储（示例）	20		f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://127.0.0.1:9000","domain":"http://127.0.0.1:9000/sunlin","bucket":"sunlin","accessKey":"admin","accessSecret":"password","enablePathStyleAccess":false,"enablePublicAccess":true}	1	2024-11-09 17:43:10	1	2026-07-02 15:35:07	0
30	SFTP 存储（示例）	12		f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.sftp.SftpFileClientConfig","basePath":"/upload","domain":"http://127.0.0.1:48080","host":"127.0.0.1","port":2222,"username":"foo","password":"pass"}	1	2025-05-02 16:34:10	1	2026-07-02 15:35:07	0
34	七牛云存储【私有】（示例）	20	请换成你自己的密钥！！！	f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"s3.cn-south-1.qiniucs.com","domain":"http://t151glocd.hn-bkt.clouddn.com","bucket":"ruoyi-vue-pro-private","accessKey":"3TvrJ70gl2Gt6IBe7_IZT1F6i_k0iMuRtyEv4EyS","accessSecret":"wd0tbVBYlp0S-ihA8Qg2hPLncoP83wyrIq24OZuY","enablePathStyleAccess":false,"enablePublicAccess":false}	1	2025-08-17 21:22:00	1	2026-07-02 15:35:07	0
35	1	20	1	f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://www.baidu.com","domain":"http://www.xxx.com","bucket":"1","accessKey":"2","accessSecret":"3","enablePathStyleAccess":false,"enablePublicAccess":false,"region":"1"}	1	2025-10-02 14:32:12	1	2026-07-02 15:35:07	0
22	七牛存储器（示例）	20	请换成你自己的密钥！！！	f	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"s3-cn-south-1.qiniucs.com","domain":"http://test.sunlin.example.com","bucket":"ruoyi-vue-pro","accessKey":"3TvrJ70gl2Gt6IBe7_IZT1F6i_k0iMuRtyEv4EyS","accessSecret":"wd0tbVBYlp0S-ihA8Qg2hPLncoP83wyrIq24OZuY","enablePathStyleAccess":false,"enablePublicAccess":true,"region":null}	1	2024-01-13 22:11:12	1	2026-09-01 16:54:50	0
29	本地存储（示例）	10	mac/linux 使用 /，windows 使用 \\	t	{"@class":"com.sunlin.dit.module.infra.framework.file.core.client.local.LocalFileClientConfig","basePath":"/home/liaozip/data/sunlin-files","domain":"http://127.0.0.1:48080"}	1	2025-05-02 11:25:45	1	2026-11-16 16:39:08.97748	0
\.


--
-- Data for Name: infra_file_content; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_file_content (id, config_id, path, content, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: infra_job; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_job (id, name, status, handler_name, handler_param, cron_expression, retry_count, retry_interval, monitor_timeout, creator, create_time, updater, update_time, deleted) FROM stdin;
5	支付通知 Job	2	payNotifyJob	\N	* * * * * ?	0	0	0	1	2021-10-27 08:34:42	1	2024-09-12 13:32:48	0
17	支付订单同步 Job	2	payOrderSyncJob	\N	0 0/1 * * * ?	0	0	0	1	2023-07-22 14:36:26	1	2023-07-22 15:39:08	0
18	支付订单过期 Job	2	payOrderExpireJob	\N	0 0/1 * * * ?	0	0	0	1	2023-07-22 15:36:23	1	2023-07-22 15:39:54	0
19	退款订单的同步 Job	2	payRefundSyncJob	\N	0 0/1 * * * ?	0	0	0	1	2023-07-23 21:03:44	1	2023-07-23 21:09:00	0
21	Mall 交易订单的自动过期 Job	2	tradeOrderAutoCancelJob		0 * * * * ?	3	0	0	1	2023-09-25 23:43:26	1	2025-10-02 11:08:34	0
22	Mall 交易订单的自动收货 Job	2	tradeOrderAutoReceiveJob		0 * * * * ?	3	0	0	1	2023-09-26 19:23:53	1	2025-10-02 11:08:36	0
23	Mall 交易订单的自动评论 Job	2	tradeOrderAutoCommentJob		0 * * * * ?	3	0	0	1	2023-09-26 23:38:29	1	2025-10-02 11:08:38	0
24	Mall 佣金解冻 Job	2	brokerageRecordUnfreezeJob		0 * * * * ?	3	0	0	1	2023-09-28 22:01:46	1	2025-10-02 11:08:04	0
25	访问日志清理 Job	2	accessLogCleanJob		0 0 0 * * ?	3	0	0	1	2023-10-03 10:59:41	1	2023-10-03 11:01:10	0
26	错误日志清理 Job	2	errorLogCleanJob		0 0 0 * * ?	3	0	0	1	2023-10-03 11:00:43	1	2023-10-03 11:01:12	0
27	任务日志清理 Job	2	jobLogCleanJob		0 0 0 * * ?	3	0	0	1	2023-10-03 11:01:33	1	2024-09-12 13:40:34	0
33	demoJob	2	demoJob		0 * * * * ?	1	1	0	1	2024-10-27 19:38:46	1	2025-05-10 18:13:54	0
35	转账订单的同步 Job	2	payTransferSyncJob		0 * * * * ?	0	0	0	1	2025-05-10 17:35:54	1	2025-05-10 18:13:52	0
36	IoT 设备离线检查 Job	2	iotDeviceOfflineCheckJob		0 * * * * ?	0	0	0	1	2025-07-03 23:48:44	"1"	2025-07-03 23:48:47	0
37	IoT OTA 升级推送 Job	2	iotOtaUpgradeJob		0 * * * * ?	0	0	0	1	2025-07-03 23:49:07	"1"	2025-07-03 23:49:13	0
38	Mall 拼团过期 Job	2	combinationRecordExpireJob		0 * * * * ?	0	0	0	1	2025-10-02 11:07:11	1	2025-10-02 11:07:14	0
39	Mall 优惠券过期 Job	2	couponExpireJob		0 * * * * ?	0	0	0	1	2025-10-02 11:07:34	1	2025-10-02 11:07:37	0
40	Mall 商品统计 Job	2	productStatisticsJob		0 0 0 * * ?	0	0	0	1	2025-11-22 18:51:25	1	2025-11-22 18:56:21	0
41	CMS 文章生命周期 Job	1	cmsArticleLifecycleJob		0 * * * * ?	0	0	0	admin	2026-07-10 09:05:55	admin	2026-07-10 09:05:55	0
7111	HRM 薪资调整生效	1	hrmSalaryChangeJob	2026-08-01	0 10 0 * * ?	3	60000	1800000	admin	2026-07-18 10:29:44	1	2026-07-30 15:08:29	0
7112	HRM 绩效申诉超期处理	2	hrmPerformanceAppealTimeoutJob		0 */5 * * * ?	3	60000	1800000	admin	2026-08-02 12:47:22	admin	2026-08-02 12:47:22	0
12901	CMS 人访问日志清理 Job	1	cmsVisitLogCleanupJob	3	0 15 3 * * ?	1	1000	300000	admin	2026-07-10 09:05:55	admin	2026-07-16 03:35:10	0
12902	CMS 人访问统计预聚合 Job	1	cmsVisitAggregationJob		40 * * * * ?	1	1000	300000	admin	2026-07-10 18:31:16	1	2026-07-11 07:46:35	0
12903	HRM 员工生命周期生效	1	hrmEmployeeChangeJob		0 5 0 * * ?	3	60000	1800000	1	2026-08-02 21:16:44	1	2026-08-02 21:16:44	0
12904	CMS 静态化任务兜底 Job	1	cmsStaticTaskJob		0 * * * * ?	0	0	0	admin	2026-08-19 23:06:46	admin	2026-08-19 23:06:46	0
12905	CMS 每日全站静态化 Job	1	cmsStaticTaskFullGenerateJob		0 0 2 * * ?	0	0	0	admin	2026-08-19 23:06:46	admin	2026-08-19 23:06:46	0
12906	PMS 知识库回收站清理 Job	1	pmsKnowledgeRecycleCleanJob		0 0 2 * * ?	3	60000	0	1	2026-08-31 22:15:54	1	2026-08-31 22:15:54	0
12907	CMS 采集任务兜底 Job	1	cmsCollectionDispatchJob		0 * * * * ?	0	0	0	admin	2026-09-04 23:10:54	admin	2026-09-04 23:10:54	0
12908	OA 日程提醒	1	oaScheduleReminderJob		0 * * * * ?	0	0	0	1	2026-09-16 23:12:22	1	2026-09-16 23:12:22	0
\.


--
-- Data for Name: infra_job_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.infra_job_log (id, job_id, handler_name, handler_param, execute_index, begin_time, end_time, duration, status, result, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: sunlin_demo01_contact; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.sunlin_demo01_contact (id, name, sex, birthday, description, avatar, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	土豆	2	2023-11-07 00:00:00	<p>天蚕土豆！呀</p>	http://127.0.0.1:48080/admin-api/infra/file/4/get/46f8fa1a37db3f3960d8910ff2fe3962ab3b2db87cf2f8ccb4dc8145b8bdf237.jpeg	1	2023-11-15 23:34:30	1	2023-11-15 23:47:39	0	1
\.


--
-- Data for Name: sunlin_demo02_category; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.sunlin_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	土豆	0	1	2023-11-15 23:34:30	1	2023-11-16 20:24:23	0	1
2	番茄	0	1	2023-11-16 20:24:00	1	2023-11-16 20:24:15	0	1
3	怪怪	0	1	2023-11-16 20:24:32	1	2023-11-16 20:24:32	0	1
4	小番茄	2	1	2023-11-16 20:24:39	1	2023-11-16 20:24:39	0	1
5	大番茄	2	1	2023-11-16 20:24:46	1	2023-11-16 20:24:46	0	1
6	11	3	1	2023-11-24 19:29:34	1	2023-11-24 19:29:34	0	1
7	1	0	1	2025-10-01 09:19:20	1	2025-10-01 09:19:20	0	1
\.


--
-- Data for Name: sunlin_demo03_course; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.sunlin_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
2	2	语文	66	1	2023-11-16 23:21:49	1	2024-09-17 10:55:30	1	1
3	2	数学	22	1	2023-11-16 23:21:49	1	2024-09-17 10:55:30	1	1
6	5	体育	23	1	2023-11-16 23:22:46	1	2023-11-16 15:44:40	1	1
7	5	计算机	11	1	2023-11-16 23:22:46	1	2023-11-16 15:44:40	1	1
8	5	体育	23	1	2023-11-16 23:22:46	1	2023-11-16 15:47:09	1	1
9	5	计算机	11	1	2023-11-16 23:22:46	1	2023-11-16 15:47:09	1	1
10	5	体育	23	1	2023-11-16 23:22:46	1	2024-09-17 10:55:28	1	1
11	5	计算机	11	1	2023-11-16 23:22:46	1	2024-09-17 10:55:28	1	1
12	2	电脑	33	1	2023-11-17 00:20:42	1	2023-11-16 16:20:45	1	1
13	9	滑雪	12	1	2023-11-17 13:13:20	1	2024-09-17 10:55:26	1	1
14	9	滑雪	12	1	2023-11-17 13:13:20	1	2024-09-17 10:55:49	1	1
15	5	体育	23	1	2023-11-16 23:22:46	1	2024-09-17 18:55:29	0	1
16	5	计算机	11	1	2023-11-16 23:22:46	1	2024-09-17 18:55:29	0	1
17	2	语文	66	1	2023-11-16 23:21:49	1	2024-09-17 18:55:31	0	1
18	2	数学	22	1	2023-11-16 23:21:49	1	2024-09-17 18:55:31	0	1
19	9	滑雪	12	1	2023-11-17 13:13:20	1	2025-04-19 02:49:03	1	1
20	9	滑雪	12	1	2023-11-17 13:13:20	1	2026-06-27 08:42:44	0	1
\.


--
-- Data for Name: sunlin_demo03_grade; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.sunlin_demo03_grade (id, student_id, name, teacher, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
7	2	三年 2 班	周杰伦	1	2023-11-16 23:21:49	1	2024-09-17 18:55:31	0	1
8	5	华为	遥遥领先	1	2023-11-16 23:22:46	1	2024-09-17 18:55:29	0	1
9	9	小图	小娃111	1	2023-11-17 13:10:23	1	2026-06-27 08:42:44	0	1
\.


--
-- Data for Name: sunlin_demo03_student; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.sunlin_demo03_student (id, name, sex, birthday, description, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
2	小白	1	2023-11-16 00:00:00	<p>厉害</p>	1	2023-11-16 23:21:49	1	2024-09-17 18:55:31	0	1
5	大黑	2	2023-11-13 00:00:00	<p>你在教我做事?</p>	1	2023-11-16 23:22:46	1	2024-09-17 18:55:29	0	1
9	小花	1	2023-11-07 00:00:00	<p>哈哈哈</p>	1	2023-11-17 00:04:47	1	2026-06-27 08:42:44	0	1
\.


--
-- Data for Name: system_dept; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
100	燊霖数智	0	0	1	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47	1	2026-01-04 18:01:12	0	1
101	深圳总公司	100	1	104	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47	1	2025-03-29 15:49:55	0	1
102	长沙分公司	100	2	\N	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47		2021-12-15 05:01:40	0	1
103	研发部门	101	1	104	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47	1	2026-01-04 18:01:24	0	1
104	市场部门	101	2	\N	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47		2021-12-15 05:01:38	0	1
105	测试部门	101	3	\N	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47	1	2022-05-16 20:25:15	0	1
106	财务部门	101	4	103	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47	103	2022-01-15 21:32:22	0	1
107	运维部门	101	5	1	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47	1	2023-12-02 09:28:22	0	1
108	市场部门	102	1	\N	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47	1	2022-02-16 08:35:45	0	1
109	财务部门	102	2	\N	15888888888	ry@qq.com	0	admin	2021-01-05 17:03:47		2021-12-15 05:01:29	0	1
112	产品部门	101	100	1	\N	\N	1	1	2023-12-02 09:45:13	1	2023-12-02 09:45:31	0	1
113	支持部门	102	3	104	\N	\N	1	1	2023-12-02 09:47:38	1	2025-03-29 15:00:56	0	1
116	某个子部门	0	1	\N	\N	\N	0	1	2025-12-08 14:51:12	1	2025-12-08 14:51:12	0	1
117	某个子部门 2	0	2	\N	\N	\N	0	1	2025-12-08 14:51:25	1	2025-12-08 14:51:25	0	1
\.


--
-- Data for Name: system_dict_data; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) FROM stdin;
1	1	男	1	system_user_sex	0	primary	A	性别男	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
2	2	女	2	system_user_sex	0	success		性别女	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
3	1	正常	1	infra_job_status	0	success		正常状态	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
4	2	暂停	2	infra_job_status	0	danger		停用状态	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
5	1	系统内置	1	infra_config_type	0	danger		参数类型 - 系统内置	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
6	2	自定义	2	infra_config_type	0	primary		参数类型 - 自定义	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
7	1	通知	1	system_notice_type	0	success		通知	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
8	2	公告	2	system_notice_type	0	info		公告	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
9	0	其它	0	infra_operate_type	0	default		其它操作	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
10	1	查询	1	infra_operate_type	0	info		查询操作	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
11	2	新增	2	infra_operate_type	0	primary		新增操作	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
12	3	修改	3	infra_operate_type	0	warning		修改操作	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
13	4	删除	4	infra_operate_type	0	danger		删除操作	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
14	5	导出	5	infra_operate_type	0	default		导出操作	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
15	6	导入	6	infra_operate_type	0	default		导入操作	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
16	1	开启	0	common_status	0	primary		开启状态	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
17	2	关闭	1	common_status	0	info		关闭状态	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
18	1	目录	1	system_menu_type	0			目录	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
19	2	菜单	2	system_menu_type	0			菜单	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
20	3	按钮	3	system_menu_type	0			按钮	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
21	1	内置	1	system_role_type	0	danger		内置角色	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
22	2	自定义	2	system_role_type	0	primary		自定义角色	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
23	1	全部数据权限	1	system_data_scope	0			全部数据权限	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
24	2	指定部门数据权限	2	system_data_scope	0			指定部门数据权限	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
25	3	本部门数据权限	3	system_data_scope	0			本部门数据权限	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
26	4	本部门及以下数据权限	4	system_data_scope	0			本部门及以下数据权限	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
27	5	仅本人数据权限	5	system_data_scope	0			仅本人数据权限	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
28	0	成功	0	system_login_result	0	success		登陆结果 - 成功		2021-01-18 06:17:36	1	2026-08-14 01:49:42	0
29	10	账号或密码不正确	10	system_login_result	0	primary		登陆结果 - 账号或密码不正确		2021-01-18 06:17:54	1	2026-08-14 01:49:42	0
30	20	用户被禁用	20	system_login_result	0	warning		登陆结果 - 用户被禁用		2021-01-18 06:17:54	1	2026-08-14 01:49:42	0
31	30	验证码不存在	30	system_login_result	0	info		登陆结果 - 验证码不存在		2021-01-18 06:17:54	1	2026-08-14 01:49:42	0
32	31	验证码不正确	31	system_login_result	0	info		登陆结果 - 验证码不正确		2021-01-18 06:17:54	1	2026-08-14 01:49:42	0
33	100	未知异常	100	system_login_result	0	danger		登陆结果 - 未知异常		2021-01-18 06:17:54	1	2026-08-14 01:49:42	0
34	1	是	true	infra_boolean_string	0	danger		Boolean 是否类型 - 是		2021-01-19 03:20:55	1	2026-08-14 01:49:42	0
35	1	否	false	infra_boolean_string	0	info		Boolean 是否类型 - 否		2021-01-19 03:20:55	1	2026-08-14 01:49:42	0
36	1	单表（增删改查）	1	infra_codegen_template_type	0			\N		2021-02-05 07:09:06		2026-08-14 01:49:42	0
37	2	树表（增删改查）	2	infra_codegen_template_type	0			\N		2021-02-05 07:14:46		2026-08-14 01:49:42	0
38	0	初始化中	0	infra_job_status	0	primary		\N		2021-02-07 07:46:49	1	2026-08-14 01:49:42	0
39	0	运行中	0	infra_job_log_status	0	primary		RUNNING		2021-02-08 10:04:24	1	2026-08-14 01:49:42	0
40	1	成功	1	infra_job_log_status	0	success		\N		2021-02-08 10:06:57	1	2026-08-14 01:49:42	0
41	2	失败	2	infra_job_log_status	0	warning		失败		2021-02-08 10:07:38	1	2026-08-14 01:49:42	0
42	1	会员	1	user_type	0	primary		\N		2021-02-26 00:16:27	1	2026-08-14 01:49:42	0
43	2	管理员	2	user_type	0	success		\N		2021-02-26 00:16:34	1	2026-08-14 01:49:42	0
44	0	未处理	0	infra_api_error_log_process_status	0	primary		\N		2021-02-26 07:07:19	1	2026-08-14 01:49:42	0
45	1	已处理	1	infra_api_error_log_process_status	0	success		\N		2021-02-26 07:07:26	1	2026-08-14 01:49:42	0
46	2	已忽略	2	infra_api_error_log_process_status	0	danger		\N		2021-02-26 07:07:34	1	2026-08-14 01:49:42	0
47	1	阿里云	ALIYUN	system_sms_channel_code	0	primary		\N	1	2021-04-05 01:05:26	1	2026-08-14 01:49:42	0
48	1	验证码	1	system_sms_template_type	0	warning		\N	1	2021-04-05 21:50:57	1	2026-08-14 01:49:42	0
49	2	通知	2	system_sms_template_type	0	primary		\N	1	2021-04-05 21:51:08	1	2026-08-14 01:49:42	0
50	0	营销	3	system_sms_template_type	0	danger		\N	1	2021-04-05 21:51:15	1	2026-08-14 01:49:42	0
51	0	初始化	0	system_sms_send_status	0	primary		\N	1	2021-04-11 20:18:33	1	2026-08-14 01:49:42	0
52	1	发送成功	10	system_sms_send_status	0	success		\N	1	2021-04-11 20:18:43	1	2026-08-14 01:49:42	0
53	2	发送失败	20	system_sms_send_status	0	danger		\N	1	2021-04-11 20:18:49	1	2026-08-14 01:49:42	0
54	3	不发送	30	system_sms_send_status	0	info		\N	1	2021-04-11 20:19:44	1	2026-08-14 01:49:42	0
55	0	等待结果	0	system_sms_receive_status	0	primary		\N	1	2021-04-11 20:27:43	1	2026-08-14 01:49:42	0
56	1	接收成功	10	system_sms_receive_status	0	success		\N	1	2021-04-11 20:29:25	1	2026-08-14 01:49:42	0
57	2	接收失败	20	system_sms_receive_status	0	danger		\N	1	2021-04-11 20:29:31	1	2026-08-14 01:49:42	0
58	0	调试(钉钉)	DEBUG_DING_TALK	system_sms_channel_code	0	info		\N	1	2021-04-13 00:20:37	1	2026-08-14 01:49:42	0
59	100	账号登录	100	system_login_type	0	primary		账号登录	1	2021-10-06 00:52:02	1	2026-08-14 01:49:42	0
60	101	社交登录	101	system_login_type	0	info		社交登录	1	2021-10-06 00:52:17	1	2026-08-14 01:49:42	0
61	200	主动登出	200	system_login_type	0	primary		主动登出	1	2021-10-06 00:52:58	1	2026-08-14 01:49:42	0
62	202	强制登出	202	system_login_type	0	danger		强制退出	1	2021-10-06 00:53:41	1	2026-08-14 01:49:42	0
63	0	病假	1	bpm_oa_leave_type	0	primary		\N	1	2021-09-21 22:35:28	1	2026-08-14 01:49:42	0
64	1	事假	2	bpm_oa_leave_type	0	info		\N	1	2021-09-21 22:36:11	1	2026-08-14 01:49:42	0
65	2	婚假	3	bpm_oa_leave_type	0	warning		\N	1	2021-09-21 22:36:38	1	2026-08-14 01:49:42	0
66	0	微信 Wap 网站支付	wx_wap	pay_channel_code	0	success		微信 Wap 网站支付	1	2023-07-19 20:08:06	1	2026-08-14 01:49:42	0
67	1	微信公众号支付	wx_pub	pay_channel_code	0	success		微信公众号支付	1	2021-12-03 10:40:24	1	2026-08-14 01:49:42	0
68	2	微信小程序支付	wx_lite	pay_channel_code	0	success		微信小程序支付	1	2021-12-03 10:41:06	1	2026-08-14 01:49:42	0
69	3	微信 App 支付	wx_app	pay_channel_code	0	success		微信 App 支付	1	2021-12-03 10:41:20	1	2026-08-14 01:49:42	0
70	10	支付宝 PC 网站支付	alipay_pc	pay_channel_code	0	primary		支付宝 PC 网站支付	1	2021-12-03 10:42:09	1	2026-08-14 01:49:42	0
71	11	支付宝 Wap 网站支付	alipay_wap	pay_channel_code	0	primary		支付宝 Wap 网站支付	1	2021-12-03 10:42:26	1	2026-08-14 01:49:42	0
72	12	支付宝 App 支付	alipay_app	pay_channel_code	0	primary		支付宝 App 支付	1	2021-12-03 10:42:55	1	2026-08-14 01:49:42	0
73	14	支付宝扫码支付	alipay_qr	pay_channel_code	0	primary		支付宝扫码支付	1	2021-12-03 10:43:10	1	2026-08-14 01:49:42	0
74	10	通知成功	10	pay_notify_status	0	success		通知成功	1	2021-12-03 11:02:41	1	2026-08-14 01:49:42	0
75	20	通知失败	20	pay_notify_status	0	danger		通知失败	1	2021-12-03 11:02:59	1	2026-08-14 01:49:42	0
76	0	等待通知	0	pay_notify_status	0	info		未通知	1	2021-12-03 11:03:10	1	2026-08-14 01:49:42	0
77	10	支付成功	10	pay_order_status	0	success		支付成功	1	2021-12-03 11:18:29	1	2026-08-14 01:49:42	0
78	30	支付关闭	30	pay_order_status	0	info		支付关闭	1	2021-12-03 11:18:42	1	2026-08-14 01:49:42	0
79	0	等待支付	0	pay_order_status	0	info		未支付	1	2021-12-03 11:18:18	1	2026-08-14 01:49:42	0
80	5	首页	1	promotion_banner_position	0	warning			1	2023-10-11 07:45:24	1	2026-08-14 01:49:42	0
81	4	秒杀活动页	2	promotion_banner_position	0	warning			1	2023-10-11 07:45:24	1	2026-08-14 01:49:42	0
82	3	砍价活动页	3	promotion_banner_position	0	warning			1	2023-10-11 07:45:24	1	2026-08-14 01:49:42	0
83	2	限时折扣页	4	promotion_banner_position	0	warning			1	2023-10-11 07:45:24	1	2026-08-14 01:49:42	0
84	1	满减送页	5	promotion_banner_position	0	warning			1	2023-10-11 07:45:24	1	2026-08-14 01:49:42	0
85	0	等待退款	0	pay_refund_status	0	info		等待退款	1	2021-12-10 16:44:59	1	2026-08-14 01:49:42	0
86	20	退款失败	20	pay_refund_status	0	danger		退款失败	1	2021-12-10 16:45:10	1	2026-08-14 01:49:42	0
87	10	退款成功	10	pay_refund_status	0	success		退款成功	1	2021-12-10 16:46:26	1	2026-08-14 01:49:42	0
88	1	审批中	1	bpm_process_instance_status	0	default		流程实例的状态 - 进行中	1	2022-01-07 23:47:22	1	2026-08-14 01:49:42	0
89	2	审批通过	2	bpm_process_instance_status	0	success		流程实例的状态 - 已完成	1	2022-01-07 23:47:49	1	2026-08-14 01:49:42	0
90	1	审批中	1	bpm_task_status	0	primary		流程实例的结果 - 处理中	1	2022-01-07 23:48:32	1	2026-08-14 01:49:42	0
91	2	审批通过	2	bpm_task_status	0	success		流程实例的结果 - 通过	1	2022-01-07 23:48:45	1	2026-08-14 01:49:42	0
92	3	审批不通过	3	bpm_task_status	0	danger		流程实例的结果 - 不通过	1	2022-01-07 23:48:55	1	2026-08-14 01:49:42	0
93	4	已取消	4	bpm_task_status	0	info		流程实例的结果 - 撤销	1	2022-01-07 23:49:06	1	2026-08-14 01:49:42	0
94	10	流程表单	10	bpm_model_form_type	0			流程的表单类型 - 流程表单	103	2022-01-11 23:51:30	103	2026-08-14 01:49:42	0
95	20	业务表单	20	bpm_model_form_type	0			流程的表单类型 - 业务表单	103	2022-01-11 23:51:47	103	2026-08-14 01:49:42	0
96	10	角色	10	bpm_task_candidate_strategy	0	info		任务分配规则的类型 - 角色	103	2022-01-12 23:21:22	1	2026-08-14 01:49:42	0
97	20	部门的成员	20	bpm_task_candidate_strategy	0	primary		任务分配规则的类型 - 部门的成员	103	2022-01-12 23:21:47	1	2026-08-14 01:49:42	0
98	21	部门的负责人	21	bpm_task_candidate_strategy	0	primary		任务分配规则的类型 - 部门的负责人	103	2022-01-12 23:33:36	1	2026-08-14 01:49:42	0
99	30	用户	30	bpm_task_candidate_strategy	0	info		任务分配规则的类型 - 用户	103	2022-01-12 23:34:02	1	2026-08-14 01:49:42	0
100	40	用户组	40	bpm_task_candidate_strategy	0	warning		任务分配规则的类型 - 用户组	103	2022-01-12 23:34:21	1	2026-08-14 01:49:42	0
101	60	流程表达式	60	bpm_task_candidate_strategy	0	danger		任务分配规则的类型 - 流程表达式	103	2022-01-12 23:34:43	1	2026-08-14 01:49:42	0
102	22	岗位	22	bpm_task_candidate_strategy	0	success		任务分配规则的类型 - 岗位	103	2022-01-14 18:41:55	1	2026-08-14 01:49:42	0
103	1	管理后台	1	infra_codegen_scene	0			代码生成的场景枚举 - 管理后台	1	2022-02-02 13:15:06	1	2026-08-14 01:49:42	0
104	2	用户 APP	2	infra_codegen_scene	0			代码生成的场景枚举 - 用户 APP	1	2022-02-02 13:15:19	1	2026-08-14 01:49:42	0
105	1	数据库	1	infra_file_storage	0	default		\N	1	2022-03-15 00:25:28	1	2026-08-14 01:49:42	0
106	10	本地磁盘	10	infra_file_storage	0	default		\N	1	2022-03-15 00:25:41	1	2026-08-14 01:49:42	0
107	11	FTP 服务器	11	infra_file_storage	0	default		\N	1	2022-03-15 00:26:06	1	2026-08-14 01:49:42	0
108	12	SFTP 服务器	12	infra_file_storage	0	default		\N	1	2022-03-15 00:26:22	1	2026-08-14 01:49:42	0
109	20	S3 对象存储	20	infra_file_storage	0	default		\N	1	2022-03-15 00:26:31	1	2026-08-14 01:49:42	0
110	103	短信登录	103	system_login_type	0	default		\N	1	2022-05-09 23:57:58	1	2026-08-14 01:49:42	0
111	1	password	password	system_oauth2_grant_type	0	default		密码模式	1	2022-05-12 00:22:05	1	2026-08-14 01:49:42	0
112	2	authorization_code	authorization_code	system_oauth2_grant_type	0	primary		授权码模式	1	2022-05-12 00:22:59	1	2026-08-14 01:49:42	0
113	3	implicit	implicit	system_oauth2_grant_type	0	success		简化模式	1	2022-05-12 00:23:40	1	2026-08-14 01:49:42	0
114	4	client_credentials	client_credentials	system_oauth2_grant_type	0	default		客户端模式	1	2022-05-12 00:23:51	1	2026-08-14 01:49:42	0
115	5	refresh_token	refresh_token	system_oauth2_grant_type	0	info		刷新模式	1	2022-05-12 00:24:02	1	2026-08-14 01:49:42	0
116	1	销售中	1	product_spu_status	0	success		商品 SPU 状态 - 销售中	1	2022-10-24 21:19:47	1	2026-08-14 01:49:42	0
117	0	仓库中	0	product_spu_status	0	info		商品 SPU 状态 - 仓库中	1	2022-10-24 21:20:54	1	2026-08-14 01:49:42	0
118	0	回收站	-1	product_spu_status	0	default		商品 SPU 状态 - 回收站	1	2022-10-24 21:21:11	1	2026-08-14 01:49:42	0
119	1	满减	1	promotion_discount_type	0	success		优惠类型 - 满减	1	2022-11-01 12:46:41	1	2026-08-14 01:49:42	0
120	2	折扣	2	promotion_discount_type	0	primary		优惠类型 - 折扣	1	2022-11-01 12:46:51	1	2026-08-14 01:49:42	0
121	1	固定日期	1	promotion_coupon_template_validity_type	0	default		优惠劵模板的有限期类型 - 固定日期	1	2022-11-02 00:07:34	1	2026-08-14 01:49:42	0
122	2	领取之后	2	promotion_coupon_template_validity_type	0	default		优惠劵模板的有限期类型 - 领取之后	1	2022-11-02 00:07:54	1	2026-08-14 01:49:42	0
123	1	通用劵	1	promotion_product_scope	0	default		营销的商品范围 - 全部商品参与	1	2022-11-02 00:28:22	1	2026-08-14 01:49:42	0
124	2	商品劵	2	promotion_product_scope	0	default		营销的商品范围 - 指定商品参与	1	2022-11-02 00:28:34	1	2026-08-14 01:49:42	0
125	1	未使用	1	promotion_coupon_status	0	primary		优惠劵的状态 - 已领取	1	2022-11-04 00:15:08	1	2026-08-14 01:49:42	0
126	2	已使用	2	promotion_coupon_status	0	success		优惠劵的状态 - 已使用	1	2022-11-04 00:15:21	1	2026-08-14 01:49:42	0
127	3	已过期	3	promotion_coupon_status	0	info		优惠劵的状态 - 已过期	1	2022-11-04 00:15:43	1	2026-08-14 01:49:42	0
128	1	直接领取	1	promotion_coupon_take_type	0	primary		优惠劵的领取方式 - 直接领取	1	2022-11-04 19:13:00	1	2026-08-14 01:49:42	0
129	2	指定发放	2	promotion_coupon_take_type	0	success		优惠劵的领取方式 - 指定发放	1	2022-11-04 19:13:13	1	2026-08-14 01:49:42	0
130	10	未开始	10	promotion_activity_status	0	primary		促销活动的状态枚举 - 未开始	1	2022-11-04 22:54:49	1	2026-08-14 01:49:42	0
131	20	进行中	20	promotion_activity_status	0	success		促销活动的状态枚举 - 进行中	1	2022-11-04 22:55:06	1	2026-08-14 01:49:42	0
132	30	已结束	30	promotion_activity_status	0	info		促销活动的状态枚举 - 已结束	1	2022-11-04 22:55:41	1	2026-08-14 01:49:42	0
133	40	已关闭	40	promotion_activity_status	0	warning		促销活动的状态枚举 - 已关闭	1	2022-11-04 22:56:10	1	2026-08-14 01:49:42	0
134	10	满 N 元	10	promotion_condition_type	0	primary		营销的条件类型 - 满 N 元	1	2022-11-04 22:59:45	1	2026-08-14 01:49:42	0
135	20	满 N 件	20	promotion_condition_type	0	success		营销的条件类型 - 满 N 件	1	2022-11-04 23:00:02	1	2026-08-14 01:49:42	0
136	10	申请售后	10	trade_after_sale_status	0	primary		交易售后状态 - 申请售后	1	2022-11-19 20:53:33	1	2026-08-14 01:49:42	0
137	20	商品待退货	20	trade_after_sale_status	0	primary		交易售后状态 - 商品待退货	1	2022-11-19 20:54:36	1	2026-08-14 01:49:42	0
138	30	商家待收货	30	trade_after_sale_status	0	primary		交易售后状态 - 商家待收货	1	2022-11-19 20:56:56	1	2026-08-14 01:49:42	0
139	40	等待退款	40	trade_after_sale_status	0	primary		交易售后状态 - 等待退款	1	2022-11-19 20:59:54	1	2026-08-14 01:49:42	0
140	50	退款成功	50	trade_after_sale_status	0	default		交易售后状态 - 退款成功	1	2022-11-19 21:00:33	1	2026-08-14 01:49:42	0
141	61	买家取消	61	trade_after_sale_status	0	info		交易售后状态 - 买家取消	1	2022-11-19 21:01:29	1	2026-08-14 01:49:42	0
142	62	商家拒绝	62	trade_after_sale_status	0	info		交易售后状态 - 商家拒绝	1	2022-11-19 21:02:17	1	2026-08-14 01:49:42	0
143	63	商家拒收货	63	trade_after_sale_status	0	info		交易售后状态 - 商家拒收货	1	2022-11-19 21:02:37	1	2026-08-14 01:49:42	0
144	10	售中退款	10	trade_after_sale_type	0	success		交易售后的类型 - 售中退款	1	2022-11-19 21:05:05	1	2026-08-14 01:49:42	0
145	20	售后退款	20	trade_after_sale_type	0	primary		交易售后的类型 - 售后退款	1	2022-11-19 21:05:32	1	2026-08-14 01:49:42	0
146	10	仅退款	10	trade_after_sale_way	0	primary		交易售后的方式 - 仅退款	1	2022-11-19 21:39:19	1	2026-08-14 01:49:42	0
147	20	退货退款	20	trade_after_sale_way	0	success		交易售后的方式 - 退货退款	1	2022-11-19 21:39:38	1	2026-08-14 01:49:42	0
148	10	微信小程序	10	terminal	0	default		终端 - 微信小程序	1	2022-12-10 10:51:11	1	2026-08-14 01:49:42	0
149	20	H5 网页	20	terminal	0	default		终端 - H5 网页	1	2022-12-10 10:51:30	1	2026-08-14 01:49:42	0
150	11	微信公众号	11	terminal	0	default		终端 - 微信公众号	1	2022-12-10 10:54:16	1	2026-08-14 01:49:42	0
151	31	苹果 App	31	terminal	0	default		终端 - 苹果 App	1	2022-12-10 10:54:42	1	2026-08-14 01:49:42	0
152	32	安卓 App	32	terminal	0	default		终端 - 安卓 App	1	2022-12-10 10:55:02	1	2026-08-14 01:49:42	0
153	0	普通订单	0	trade_order_type	0	default		交易订单的类型 - 普通订单	1	2022-12-10 16:34:14	1	2026-08-14 01:49:42	0
154	1	秒杀订单	1	trade_order_type	0	default		交易订单的类型 - 秒杀订单	1	2022-12-10 16:34:26	1	2026-08-14 01:49:42	0
155	2	砍价订单	2	trade_order_type	0	default		交易订单的类型 - 拼团订单	1	2022-12-10 16:34:36	1	2026-08-14 01:49:42	0
156	3	拼团订单	3	trade_order_type	0	default		交易订单的类型 - 砍价订单	1	2022-12-10 16:34:48	1	2026-08-14 01:49:42	0
157	0	待支付	0	trade_order_status	0	default		交易订单状态 - 待支付	1	2022-12-10 16:49:29	1	2026-08-14 01:49:42	0
158	10	待发货	10	trade_order_status	0	primary		交易订单状态 - 待发货	1	2022-12-10 16:49:53	1	2026-08-14 01:49:42	0
159	20	已发货	20	trade_order_status	0	primary		交易订单状态 - 已发货	1	2022-12-10 16:50:13	1	2026-08-14 01:49:42	0
160	30	已完成	30	trade_order_status	0	success		交易订单状态 - 已完成	1	2022-12-10 16:50:30	1	2026-08-14 01:49:42	0
161	40	已取消	40	trade_order_status	0	danger		交易订单状态 - 已取消	1	2022-12-10 16:50:50	1	2026-08-14 01:49:42	0
162	0	未售后	0	trade_order_item_after_sale_status	0	info		交易订单项的售后状态 - 未售后	1	2022-12-10 20:58:42	1	2026-08-14 01:49:42	0
163	10	售后中	10	trade_order_item_after_sale_status	0	primary		交易订单项的售后状态 - 售后中	1	2022-12-10 20:59:21	1	2026-08-14 01:49:42	0
164	20	已退款	20	trade_order_item_after_sale_status	0	success		交易订单项的售后状态 - 已退款	1	2022-12-10 20:59:46	1	2026-08-14 01:49:42	0
220	2	申请提现	2	brokerage_record_biz_type	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
165	1	完全匹配	1	mp_auto_reply_request_match	0	primary		公众号自动回复的请求关键字匹配模式 - 完全匹配	1	2023-01-16 23:30:39	1	2026-08-14 01:49:42	0
166	2	半匹配	2	mp_auto_reply_request_match	0	success		公众号自动回复的请求关键字匹配模式 - 半匹配	1	2023-01-16 23:30:55	1	2026-08-14 01:49:42	0
167	1	文本	text	mp_message_type	0	default		公众号的消息类型 - 文本	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
168	2	图片	image	mp_message_type	0	default		公众号的消息类型 - 图片	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
169	3	语音	voice	mp_message_type	0	default		公众号的消息类型 - 语音	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
170	4	视频	video	mp_message_type	0	default		公众号的消息类型 - 视频	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
171	5	小视频	shortvideo	mp_message_type	0	default		公众号的消息类型 - 小视频	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
172	6	图文	news	mp_message_type	0	default		公众号的消息类型 - 图文	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
173	7	音乐	music	mp_message_type	0	default		公众号的消息类型 - 音乐	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
174	8	地理位置	location	mp_message_type	0	default		公众号的消息类型 - 地理位置	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
175	9	链接	link	mp_message_type	0	default		公众号的消息类型 - 链接	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
176	10	事件	event	mp_message_type	0	default		公众号的消息类型 - 事件	1	2023-01-17 22:17:32	1	2026-08-14 01:49:42	0
177	0	初始化	0	system_mail_send_status	0	primary		邮件发送状态 - 初始化\\n	1	2023-01-26 09:53:49	1	2026-08-14 01:49:42	0
178	10	发送成功	10	system_mail_send_status	0	success		邮件发送状态 - 发送成功	1	2023-01-26 09:54:28	1	2026-08-14 01:49:42	0
179	20	发送失败	20	system_mail_send_status	0	danger		邮件发送状态 - 发送失败	1	2023-01-26 09:54:50	1	2026-08-14 01:49:42	0
180	30	不发送	30	system_mail_send_status	0	info		邮件发送状态 -  不发送	1	2023-01-26 09:55:06	1	2026-08-14 01:49:42	0
181	1	通知公告	1	system_notify_template_type	0	primary		站内信模版的类型 - 通知公告	1	2023-01-28 10:35:59	1	2026-08-14 01:49:42	0
182	2	系统消息	2	system_notify_template_type	0	success		站内信模版的类型 - 系统消息	1	2023-01-28 10:36:20	1	2026-08-14 01:49:42	0
183	13	支付宝条码支付	alipay_bar	pay_channel_code	0	primary		支付宝条码支付	1	2023-02-18 23:32:24	1	2026-08-14 01:49:42	0
184	10	Vue2 Element UI 标准模版	10	infra_codegen_front_type	0				1	2023-04-13 00:03:55	1	2026-08-14 01:49:42	0
185	20	Vue3 Element Plus 标准模版	20	infra_codegen_front_type	0				1	2023-04-13 00:04:08	1	2026-08-14 01:49:42	0
186	30	Vben2.0 Ant Design Schema 模版	30	infra_codegen_front_type	1				1	2023-04-13 00:04:26	1	2026-08-14 01:49:42	0
187	0	按件	1	trade_delivery_express_charge_mode	0				1	2023-05-21 22:46:40	1	2026-08-14 01:49:42	0
188	1	按重量	2	trade_delivery_express_charge_mode	0				1	2023-05-21 22:46:58	1	2026-08-14 01:49:42	0
189	2	按体积	3	trade_delivery_express_charge_mode	0				1	2023-05-21 22:47:18	1	2026-08-14 01:49:42	0
190	11	订单积分抵扣	11	member_point_biz_type	0				1	2023-06-10 12:15:27	1	2026-08-14 01:49:42	0
191	1	签到	1	member_point_biz_type	0				1	2023-06-10 12:15:48	1	2026-08-14 01:49:42	0
192	20	已退款	20	pay_order_status	0	danger		已退款	1	2023-07-19 18:05:37	1	2026-08-14 01:49:42	0
193	21	请求成功，但是结果失败	21	pay_notify_status	0	warning		请求成功，但是结果失败	1	2023-07-19 18:10:47	1	2026-08-14 01:49:42	0
194	22	请求失败	22	pay_notify_status	0	warning		\N	1	2023-07-19 18:11:05	1	2026-08-14 01:49:42	0
195	4	微信扫码支付	wx_native	pay_channel_code	0	success		微信扫码支付	1	2023-07-19 20:07:47	1	2026-08-14 01:49:42	0
196	5	微信条码支付	wx_bar	pay_channel_code	0	success		微信条码支付\\n	1	2023-07-19 20:08:06	1	2026-08-14 01:49:42	0
197	1	支付单	1	pay_notify_type	0	primary		支付单	1	2023-07-20 12:23:17	1	2026-08-14 01:49:42	0
198	2	退款单	2	pay_notify_type	0	danger		\N	1	2023-07-20 12:23:26	1	2026-08-14 01:49:42	0
199	20	模拟支付	mock	pay_channel_code	0	default		模拟支付	1	2023-07-29 11:10:51	1	2026-08-14 01:49:42	0
200	12	订单积分抵扣（整单取消）	12	member_point_biz_type	0				1	2023-08-20 12:00:03	1	2026-08-14 01:49:42	0
201	0	管理员调整	0	member_experience_biz_type	0			\N		2023-08-22 12:41:01		2026-08-14 01:49:42	0
202	1	邀新奖励	1	member_experience_biz_type	0			\N		2023-08-22 12:41:01		2026-08-14 01:49:42	0
203	11	下单奖励	11	member_experience_biz_type	0	success		\N		2023-08-22 12:41:01	1	2026-08-14 01:49:42	0
204	12	下单奖励（整单取消）	12	member_experience_biz_type	0	warning		\N		2023-08-22 12:41:01	1	2026-08-14 01:49:42	0
205	4	签到奖励	4	member_experience_biz_type	0			\N		2023-08-22 12:41:01		2026-08-14 01:49:42	0
206	5	抽奖奖励	5	member_experience_biz_type	0			\N		2023-08-22 12:41:01		2026-08-14 01:49:42	0
207	1	快递发货	1	trade_delivery_type	0				1	2023-08-23 00:04:55	1	2026-08-14 01:49:42	0
208	2	用户自提	2	trade_delivery_type	0				1	2023-08-23 00:05:05	1	2026-08-14 01:49:42	0
209	3	品类劵	3	promotion_product_scope	0	default			1	2023-09-01 23:43:07	1	2026-08-14 01:49:42	0
210	1	人人分销	1	brokerage_enabled_condition	0			所有用户都可以分销		2023-09-28 02:46:05		2026-08-14 01:49:42	0
211	2	指定分销	2	brokerage_enabled_condition	0			仅可后台手动设置推广员		2023-09-28 02:46:05		2026-08-14 01:49:42	0
212	1	首次绑定	1	brokerage_bind_mode	0			只要用户没有推广人，随时都可以绑定推广关系		2023-09-28 02:46:05		2026-08-14 01:49:42	0
213	2	注册绑定	2	brokerage_bind_mode	0			仅新用户注册时才能绑定推广关系		2023-09-28 02:46:05		2026-08-14 01:49:42	0
214	3	覆盖绑定	3	brokerage_bind_mode	0			如果用户已经有推广人，推广人会被变更		2023-09-28 02:46:05		2026-08-14 01:49:42	0
215	1	钱包	1	brokerage_withdraw_type	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
216	2	银行卡	2	brokerage_withdraw_type	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
217	3	微信收款码	3	brokerage_withdraw_type	0			手动打款		2023-09-28 02:46:05	1	2026-08-14 01:49:42	0
218	4	支付宝收款码	4	brokerage_withdraw_type	0			手动打款		2023-09-28 02:46:05	1	2026-08-14 01:49:42	0
219	1	订单返佣	1	brokerage_record_biz_type	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
221	3	申请提现驳回	3	brokerage_record_biz_type	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
222	0	待结算	0	brokerage_record_status	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
223	1	已结算	1	brokerage_record_status	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
224	2	已取消	2	brokerage_record_status	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
225	0	审核中	0	brokerage_withdraw_status	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
226	10	审核通过	10	brokerage_withdraw_status	0	success		\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
227	11	提现成功	11	brokerage_withdraw_status	0	success		\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
228	20	审核不通过	20	brokerage_withdraw_status	0	danger		\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
229	21	提现失败	21	brokerage_withdraw_status	0	danger		\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
230	0	工商银行	0	brokerage_bank_name	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
231	1	建设银行	1	brokerage_bank_name	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
232	2	农业银行	2	brokerage_bank_name	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
233	3	中国银行	3	brokerage_bank_name	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
234	4	交通银行	4	brokerage_bank_name	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
235	5	招商银行	5	brokerage_bank_name	0			\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0
236	21	钱包	wallet	pay_channel_code	0	primary			1	2023-10-01 21:46:19	1	2026-08-14 01:49:42	0
237	1	砍价中	1	promotion_bargain_record_status	0	default			1	2023-10-05 10:41:26	1	2026-08-14 01:49:42	0
238	2	砍价成功	2	promotion_bargain_record_status	0	success			1	2023-10-05 10:41:39	1	2026-08-14 01:49:42	0
239	3	砍价失败	3	promotion_bargain_record_status	0	warning			1	2023-10-05 10:41:57	1	2026-08-14 01:49:42	0
240	0	拼团中	0	promotion_combination_record_status	0				1	2023-10-08 07:24:44	1	2026-08-14 01:49:42	0
241	1	拼团成功	1	promotion_combination_record_status	0	success			1	2023-10-08 07:24:56	1	2026-08-14 01:49:42	0
242	2	拼团失败	2	promotion_combination_record_status	0	warning			1	2023-10-08 07:25:11	1	2026-08-14 01:49:42	0
243	2	管理员修改	2	member_point_biz_type	0	default			1	2023-10-11 07:41:34	1	2026-08-14 01:49:42	0
244	13	订单积分抵扣（单个退款）	13	member_point_biz_type	0				1	2023-10-11 07:42:29	1	2026-08-14 01:49:42	0
245	21	订单积分奖励	21	member_point_biz_type	0	default			1	2023-10-11 07:42:44	1	2026-08-14 01:49:42	0
246	22	订单积分奖励（整单取消）	22	member_point_biz_type	0	default			1	2023-10-11 07:42:55	1	2026-08-14 01:49:42	0
247	23	订单积分奖励（单个退款）	23	member_point_biz_type	0	default			1	2023-10-11 07:43:16	1	2026-08-14 01:49:42	0
248	13	下单奖励（单个退款）	13	member_experience_biz_type	0	warning			1	2023-10-11 07:45:24	1	2026-08-14 01:49:42	0
249	5	网上转账	5	crm_receivable_return_type	0	default			1	2023-10-18 21:55:24	1	2026-08-14 01:49:42	0
250	6	支付宝	6	crm_receivable_return_type	0	default			1	2023-10-18 21:55:38	1	2026-08-14 01:49:42	0
251	7	微信支付	7	crm_receivable_return_type	0	default			1	2023-10-18 21:55:53	1	2026-08-14 01:49:42	0
252	8	其他	8	crm_receivable_return_type	0	default			1	2023-10-18 21:56:06	1	2026-08-14 01:49:42	0
253	1	IT	1	crm_customer_industry	0	default			1	2023-10-28 23:02:15	1	2026-08-14 01:49:42	0
254	2	金融业	2	crm_customer_industry	0	default			1	2023-10-28 23:02:29	1	2026-08-14 01:49:42	0
255	3	房地产	3	crm_customer_industry	0	default			1	2023-10-28 23:02:41	1	2026-08-14 01:49:42	0
256	4	商业服务	4	crm_customer_industry	0	default			1	2023-10-28 23:02:54	1	2026-08-14 01:49:42	0
257	5	运输/物流	5	crm_customer_industry	0	default			1	2023-10-28 23:03:03	1	2026-08-14 01:49:42	0
258	6	生产	6	crm_customer_industry	0	default			1	2023-10-28 23:03:13	1	2026-08-14 01:49:42	0
259	7	政府	7	crm_customer_industry	0	default			1	2023-10-28 23:03:27	1	2026-08-14 01:49:42	0
260	8	文化传媒	8	crm_customer_industry	0	default			1	2023-10-28 23:03:37	1	2026-08-14 01:49:42	0
261	1	A （重点客户）	1	crm_customer_level	0	primary			1	2023-10-28 23:07:13	1	2026-08-14 01:49:42	0
262	2	B （普通客户）	2	crm_customer_level	0	info			1	2023-10-28 23:07:35	1	2026-08-14 01:49:42	0
263	3	C （非优先客户）	3	crm_customer_level	0	default			1	2023-10-28 23:07:53	1	2026-08-14 01:49:42	0
264	1	促销	1	crm_customer_source	0	default			1	2023-10-28 23:08:29	1	2026-08-14 01:49:42	0
265	2	搜索引擎	2	crm_customer_source	0	default			1	2023-10-28 23:08:39	1	2026-08-14 01:49:42	0
266	3	广告	3	crm_customer_source	0	default			1	2023-10-28 23:08:47	1	2026-08-14 01:49:42	0
267	4	转介绍	4	crm_customer_source	0	default			1	2023-10-28 23:08:58	1	2026-08-14 01:49:42	0
268	5	线上注册	5	crm_customer_source	0	default			1	2023-10-28 23:09:12	1	2026-08-14 01:49:42	0
269	6	线上咨询	6	crm_customer_source	0	default			1	2023-10-28 23:09:22	1	2026-08-14 01:49:42	0
270	7	预约上门	7	crm_customer_source	0	default			1	2023-10-28 23:09:39	1	2026-08-14 01:49:42	0
271	8	陌拜	8	crm_customer_source	0	default			1	2023-10-28 23:10:04	1	2026-08-14 01:49:42	0
272	9	电话咨询	9	crm_customer_source	0	default			1	2023-10-28 23:10:18	1	2026-08-14 01:49:42	0
273	10	邮件咨询	10	crm_customer_source	0	default			1	2023-10-28 23:10:33	1	2026-08-14 01:49:42	0
274	10	Gitee	10	system_social_type	0				1	2023-11-04 13:04:42	1	2026-08-14 01:49:42	0
275	20	钉钉	20	system_social_type	0				1	2023-11-04 13:04:54	1	2026-08-14 01:49:42	0
276	30	企业微信	30	system_social_type	0				1	2023-11-04 13:05:09	1	2026-08-14 01:49:42	0
277	31	微信公众平台	31	system_social_type	0				1	2023-11-04 13:05:18	1	2026-08-14 01:49:42	0
278	32	微信开放平台	32	system_social_type	0				1	2023-11-04 13:05:30	1	2026-08-14 01:49:42	0
279	34	微信小程序	34	system_social_type	0				1	2023-11-04 13:05:38	1	2026-08-14 01:49:42	0
280	1	上架	1	crm_product_status	0	success			1	2023-10-30 21:49:34	1	2026-08-14 01:49:42	0
281	0	下架	0	crm_product_status	0	success			1	2023-10-30 21:49:13	1	2026-08-14 01:49:42	0
282	15	子表	15	infra_codegen_template_type	0	default			1	2023-11-13 23:06:16	1	2026-08-14 01:49:42	0
283	10	主表（标准模式）	10	infra_codegen_template_type	0	default			1	2023-11-14 12:32:49	1	2026-08-14 01:49:42	0
284	11	主表（ERP 模式）	11	infra_codegen_template_type	0	default			1	2023-11-14 12:33:05	1	2026-08-14 01:49:42	0
285	12	主表（内嵌模式）	12	infra_codegen_template_type	0				1	2023-11-14 12:33:31	1	2026-08-14 01:49:42	0
286	1	负责人	1	crm_permission_level	0	default			1	2023-11-30 09:53:12	1	2026-08-14 01:49:42	0
287	2	只读	2	crm_permission_level	0				1	2023-11-30 09:53:29	1	2026-08-14 01:49:42	0
288	3	读写	3	crm_permission_level	0				1	2023-11-30 09:53:36	1	2026-08-14 01:49:42	0
289	0	未提交	0	crm_audit_status	0				1	2023-11-30 18:56:59	1	2026-08-14 01:49:42	0
290	10	审批中	10	crm_audit_status	0				1	2023-11-30 18:57:10	1	2026-08-14 01:49:42	0
291	20	审核通过	20	crm_audit_status	0				1	2023-11-30 18:57:24	1	2026-08-14 01:49:42	0
292	30	审核不通过	30	crm_audit_status	0				1	2023-11-30 18:57:32	1	2026-08-14 01:49:42	0
293	40	已取消	40	crm_audit_status	0				1	2023-11-30 18:57:42	1	2026-08-14 01:49:42	0
294	1	支票	1	crm_receivable_return_type	0	default			1	2023-10-18 21:54:29	1	2026-08-14 01:49:42	0
295	2	现金	2	crm_receivable_return_type	0	default			1	2023-10-18 21:54:41	1	2026-08-14 01:49:42	0
296	3	邮政汇款	3	crm_receivable_return_type	0	default			1	2023-10-18 21:54:53	1	2026-08-14 01:49:42	0
297	4	电汇	4	crm_receivable_return_type	0	default			1	2023-10-18 21:55:07	1	2026-08-14 01:49:42	0
298	1	个	1	crm_product_unit	0				1	2023-12-05 23:02:26	1	2026-08-14 01:49:42	0
299	2	块	2	crm_product_unit	0				1	2023-12-05 23:02:34	1	2026-08-14 01:49:42	0
300	3	只	3	crm_product_unit	0				1	2023-12-05 23:02:57	1	2026-08-14 01:49:42	0
301	4	把	4	crm_product_unit	0				1	2023-12-05 23:03:05	1	2026-08-14 01:49:42	0
302	5	枚	5	crm_product_unit	0				1	2023-12-05 23:03:14	1	2026-08-14 01:49:42	0
303	6	瓶	6	crm_product_unit	0				1	2023-12-05 23:03:20	1	2026-08-14 01:49:42	0
304	7	盒	7	crm_product_unit	0				1	2023-12-05 23:03:30	1	2026-08-14 01:49:42	0
305	8	台	8	crm_product_unit	0				1	2023-12-05 23:03:41	1	2026-08-14 01:49:42	0
306	9	吨	9	crm_product_unit	0				1	2023-12-05 23:03:48	1	2026-08-14 01:49:42	0
307	10	千克	10	crm_product_unit	0				1	2023-12-05 23:04:03	1	2026-08-14 01:49:42	0
308	11	米	11	crm_product_unit	0				1	2023-12-05 23:04:12	1	2026-08-14 01:49:42	0
309	12	箱	12	crm_product_unit	0				1	2023-12-05 23:04:25	1	2026-08-14 01:49:42	0
310	13	套	13	crm_product_unit	0				1	2023-12-05 23:04:34	1	2026-08-14 01:49:42	0
311	1	打电话	1	crm_follow_up_type	0				1	2024-01-15 20:48:20	1	2026-08-14 01:49:42	0
312	2	发短信	2	crm_follow_up_type	0				1	2024-01-15 20:48:31	1	2026-08-14 01:49:42	0
313	3	上门拜访	3	crm_follow_up_type	0				1	2024-01-15 20:49:07	1	2026-08-14 01:49:42	0
314	4	微信沟通	4	crm_follow_up_type	0				1	2024-01-15 20:49:15	1	2026-08-14 01:49:42	0
315	4	转账失败	20	pay_transfer_status	0	warning			1	2023-10-28 16:24:16	1	2026-08-14 01:49:42	0
316	3	转账成功	10	pay_transfer_status	0	success			1	2023-10-28 16:23:50	1	2026-08-14 01:49:42	0
317	2	转账进行中	5	pay_transfer_status	0	info			1	2023-10-28 16:23:12	1	2026-08-14 01:49:42	0
318	1	等待转账	0	pay_transfer_status	0	default			1	2023-10-28 16:21:43	1	2026-08-14 01:49:42	0
319	10	其它入库	10	erp_stock_record_biz_type	0				1	2024-02-05 18:07:25	1	2026-08-14 01:49:42	0
320	11	其它入库（作废）	11	erp_stock_record_biz_type	0	danger			1	2024-02-05 18:08:07	1	2026-08-14 01:49:42	0
321	20	其它出库	20	erp_stock_record_biz_type	0				1	2024-02-05 18:08:51	1	2026-08-14 01:49:42	0
322	21	其它出库（作废）	21	erp_stock_record_biz_type	0	danger			1	2024-02-05 18:09:00	1	2026-08-14 01:49:42	0
323	10	未审核	10	erp_audit_status	0	default			1	2024-02-06 00:00:21	1	2026-08-14 01:49:42	0
324	20	已审核	20	erp_audit_status	0	success			1	2024-02-06 00:00:35	1	2026-08-14 01:49:42	0
325	30	调拨入库	30	erp_stock_record_biz_type	0				1	2024-02-07 20:34:19	1	2026-08-14 01:49:42	0
326	31	调拨入库（作废）	31	erp_stock_record_biz_type	0	danger			1	2024-02-07 20:34:29	1	2026-08-14 01:49:42	0
327	32	调拨出库	32	erp_stock_record_biz_type	0				1	2024-02-07 20:34:38	1	2026-08-14 01:49:42	0
328	33	调拨出库（作废）	33	erp_stock_record_biz_type	0	danger			1	2024-02-07 20:34:49	1	2026-08-14 01:49:42	0
329	40	盘盈入库	40	erp_stock_record_biz_type	0				1	2024-02-08 08:53:00	1	2026-08-14 01:49:42	0
330	41	盘盈入库（作废）	41	erp_stock_record_biz_type	0	danger			1	2024-02-08 08:53:39	1	2026-08-14 01:49:42	0
331	42	盘亏出库	42	erp_stock_record_biz_type	0				1	2024-02-08 08:54:16	1	2026-08-14 01:49:42	0
332	43	盘亏出库（作废）	43	erp_stock_record_biz_type	0	danger			1	2024-02-08 08:54:31	1	2026-08-14 01:49:42	0
333	50	销售出库	50	erp_stock_record_biz_type	0				1	2024-02-11 21:47:25	1	2026-08-14 01:49:42	0
334	51	销售出库（作废）	51	erp_stock_record_biz_type	0	danger			1	2024-02-11 21:47:37	1	2026-08-14 01:49:42	0
335	60	销售退货入库	60	erp_stock_record_biz_type	0				1	2024-02-12 06:51:05	1	2026-08-14 01:49:42	0
336	61	销售退货入库（作废）	61	erp_stock_record_biz_type	0	danger			1	2024-02-12 06:51:18	1	2026-08-14 01:49:42	0
337	70	采购入库	70	erp_stock_record_biz_type	0				1	2024-02-16 13:10:02	1	2026-08-14 01:49:42	0
338	71	采购入库（作废）	71	erp_stock_record_biz_type	0	danger			1	2024-02-16 13:10:10	1	2026-08-14 01:49:42	0
339	80	采购退货出库	80	erp_stock_record_biz_type	0				1	2024-02-16 13:10:17	1	2026-08-14 01:49:42	0
340	81	采购退货出库（作废）	81	erp_stock_record_biz_type	0	danger			1	2024-02-16 13:10:26	1	2026-08-14 01:49:42	0
341	3	审批不通过	3	bpm_process_instance_status	0	danger			1	2024-03-16 16:12:06	1	2026-08-14 01:49:42	0
342	4	已取消	4	bpm_process_instance_status	0	warning			1	2024-03-16 16:12:22	1	2026-08-14 01:49:42	0
343	5	已退回	5	bpm_task_status	0	warning			1	2024-03-16 19:10:46	1	2026-08-14 01:49:42	0
344	6	委派中	6	bpm_task_status	0	primary			1	2024-03-17 10:06:22	1	2026-08-14 01:49:42	0
345	7	审批通过中	7	bpm_task_status	0	success			1	2024-03-17 10:06:47	1	2026-08-14 01:49:42	0
346	0	待审批	0	bpm_task_status	0	info			1	2024-03-17 10:07:11	1	2026-08-14 01:49:42	0
347	35	发起人自选	35	bpm_task_candidate_strategy	0				1	2024-03-22 19:45:16	1	2026-08-14 01:49:42	0
348	1	执行监听器	execution	bpm_process_listener_type	0	primary			1	2024-03-23 12:54:03	1	2026-08-14 01:49:42	0
349	1	任务监听器	task	bpm_process_listener_type	0	success			1	2024-03-23 12:54:13	1	2026-08-14 01:49:42	0
350	1	Java 类	class	bpm_process_listener_value_type	0	primary			1	2024-03-23 15:08:45	1	2026-08-14 01:49:42	0
351	2	表达式	expression	bpm_process_listener_value_type	0	success			1	2024-03-23 15:09:06	1	2026-08-14 01:49:42	0
352	3	代理表达式	delegateExpression	bpm_process_listener_value_type	0	info			1	2024-03-23 15:11:23	1	2026-08-14 01:49:42	0
353	1	天	1	date_interval	0				1	2024-03-29 22:50:26	1	2026-08-14 01:49:42	0
354	2	周	2	date_interval	0				1	2024-03-29 22:50:36	1	2026-08-14 01:49:42	0
355	3	月	3	date_interval	0				1	2024-03-29 22:50:46	1	2026-08-14 01:49:42	0
356	4	季度	4	date_interval	0				1	2024-03-29 22:51:01	1	2026-08-14 01:49:42	0
357	5	年	5	date_interval	0				1	2024-03-29 22:51:07	1	2026-08-14 01:49:42	0
358	1	赢单	1	crm_business_end_status_type	0	success			1	2024-04-13 23:26:57	1	2026-08-14 01:49:42	0
359	2	输单	2	crm_business_end_status_type	0	primary			1	2024-04-13 23:27:31	1	2026-08-14 01:49:42	0
360	3	无效	3	crm_business_end_status_type	0	info			1	2024-04-13 23:27:59	1	2026-08-14 01:49:42	0
361	1	OpenAI	OpenAI	ai_platform	0				1	2024-05-09 22:33:47	1	2026-08-14 01:49:42	0
362	2	Ollama	Ollama	ai_platform	0				1	2024-05-17 23:02:55	1	2026-08-14 01:49:42	0
363	3	文心一言	YiYan	ai_platform	0				1	2024-05-18 09:24:20	1	2026-08-14 01:49:42	0
364	4	讯飞星火	XingHuo	ai_platform	0				1	2024-05-18 10:08:56	1	2026-08-14 01:49:42	0
365	5	通义千问	TongYi	ai_platform	0				1	2024-05-18 10:32:29	1	2026-08-14 01:49:42	0
366	6	StableDiffusion	StableDiffusion	ai_platform	0				1	2024-06-01 15:09:31	1	2026-08-14 01:49:42	0
367	10	进行中	10	ai_image_status	0	primary			1	2024-06-26 20:51:41	1	2026-08-14 01:49:42	0
368	20	已完成	20	ai_image_status	0	success			1	2024-06-26 20:52:07	1	2026-08-14 01:49:42	0
369	30	已失败	30	ai_image_status	0	warning			1	2024-06-26 20:52:25	1	2026-08-14 01:49:42	0
370	7	Midjourney	Midjourney	ai_platform	0				1	2024-06-26 22:14:46	1	2026-08-14 01:49:42	0
371	10	进行中	10	ai_music_status	0	primary			1	2024-06-27 22:45:22	1	2026-08-14 01:49:42	0
372	20	已完成	20	ai_music_status	0	success			1	2024-06-27 22:45:33	1	2026-08-14 01:49:42	0
373	30	已失败	30	ai_music_status	0	danger			1	2024-06-27 22:45:44	1	2026-08-14 01:49:42	0
374	1	歌词模式	1	ai_generate_mode	0				1	2024-06-27 22:46:31	1	2026-08-14 01:49:42	0
375	2	描述模式	2	ai_generate_mode	0				1	2024-06-27 22:46:37	1	2026-08-14 01:49:42	0
376	8	Suno	Suno	ai_platform	0				1	2024-06-29 09:13:36	1	2026-08-14 01:49:42	0
377	9	DeepSeek	DeepSeek	ai_platform	0				1	2024-07-06 12:04:30	1	2026-08-14 01:49:42	0
378	13	智谱	ZhiPu	ai_platform	0				1	2024-07-06 18:00:35	1	2026-08-14 01:49:42	0
379	4	长	4	ai_write_length	0				1	2024-07-07 15:49:03	1	2026-08-14 01:49:42	0
380	5	段落	5	ai_write_format	0				1	2024-07-07 15:49:54	1	2026-08-14 01:49:42	0
381	6	文章	6	ai_write_format	0				1	2024-07-07 15:50:05	1	2026-08-14 01:49:42	0
382	7	博客文章	7	ai_write_format	0				1	2024-07-07 15:50:23	1	2026-08-14 01:49:42	0
383	8	想法	8	ai_write_format	0				1	2024-07-07 15:50:31	1	2026-08-14 01:49:42	0
384	9	大纲	9	ai_write_format	0				1	2024-07-07 15:50:37	1	2026-08-14 01:49:42	0
385	1	自动	1	ai_write_tone	0				1	2024-07-07 15:51:06	1	2026-08-14 01:49:42	0
386	2	友善	2	ai_write_tone	0				1	2024-07-07 15:51:19	1	2026-08-14 01:49:42	0
387	3	随意	3	ai_write_tone	0				1	2024-07-07 15:51:27	1	2026-08-14 01:49:42	0
388	4	友好	4	ai_write_tone	0				1	2024-07-07 15:51:37	1	2026-08-14 01:49:42	0
389	5	专业	5	ai_write_tone	0				1	2024-07-07 15:51:49	1	2026-08-14 01:49:42	0
390	6	诙谐	6	ai_write_tone	0				1	2024-07-07 15:52:15	1	2026-08-14 01:49:42	0
391	7	有趣	7	ai_write_tone	0				1	2024-07-07 15:52:24	1	2026-08-14 01:49:42	0
392	8	正式	8	ai_write_tone	0				1	2024-07-07 15:54:33	1	2026-08-14 01:49:42	0
393	1	自动	1	ai_write_format	0				1	2024-07-07 15:19:34	1	2026-08-14 01:49:42	0
394	2	电子邮件	2	ai_write_format	0				1	2024-07-07 15:19:50	1	2026-08-14 01:49:42	0
395	3	消息	3	ai_write_format	0				1	2024-07-07 15:20:01	1	2026-08-14 01:49:42	0
396	4	评论	4	ai_write_format	0				1	2024-07-07 15:20:13	1	2026-08-14 01:49:42	0
397	1	自动	1	ai_write_language	0				1	2024-07-07 15:44:18	1	2026-08-14 01:49:42	0
398	2	中文	2	ai_write_language	0				1	2024-07-07 15:44:28	1	2026-08-14 01:49:42	0
399	3	英文	3	ai_write_language	0				1	2024-07-07 15:44:37	1	2026-08-14 01:49:42	0
400	4	韩语	4	ai_write_language	0				1	2024-07-07 15:46:28	1	2026-08-14 01:49:42	0
401	5	日语	5	ai_write_language	0				1	2024-07-07 15:46:44	1	2026-08-14 01:49:42	0
402	1	自动	1	ai_write_length	0				1	2024-07-07 15:48:34	1	2026-08-14 01:49:42	0
403	2	短	2	ai_write_length	0				1	2024-07-07 15:48:44	1	2026-08-14 01:49:42	0
404	3	中等	3	ai_write_length	0				1	2024-07-07 15:48:52	1	2026-08-14 01:49:42	0
405	1	撰写	1	ai_write_type	0				1	2024-07-10 21:26:00	1	2026-08-14 01:49:42	0
406	2	回复	2	ai_write_type	0				1	2024-07-10 21:26:06	1	2026-08-14 01:49:42	0
407	2	腾讯云	TENCENT	system_sms_channel_code	0				1	2024-07-22 22:23:16	1	2026-08-14 01:49:42	0
408	3	华为云	HUAWEI	system_sms_channel_code	0				1	2024-07-22 22:23:46	1	2026-08-14 01:49:42	0
409	1	OpenAI 微软	AzureOpenAI	ai_platform	0				1	2024-08-10 14:07:41	1	2026-08-14 01:49:42	0
410	10	BPMN 设计器	10	bpm_model_type	0	primary			1	2024-08-26 15:22:17	1	2026-08-14 01:49:42	0
411	20	SIMPLE 设计器	20	bpm_model_type	0	success			1	2024-08-26 15:22:27	1	2026-08-14 01:49:42	0
412	4	七牛云	QINIU	system_sms_channel_code	0				1	2024-08-31 08:45:03	1	2026-08-14 01:49:42	0
413	3	新人券	3	promotion_coupon_take_type	0	info		新人注册后，自动发放	1	2024-09-03 11:57:16	1	2026-08-14 01:49:42	0
414	5	微信零钱	5	brokerage_withdraw_type	0			API 打款	1	2024-10-13 11:06:48	1	2026-08-14 01:49:42	0
415	10	字节豆包	DouBao	ai_platform	0				1	2025-02-23 19:51:40	1	2026-08-14 01:49:42	0
416	11	腾讯混元	HunYuan	ai_platform	0				1	2025-02-23 20:58:04	1	2026-08-14 01:49:42	0
417	12	硅基流动	SiliconFlow	ai_platform	0				1	2025-02-24 20:19:09	1	2026-08-14 01:49:42	0
418	1	聊天	1	ai_model_type	0				1	2025-03-03 12:26:34	1	2026-08-14 01:49:42	0
419	2	图像	2	ai_model_type	0				1	2025-03-03 12:27:23	1	2026-08-14 01:49:42	0
420	3	音频	3	ai_model_type	0				1	2025-03-03 12:27:51	1	2026-08-14 01:49:42	0
421	4	视频	4	ai_model_type	0				1	2025-03-03 12:28:03	1	2026-08-14 01:49:42	0
422	5	向量	5	ai_model_type	0				1	2025-03-03 12:28:15	1	2026-08-14 01:49:42	0
423	6	重排	6	ai_model_type	0				1	2025-03-03 12:28:26	1	2026-08-14 01:49:42	0
424	14	MiniMax	MiniMax	ai_platform	0				1	2025-03-11 20:04:51	1	2026-08-14 01:49:42	0
425	15	月之暗面	Moonshot	ai_platform	0				1	2025-03-11 20:05:08	1	2026-08-14 01:49:42	0
426	0	直连设备	0	iot_product_device_type	0	default			1	2024-08-10 11:54:58	1	2026-08-14 01:49:42	0
427	2	网关设备	2	iot_product_device_type	0	default			1	2024-08-10 11:55:08	1	2026-08-14 01:49:42	0
428	1	网关子设备	1	iot_product_device_type	0	default			1	2024-08-10 11:55:20	1	2026-08-14 01:49:42	0
429	1	已发布	1	iot_product_status	0	success			1	2024-08-10 12:10:33	1	2026-08-14 01:49:42	0
430	0	开发中	0	iot_product_status	0	default			1	2024-08-10 14:19:18	1	2026-08-14 01:49:42	0
431	0	Wi-Fi	0	iot_net_type	0				1	2024-09-06 22:04:47	1	2026-08-14 01:49:42	0
432	1	移动网络	1	iot_net_type	0				1	2024-09-06 22:05:14	1	2026-08-14 01:49:42	0
433	2	以太网	2	iot_net_type	0				1	2024-09-06 22:05:35	1	2026-08-14 01:49:42	0
434	3	其他	3	iot_net_type	0				1	2024-09-06 22:05:52	1	2026-08-14 01:49:42	0
435	0	未激活	0	iot_device_state	0				1	2024-09-21 08:13:34	1	2026-08-14 01:49:42	0
436	1	在线	1	iot_device_state	0				1	2024-09-21 08:13:48	1	2026-08-14 01:49:42	0
437	2	离线	2	iot_device_state	0				1	2024-09-21 08:13:59	1	2026-08-14 01:49:42	0
438	1	属性	1	iot_thing_model_type	0				1	2024-09-29 20:03:01	1	2026-08-14 01:49:42	0
439	2	服务	2	iot_thing_model_type	0				1	2024-09-29 20:03:11	1	2026-08-14 01:49:42	0
440	3	事件	3	iot_thing_model_type	0				1	2024-09-29 20:03:20	1	2026-08-14 01:49:42	0
441	1	升每分钟	L/min	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
442	2	毫克每千克	mg/kg	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
443	3	浊度	NTU	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
444	4	PH值	pH	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
445	5	土壤EC值	dS/m	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
446	6	太阳总辐射	W/㎡	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
447	7	降雨量	mm/hour	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
448	8	乏	var	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
449	9	厘泊	cP	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
450	10	饱和度	aw	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
451	11	个	pcs	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
452	12	厘斯	cst	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
453	13	巴	bar	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
454	14	纳克每升	ppt	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
455	15	十亿分之一	ppb	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
456	16	微西每厘米	uS/cm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
457	17	牛顿每库仑	N/C	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
458	18	伏特每米	V/m	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
459	19	滴速	ml/min	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
460	20	毫米汞柱	mmHg	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
461	21	血糖	mmol/L	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
462	22	毫米每秒	mm/s	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
463	23	转每米	turn/m	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
464	24	次	count	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
465	25	档	gear	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
466	26	步	stepCount	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
467	27	标准立方米每小时	Nm3/h	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
468	28	千伏	kV	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
469	29	千伏安	kVA	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
470	30	千乏	kVar	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
471	31	微瓦每平方厘米	uw/cm2	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
472	32	只	只	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
473	33	相对湿度	%RH	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
474	34	立方米每秒	m³/s	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
475	35	公斤每秒	kg/s	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
476	36	转每分钟	r/min	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
477	37	吨每小时	t/h	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
478	38	千卡每小时	KCL/h	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
479	39	升每秒	L/s	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
480	40	兆帕	MPa	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
481	41	立方米每小时	m³/h	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
482	42	千乏时	kvarh	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
483	43	微克每升	μg/L	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
484	44	千卡路里	kcal	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
485	45	吉字节	GB	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
486	46	兆字节	MB	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
487	47	千字节	KB	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
488	48	字节	B	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
489	49	微克每平方分米每天	μg/(d㎡·d)	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
490	50	无		iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
491	51	百万分率	ppm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
492	52	像素	pixel	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
493	53	照度	Lux	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
494	54	重力加速度	grav	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
495	55	分贝	dB	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
496	56	百分比	%	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
497	57	流明	lm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
498	58	比特	bit	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
499	59	克每毫升	g/mL	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
500	60	克每升	g/L	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
501	61	毫克每升	mg/L	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
502	62	微克每立方米	μg/m³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
503	63	毫克每立方米	mg/m³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
504	64	克每立方米	g/m³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
505	65	千克每立方米	kg/m³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
506	66	纳法	nF	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
507	67	皮法	pF	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
508	68	微法	μF	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
509	69	法拉	F	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
510	70	欧姆	Ω	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
511	71	微安	μA	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
512	72	毫安	mA	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
513	73	千安	kA	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
514	74	安培	A	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
515	75	毫伏	mV	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
516	76	伏特	V	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
517	77	毫秒	ms	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
518	78	秒	s	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
519	79	分钟	min	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
520	80	小时	h	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
521	81	日	day	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
522	82	周	week	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
523	83	月	month	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
524	84	年	year	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
525	85	节	kn	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
526	86	千米每小时	km/h	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
527	87	米每秒	m/s	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
528	88	角秒	″	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
529	89	分	′	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
530	90	度	°	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
531	91	弧度	rad	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
532	92	赫兹	Hz	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
533	93	微瓦	μW	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
534	94	毫瓦	mW	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
535	95	千瓦特	kW	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
536	96	瓦特	W	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
537	97	卡路里	cal	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
538	98	千瓦时	kW·h	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
539	99	瓦时	Wh	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
540	100	电子伏	eV	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
541	101	千焦	kJ	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
542	102	焦耳	J	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
543	103	华氏度	℉	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
544	104	开尔文	K	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
545	105	吨	t	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
546	106	摄氏度	°C	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
547	107	毫帕	1e-3Pa	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
548	108	百帕	hPa	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
549	109	千帕	kPa	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
550	110	帕斯卡	Pa	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
551	111	毫克	mg	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
552	112	克	g	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
553	113	千克	kg	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
554	114	牛	N	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
555	115	毫升	mL	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
556	116	升	L	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
557	117	立方毫米	mm³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
558	118	立方厘米	cm³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
559	119	立方千米	km³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
560	120	立方米	m³	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
561	121	公顷	h㎡	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
562	122	平方厘米	c㎡	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
563	123	平方毫米	m㎡	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
564	124	平方千米	k㎡	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
565	125	平方米	㎡	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
566	126	纳米	nm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
567	127	微米	μm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
568	128	毫米	mm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
569	129	厘米	cm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
570	130	分米	dm	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
571	131	千米	km	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
572	132	米	m	iot_thing_model_unit	0				1	2024-12-13 11:08:41	1	2026-08-14 01:49:42	0
573	1	HTTP	1	iot_data_sink_type_enum	0	default			1	2025-03-09 12:39:54	1	2026-08-14 01:49:42	0
574	2	TCP	2	iot_data_sink_type_enum	0	default			1	2025-03-09 12:40:06	1	2026-08-14 01:49:42	0
575	3	WebSocket	3	iot_data_sink_type_enum	0	default			1	2025-03-09 12:40:24	1	2026-08-14 01:49:42	0
576	10	MQTT	10	iot_data_sink_type_enum	0	default			1	2025-03-09 12:40:37	1	2026-08-14 01:49:42	0
577	20	Database	20	iot_data_sink_type_enum	0	default			1	2025-03-09 12:41:05	1	2026-08-14 01:49:42	0
578	21	Redis Stream	21	iot_data_sink_type_enum	0	default			1	2025-03-09 12:41:18	1	2026-08-14 01:49:42	0
579	30	RocketMQ	30	iot_data_sink_type_enum	0	default			1	2025-03-09 12:41:30	1	2026-08-14 01:49:42	0
580	31	RabbitMQ	31	iot_data_sink_type_enum	0	default			1	2025-03-09 12:41:47	1	2026-08-14 01:49:42	0
581	32	Kafka	32	iot_data_sink_type_enum	0	default			1	2025-03-09 12:41:59	1	2026-08-14 01:49:42	0
582	1	设备上下线变更	1	iot_rule_scene_trigger_type_enum	0	primary			1	2025-03-20 15:00:01	"1"	2026-08-14 01:49:42	0
583	2	物模型属性上报	2	iot_rule_scene_trigger_type_enum	0	primary			1	2025-03-20 15:00:09	"1"	2026-08-14 01:49:42	0
584	1	设备状态	state	iot_device_message_type_enum	0	primary			1	2025-03-20 15:24:58	1	2026-08-14 01:49:42	0
585	2	设备属性	property	iot_device_message_type_enum	0	primary			1	2025-03-20 15:25:09	1	2026-08-14 01:49:42	0
586	3	设备事件	event	iot_device_message_type_enum	0	primary			1	2025-03-20 15:25:23	1	2026-08-14 01:49:42	0
587	4	设备服务	service	iot_device_message_type_enum	0	primary			1	2025-03-20 15:25:39	1	2026-08-14 01:49:42	0
588	5	设备配置	config	iot_device_message_type_enum	0	primary			1	2025-03-20 15:25:51	1	2026-08-14 01:49:42	0
589	6	设备 OTA	ota	iot_device_message_type_enum	0	primary			1	2025-03-20 15:26:17	1	2026-08-14 01:49:42	0
590	7	设备注册	register	iot_device_message_type_enum	0	primary			1	2025-03-20 15:26:35	1	2026-08-14 01:49:42	0
591	8	设备拓扑	topology	iot_device_message_type_enum	0	primary			1	2025-03-20 15:26:46	1	2026-08-14 01:49:42	0
592	1	设备属性设置	1	iot_rule_scene_action_type_enum	0	primary			1	2025-03-28 15:27:12	"1"	2026-08-14 01:49:42	0
593	2	设备服务调用	2	iot_rule_scene_action_type_enum	0	primary			1	2025-03-28 15:27:25	"1"	2026-08-14 01:49:42	0
594	100	告警触发	100	iot_rule_scene_action_type_enum	0	primary			1	2025-03-28 15:27:35	"1"	2026-08-14 01:49:42	0
595	16	百川智能	BaiChuan	ai_platform	0				1	2025-03-23 12:15:46	1	2026-08-14 01:49:42	0
596	40	Vben5.0 Ant Design Schema 模版	40	infra_codegen_front_type	0			\N	1	2025-04-23 21:47:47	1	2026-08-14 01:49:42	0
597	6	支付宝余额	6	brokerage_withdraw_type	0			API 打款	1	2025-05-10 08:24:49	1	2026-08-14 01:49:42	0
598	3	WARN	3	iot_alert_level	0	warning			1	2025-06-27 20:32:22	1	2026-08-14 01:49:42	0
599	1	INFO	1	iot_alert_level	0	primary			1	2025-06-27 20:33:28	1	2026-08-14 01:49:42	0
600	5	ERROR	5	iot_alert_level	0	danger			1	2025-06-27 20:33:50	1	2026-08-14 01:49:42	0
601	1	短信	1	iot_alert_receive_type	0				1	2025-06-27 22:49:30	1	2026-08-14 01:49:42	0
602	2	邮箱	2	iot_alert_receive_type	0				1	2025-06-27 22:49:39	1	2026-08-14 01:49:42	0
603	3	站内信	3	iot_alert_receive_type	0				1	2025-06-27 22:50:20	1	2026-08-14 01:49:42	0
604	1	全部设备	1	iot_ota_task_device_scope	0				1	2025-07-02 09:43:09	1	2026-08-14 01:49:42	0
605	2	指定设备	2	iot_ota_task_device_scope	0				1	2025-07-02 09:43:15	1	2026-08-14 01:49:42	0
606	10	进行中	10	iot_ota_task_status	0	primary			1	2025-07-02 09:44:01	"1"	2026-08-14 01:49:42	0
607	20	已结束	20	iot_ota_task_status	0	success			1	2025-07-02 09:44:14	"1"	2026-08-14 01:49:42	0
608	30	已取消	30	iot_ota_task_status	0	danger			1	2025-07-02 09:44:36	1	2026-08-14 01:49:42	0
609	0	待推送	0	iot_ota_task_record_status	0				1	2025-07-02 09:45:16	1	2026-08-14 01:49:42	0
610	10	已推送	10	iot_ota_task_record_status	0				1	2025-07-02 09:45:25	1	2026-08-14 01:49:42	0
611	20	升级中	20	iot_ota_task_record_status	0	primary			1	2025-07-02 09:45:37	1	2026-08-14 01:49:42	0
612	30	升级成功	30	iot_ota_task_record_status	0	success			1	2025-07-02 09:45:47	1	2026-08-14 01:49:42	0
613	40	升级失败	40	iot_ota_task_record_status	0	danger			1	2025-07-02 09:46:02	1	2026-08-14 01:49:42	0
614	50	升级取消	50	iot_ota_task_record_status	0	warning			1	2025-07-02 09:46:09	"1"	2026-08-14 01:49:42	0
615	3	设备事件上报	3	iot_rule_scene_trigger_type_enum	0				1	2025-07-06 10:28:29	1	2026-08-14 01:49:42	0
616	4	设备服务调用	4	iot_rule_scene_trigger_type_enum	0				1	2025-07-06 10:28:35	1	2026-08-14 01:49:42	0
617	100	定时触发	100	iot_rule_scene_trigger_type_enum	0				1	2025-07-06 10:28:48	1	2026-08-14 01:49:42	0
618	101	告警恢复	101	iot_rule_scene_action_type_enum	0				1	2025-07-06 10:37:57	1	2026-08-14 01:49:42	0
619	2	Anthropic	Anthropic	ai_platform	0				1	2025-08-21 22:54:24	1	2026-08-14 01:49:42	0
620	2	谷歌 Gemini	Gemini	ai_platform	0				1	2025-08-22 22:39:35	1	2026-08-14 01:49:42	0
621	1	文件系统	filesystem	ai_mcp_client_name	0				1	2025-08-28 13:58:43	1	2026-08-14 01:49:42	0
622	41	Vben5.0 Ant Design 标准模版	41	infra_codegen_front_type	0				1	2025-09-04 23:26:07	1	2026-08-14 01:49:42	0
623	50	Vben5.0 Element Plus Schema 模版	50	infra_codegen_front_type	0				1	2025-09-04 23:26:38	1	2026-08-14 01:49:42	0
624	51	Vben5.0 Element Plus 标准模版	51	infra_codegen_front_type	0				1	2025-09-04 23:26:49	1	2026-08-14 01:49:42	0
625	1	ttt	tt	iot_ota_task_record_status	0	success		\N	1	2025-09-06 00:02:21	1	2026-08-14 01:49:42	0
626	40	支付宝小程序	40	system_social_type	0				1	2023-11-04 13:05:38	1	2026-08-14 01:49:42	0
627	60	Admin Uniapp 移动端	60	infra_codegen_front_type	0			\N	1	2025-12-16 19:25:51	1	2026-08-14 01:49:42	0
628	42	Vben5.0 Antdv Next Schema 模版	42	infra_codegen_front_type	0				1	2026-05-23 13:52:25	1	2026-08-14 01:49:42	0
629	43	Vben5.0 Antdv Next 标准模版	43	infra_codegen_front_type	0				1	2026-05-23 13:52:25	1	2026-08-14 01:49:42	0
630	1	UDP	udp	iot_protocol_type	0			UDP 协议	1	2026-02-04 00:32:47	1	2026-08-14 01:49:42	0
631	2	WebSocket	websocket	iot_protocol_type	0			WebSocket 协议	1	2026-02-04 00:32:55	1	2026-08-14 01:49:42	0
632	3	HTTP	http	iot_protocol_type	0			HTTP 协议	1	2026-02-04 00:32:55	1	2026-08-14 01:49:42	0
633	4	MQTT	mqtt	iot_protocol_type	0	success		MQTT 协议	1	2026-02-04 00:32:55	1	2026-08-14 01:49:42	0
634	5	EMQX	emqx	iot_protocol_type	0	success		EMQX 协议	1	2026-02-04 00:32:55	1	2026-08-14 01:49:42	0
635	6	CoAP	coap	iot_protocol_type	0			CoAP 协议	1	2026-02-04 00:32:55	1	2026-08-14 01:49:42	0
636	8	Modbus TCP Server	modbus_tcp_server	iot_protocol_type	0			Modbus TCP Server 协议	1	2026-02-04 00:32:55	1	2026-08-30 16:07:20	0
637	0	JSON	json	iot_serialize_type	0	success		JSON 格式	1	2026-02-04 00:33:19	1	2026-08-14 01:49:42	0
638	1	二进制	binary	iot_serialize_type	0	warning		二进制格式	1	2026-02-04 00:33:19	1	2026-08-14 01:49:42	0
639	9	Modbus TCP Client	modbus_tcp_client	iot_protocol_type	0			Modbus TCP Client 协议	1	2026-02-08 18:29:46	1	2026-08-30 16:07:20	0
640	2	边缘采集	2	iot_modbus_mode	0	success		设备主动上报数据，无需轮询	1	2025-06-12 22:56:06	1	2026-08-14 01:49:42	0
641	1	Modbus TCP	1	iot_modbus_frame_format	0	default		MBAP 头部格式	1	2025-06-12 22:56:06	1	2026-08-14 01:49:42	0
642	2	Modbus RTU	2	iot_modbus_frame_format	0	warning		CRC16 校验格式	1	2025-06-12 22:56:06	1	2026-08-14 01:49:42	0
643	1	云端轮询	1	iot_modbus_mode	0	primary		网关主动轮询读取设备寄存器	1	2025-06-12 22:56:06	1	2026-08-14 01:49:42	0
644	1	企业客户	1	mes_client_type	0	primary			1	2026-02-15 14:38:25	1	2026-08-14 01:49:42	0
645	2	个人	2	mes_client_type	0	success			1	2026-02-15 14:38:25	1	2026-08-14 01:49:42	0
646	1	优质供应商	A	mes_vendor_level	0	success			1	2026-02-15 15:59:15	1	2026-08-14 01:49:42	0
647	2	正常	B	mes_vendor_level	0	primary			1	2026-02-15 15:59:15	1	2026-08-14 01:49:42	0
648	3	重点关注	C	mes_vendor_level	0	warning			1	2026-02-15 15:59:15	1	2026-08-14 01:49:42	0
649	4	劣质供应商	D	mes_vendor_level	0	danger			1	2026-02-15 15:59:15	1	2026-08-14 01:49:42	0
650	5	黑名单	E	mes_vendor_level	0	info			1	2026-02-15 15:59:15	1	2026-08-14 01:49:42	0
651	1	假期	2	mes_cal_holiday_type	0	success			1	2026-02-16 07:35:58	1	2026-08-14 01:49:42	0
652	2	工作日	1	mes_cal_holiday_type	0	primary			1	2026-02-16 07:35:58	1	2026-08-14 01:49:42	0
653	1	在库	1	mes_tm_tool_status	0	success			1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
654	2	领用中	2	mes_tm_tool_status	0	primary			1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
655	3	维修中	3	mes_tm_tool_status	0	warning			1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
656	4	报废	4	mes_tm_tool_status	0	danger			1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
657	1	定期维护	1	mes_tm_mainten_type	0	primary			1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
658	2	按使用次数维护	2	mes_tm_mainten_type	0	success			1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
659	1	停机	1	mes_dv_machinery_status	0	success			1	2026-02-17 01:00:06	1	2026-08-14 01:49:42	0
660	2	生产中	2	mes_dv_machinery_status	0	info			1	2026-02-17 01:00:06	1	2026-08-14 01:49:42	0
661	3	维护中	3	mes_dv_machinery_status	0	danger			1	2026-02-17 01:00:06	1	2026-08-14 01:49:42	0
662	1	尺寸	1	mes_indicator_type	0				1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
663	2	外观	2	mes_indicator_type	0				1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
664	3	重量	3	mes_indicator_type	0				1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
665	4	性能	4	mes_indicator_type	0				1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
666	5	成分	5	mes_indicator_type	0				1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
667	1	致命缺陷	1	mes_defect_level	0	danger			1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
668	2	严重缺陷	2	mes_defect_level	0	warning			1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
669	3	轻微缺陷	3	mes_defect_level	0	info			1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
670	1	单白班	1	mes_cal_shift_type	0	primary			1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
671	2	两班倒	2	mes_cal_shift_type	0	success			1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
672	3	三班倒	3	mes_cal_shift_type	0	warning			1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
673	1	按季度	1	mes_cal_shift_method	0				1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
674	2	按月	2	mes_cal_shift_method	0				1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
675	3	按周	3	mes_cal_shift_method	0				1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
676	4	按天	4	mes_cal_shift_method	0				1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
677	0	草稿	0	mes_cal_plan_status	0	info			1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
678	1	已确认	1	mes_cal_plan_status	0	success			1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
679	0	草稿	0	mes_pro_work_order_status	0	info			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
680	1	已确认	1	mes_pro_work_order_status	0	primary			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
681	2	已完成	2	mes_pro_work_order_status	0	success			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
682	3	已取消	3	mes_pro_work_order_status	0	warning			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
683	1	客户订单	1	mes_pro_work_order_source_type	0	primary			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
684	2	库存备货	2	mes_pro_work_order_source_type	0	success			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
685	1	自行生产	1	mes_pro_work_order_type	0	primary			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
686	2	代工	2	mes_pro_work_order_type	0	warning			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
687	3	采购	3	mes_pro_work_order_type	0	info			1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0
688	1	IQC（来料检验）	1	mes_qc_type	0	primary		来料质量检验	1	2026-02-18 14:12:05	1	2026-08-14 01:49:42	0
689	2	IPQC（过程检验）	2	mes_qc_type	0	warning		生产制程质量检验	1	2026-02-18 14:12:05	1	2026-08-14 01:49:42	0
690	3	OQC（出货检验）	3	mes_qc_type	0	success		出货质量检验	1	2026-02-18 14:12:05	1	2026-08-14 01:49:42	0
691	4	RQC（退料检验）	4	mes_qc_type	0	danger		退货质量检验	1	2026-02-18 14:12:05	1	2026-08-14 01:49:42	0
692	0	开始-开始(SS)	0	mes_pro_link_type	0	default		前序开始后，后序可以开始	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
693	1	结束-结束(FF)	1	mes_pro_link_type	0	default		前序结束后，后序才能结束	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
694	2	开始-结束(SF)	2	mes_pro_link_type	0	default		前序开始后，后序才能结束	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
695	3	结束-开始(FS)	3	mes_pro_link_type	0	default		前序结束后，后序才能开始	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
696	1	分钟	MINUTE	mes_time_unit_type	0	default			1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
697	2	小时	HOUR	mes_time_unit_type	0	default			1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
698	3	天	DAY	mes_time_unit_type	0	default			1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
699	1	设备点检	1	mes_dv_subject_type	0	info			1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0
700	2	设备保养	2	mes_dv_subject_type	0	success			1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0
701	1	待保养	0	mes_mainten_record_status	0	info		\N	admin	2026-02-20 02:59:55	1	2026-08-14 01:49:42	0
702	2	已完成	4	mes_mainten_record_status	0	success		\N	admin	2026-02-20 02:59:55	1	2026-08-14 01:49:42	0
703	1	正常	1	mes_mainten_status	0	success		\N	admin	2026-02-20 02:59:55	admin	2026-08-14 01:49:42	0
704	2	异常	0	mes_mainten_status	0	danger		\N	admin	2026-02-20 02:59:55	admin	2026-08-14 01:49:42	0
705	1	天	1	mes_dv_cycle_type	0	default			1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0
706	2	周	2	mes_dv_cycle_type	0	default			1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0
707	3	月	3	mes_dv_cycle_type	0	default			1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0
708	4	年	4	mes_dv_cycle_type	0	default			1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0
709	0	草稿	0	mes_dv_check_plan_status	0	info			1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0
710	1	已启用	1	mes_dv_check_plan_status	0	success			1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0
711	1	待点检	10	mes_dv_check_record_status	0	info		\N	admin	2026-02-20 09:46:19	admin	2026-08-14 01:49:42	0
712	2	已完成	20	mes_dv_check_record_status	0	success		\N	admin	2026-02-20 09:46:19	admin	2026-08-14 01:49:42	0
713	1	正常	1	mes_dv_check_result	0	success		\N	admin	2026-02-20 09:46:19	admin	2026-08-14 01:49:42	0
714	2	异常	2	mes_dv_check_result	0	danger		\N	admin	2026-02-20 09:46:19	admin	2026-08-14 01:49:42	0
715	1	修复成功	1	mes_dv_repair_result	0	success			1	2026-02-20 10:56:24	1	2026-08-14 01:49:42	0
716	2	报废	2	mes_dv_repair_result	0	danger			1	2026-02-20 10:56:24	1	2026-08-14 01:49:42	0
717	1	校验通过	1	mes_qc_check_result	0	success			1	2026-02-20 11:23:35	1	2026-08-14 01:49:42	0
718	2	校验不通过	2	mes_qc_check_result	0	danger			1	2026-02-20 11:23:35	1	2026-08-14 01:49:42	0
719	0	未处置	0	mes_pro_andon_status	0	danger			1	2026-02-21 00:08:38	1	2026-08-14 01:49:42	0
720	1	已处置	1	mes_pro_andon_status	0	success			1	2026-02-21 00:08:38	1	2026-08-14 01:49:42	0
721	1	一级	1	mes_pro_andon_level	0	danger			1	2026-02-21 00:08:38	1	2026-08-14 01:49:42	0
722	2	二级	2	mes_pro_andon_level	0	warning			1	2026-02-21 00:08:38	1	2026-08-14 01:49:42	0
723	3	三级	3	mes_pro_andon_level	0	info			1	2026-02-21 00:08:38	1	2026-08-14 01:49:42	0
724	0	草稿	0	mes_pro_feedback_status	0	info			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
725	2	审批中	2	mes_pro_feedback_status	0	primary			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
726	3	待检验	3	mes_pro_feedback_status	0	warning			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
727	4	已完成	4	mes_pro_feedback_status	0	success			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
728	1	自行报工	1	mes_pro_feedback_type	0	primary			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
729	2	统一报工	2	mes_pro_feedback_type	0	success			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
730	1	PC	PC	mes_pro_feedback_channel	0	primary			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
731	2	APP	APP	mes_pro_feedback_channel	0	success			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
732	3	PDA	PDA	mes_pro_feedback_channel	0	info			1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0
733	1	浮点	1	mes_qc_result_type	0	primary			1	2026-02-21 13:37:17	1	2026-08-14 01:49:42	0
734	2	整数	2	mes_qc_result_type	0	success			1	2026-02-21 13:37:17	1	2026-08-14 01:49:42	0
735	3	文本	3	mes_qc_result_type	0	info			1	2026-02-21 13:37:17	1	2026-08-14 01:49:42	0
736	4	字典	4	mes_qc_result_type	0	warning			1	2026-02-21 13:37:17	1	2026-08-14 01:49:42	0
737	5	文件	5	mes_qc_result_type	0	danger			1	2026-02-21 13:37:17	1	2026-08-14 01:49:42	0
738	1	生产退料	1	mes_rqc_type	0	default		生产退料检验	1	2026-02-22 06:44:09	1	2026-08-14 01:49:42	0
739	2	销售退货	2	mes_rqc_type	0	default		销售退货检验	1	2026-02-22 06:44:09	1	2026-08-14 01:49:42	0
740	1	自制工序检验	1	mes_ipqc_type	0	primary			1	2026-02-22 07:01:04	1	2026-08-14 01:49:42	0
741	2	首检	2	mes_ipqc_type	0	success			1	2026-02-22 07:01:04	1	2026-08-14 01:49:42	0
742	3	巡检	3	mes_ipqc_type	0	warning			1	2026-02-22 07:01:04	1	2026-08-14 01:49:42	0
743	4	自检	4	mes_ipqc_type	0	info			1	2026-02-22 07:01:04	1	2026-08-14 01:49:42	0
744	5	成品检验	5	mes_ipqc_type	0	danger			1	2026-02-22 07:01:04	1	2026-08-14 01:49:42	0
745	0	草稿	0	mes_wm_arrival_notice_status	0	info			1	2026-02-22 14:53:18	1	2026-08-14 01:49:42	0
746	2	待质检	2	mes_wm_arrival_notice_status	0	warning			1	2026-02-22 14:53:18	1	2026-08-14 01:49:42	0
747	3	待入库	3	mes_wm_arrival_notice_status	0	success			1	2026-02-22 14:53:18	1	2026-08-14 01:49:42	0
748	4	已完成	4	mes_wm_arrival_notice_status	0	primary			1	2026-02-22 14:53:18	1	2026-08-14 01:49:42	0
749	0	草稿	0	mes_wm_item_receipt_status	0	info			1	2026-02-22 14:54:05	1	2026-08-14 01:49:42	0
750	1	待上架	2	mes_wm_item_receipt_status	0	warning			1	2026-02-22 14:54:05	1	2026-08-14 01:49:42	0
751	2	待执行入库	3	mes_wm_item_receipt_status	0	success			1	2026-02-22 14:54:05	1	2026-08-14 01:49:42	0
752	3	已完成	4	mes_wm_item_receipt_status	0	primary			1	2026-02-22 14:54:05	1	2026-08-14 01:49:42	0
753	4	已取消	5	mes_wm_item_receipt_status	0	danger			1	2026-02-22 14:54:05	1	2026-08-14 01:49:42	0
754	1	草稿	0	mes_order_status	0	info			1	2026-02-23 21:16:03	1	2026-08-14 01:49:42	0
755	2	已确认	1	mes_order_status	0	primary			1	2026-02-23 21:16:03	1	2026-08-14 01:49:42	0
756	3	审批中	2	mes_order_status	0	warning			1	2026-02-23 21:16:03	1	2026-08-14 01:49:42	0
757	4	已审批	3	mes_order_status	0	success			1	2026-02-23 21:16:03	1	2026-08-14 01:49:42	0
758	5	已完成	4	mes_order_status	0	success			1	2026-02-23 21:16:03	1	2026-08-14 01:49:42	0
759	6	已取消	5	mes_order_status	0	danger			1	2026-02-23 21:16:03	1	2026-08-14 01:49:42	0
760	1	草稿	0	mes_wm_issue_status	0	info		草稿状态，未完成	1	2026-02-26 15:54:25	1	2026-08-14 01:49:42	0
761	2	已完成	4	mes_wm_issue_status	0	success		已完成出库	1	2026-02-26 15:54:25	1	2026-08-14 01:49:42	0
762	1	草稿	0	mes_wm_product_issue_status	0	info		草稿状态，可编辑	1	2026-02-26 16:39:12	1	2026-08-14 01:49:42	0
763	2	待拣货	2	mes_wm_product_issue_status	0	warning		审批中，可执行拣货	1	2026-02-26 16:39:12	1	2026-08-14 01:49:42	0
764	3	待执行领出	3	mes_wm_product_issue_status	0	primary		已审批，拣货完成	1	2026-02-26 16:39:12	1	2026-08-14 01:49:42	0
765	4	已完成	4	mes_wm_product_issue_status	0	success		已完成出库	1	2026-02-26 16:39:12	1	2026-08-14 01:49:42	0
766	5	已取消	5	mes_wm_product_issue_status	0	success		已完成出库	1	2026-02-26 16:39:12	1	2026-08-14 01:49:42	0
767	1	草稿	0	mes_wm_return_issue_status	0	info		草稿状态，可编辑	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
768	2	待检验	1	mes_wm_return_issue_status	0	default		已确认，等待质检	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
769	3	待上架	2	mes_wm_return_issue_status	0	warning		检验完成，等待仓库上架	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
770	4	待执行退料	3	mes_wm_return_issue_status	0	primary		上架完成，等待执行退料操作	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
771	5	已完成	4	mes_wm_return_issue_status	0	success		退料执行完成，库存已更新	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
772	6	已取消	5	mes_wm_return_issue_status	0	danger		已取消	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
773	1	余料退料	1	mes_wm_return_issue_type	0	success		余料退回，直接合格	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
774	2	不良退料	2	mes_wm_return_issue_type	0	danger		不良品退回	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
775	3	其他退料	3	mes_wm_return_issue_type	0	info		其他原因退料	1	2026-02-28 14:11:12	1	2026-08-14 01:49:42	0
776	1	待检	0	mes_wm_quality_status	0	warning		待检状态	1	2026-02-28 15:00:53	1	2026-08-14 01:49:42	0
777	2	合格	1	mes_wm_quality_status	0	success		合格状态	1	2026-02-28 15:00:53	1	2026-08-14 01:49:42	0
778	3	不合格	2	mes_wm_quality_status	0	danger		不合格状态	1	2026-02-28 15:00:53	1	2026-08-14 01:49:42	0
779	1	草稿	0	mes_wm_product_receipt_status	0	info		草稿状态	1	2026-03-01 06:03:07	1	2026-08-14 01:49:42	0
780	2	待上架	2	mes_wm_product_receipt_status	0	primary		待上架	1	2026-03-01 06:03:07	1	2026-08-14 01:49:42	0
781	3	待执行入库	3	mes_wm_product_receipt_status	0	warning		待执行入库	1	2026-03-01 06:03:07	1	2026-08-14 01:49:42	0
782	4	已完成	4	mes_wm_product_receipt_status	0	success		已完成	1	2026-03-01 06:03:07	1	2026-08-14 01:49:42	0
783	5	已取消	5	mes_wm_product_receipt_status	0	danger		已取消	1	2026-03-01 06:03:07	1	2026-08-14 01:49:42	0
784	1	草稿	0	mes_wm_product_sales_status	0	info		草稿状态	1	2026-03-02 08:55:11	1	2026-08-14 01:49:42	0
785	3	待拣货	2	mes_wm_product_sales_status	0	warning		待拣货状态	1	2026-03-02 08:55:11	1	2026-08-14 01:49:42	0
786	4	待出库	3	mes_wm_product_sales_status	0	primary		待出库状态	1	2026-03-02 08:55:11	1	2026-08-14 01:49:42	0
787	5	已完成	4	mes_wm_product_sales_status	0	success		已完成状态	1	2026-03-02 08:55:11	1	2026-08-14 01:49:42	0
788	6	已取消	5	mes_wm_product_sales_status	0	danger		已取消状态	1	2026-03-02 08:55:11	1	2026-08-14 01:49:42	0
795	1	草稿	0	mes_wm_misc_receipt_status	0	info		草稿状态	1	2026-03-03 07:33:41	1	2026-08-14 01:49:42	0
796	2	待执行入库	3	mes_wm_misc_receipt_status	0	primary		待执行入库状态	1	2026-03-03 07:33:41	1	2026-08-14 01:49:42	0
797	3	已完成	4	mes_wm_misc_receipt_status	0	success		已完成状态	1	2026-03-03 07:33:41	1	2026-08-14 01:49:42	0
798	4	已取消	5	mes_wm_misc_receipt_status	0	danger		已取消状态	1	2026-03-03 07:33:41	1	2026-08-14 01:49:42	0
799	1	库存调整	1	mes_wm_misc_receipt_type	0	primary		库存调整入库	1	2026-03-03 07:34:33	1	2026-08-14 01:49:42	0
800	1	库存调整	1	mes_wm_misc_issue_type	0	primary		库存调整出库	1	2026-03-03 07:34:33	1	2026-08-14 01:49:42	0
801	2	报废出库	2	mes_wm_misc_issue_type	0	danger		报废出库	1	2026-03-03 07:36:13	1	2026-08-14 01:49:42	0
802	1	草稿	0	mes_wm_outsource_receipt_status	0	info		草稿状态	1	2026-03-03 14:03:57	1	2026-08-14 01:49:42	0
803	2	待检验	1	mes_wm_outsource_receipt_status	0	warning		已确认，等待质检	1	2026-03-03 14:03:57	1	2026-08-14 01:49:42	0
804	3	待上架	2	mes_wm_outsource_receipt_status	0	primary		检验完成，等待仓库上架	1	2026-03-03 14:03:57	1	2026-08-14 01:49:42	0
805	4	待执行入库	3	mes_wm_outsource_receipt_status	0	warning		上架完成，等待执行入库操作	1	2026-03-03 14:03:57	1	2026-08-14 01:49:42	0
806	5	已完成	4	mes_wm_outsource_receipt_status	0	success		入库执行完成，库存已更新	1	2026-03-03 14:03:57	1	2026-08-14 01:49:42	0
807	6	已取消	5	mes_wm_outsource_receipt_status	0	danger		已取消	1	2026-03-03 14:03:57	1	2026-08-14 01:49:42	0
808	1	草稿	0	mes_wm_outsource_issue_status	0	info		草稿状态，可编辑、删除、执行出库	1	2026-03-03 16:31:00	1	2026-08-14 01:49:42	0
809	2	待拣货	2	mes_wm_outsource_issue_status	0	warning		待拣货状态	1	2026-03-03 16:31:00	1	2026-08-14 01:49:42	0
810	3	待执行出库	3	mes_wm_outsource_issue_status	0	primary		待执行出库状态	1	2026-03-03 16:31:00	1	2026-08-14 01:49:42	0
811	4	已完成	4	mes_wm_outsource_issue_status	0	success		已完成，库存已扣减	1	2026-03-03 16:31:00	1	2026-08-14 01:49:42	0
812	5	已取消	5	mes_wm_outsource_issue_status	0	danger		已取消状态	1	2026-03-03 16:31:00	1	2026-08-14 01:49:42	0
813	1	输入字符	1	mes_md_auto_code_part_type	0	default		输入字符	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
814	2	当前日期	2	mes_md_auto_code_part_type	0	primary		当前日期时间	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
815	3	固定字符	3	mes_md_auto_code_part_type	0	success		固定字符	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
816	4	流水号	4	mes_md_auto_code_part_type	0	warning		流水号	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
817	1	左补齐	1	mes_md_auto_code_padded_method	0	primary		左补齐	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
818	2	右补齐	2	mes_md_auto_code_padded_method	0	success		右补齐	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
819	1	按年	1	mes_md_auto_code_cycle_method	0	default		按年循环	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
820	2	按月	2	mes_md_auto_code_cycle_method	0	primary		按月循环	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
821	3	按天	3	mes_md_auto_code_cycle_method	0	success		按天循环	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
822	4	按小时	4	mes_md_auto_code_cycle_method	0	warning		按小时循环	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
823	5	按分钟	5	mes_md_auto_code_cycle_method	0	danger		按分钟循环	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
824	10	按传入字符	10	mes_md_auto_code_cycle_method	0	info		按传入字符循环	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0
825	1	二维码	1	mes_wm_barcode_format	0	primary		QR_CODE	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
826	2	EAN13 商品条码	2	mes_wm_barcode_format	0	success		EAN13	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
827	3	CODE39 工业条码	3	mes_wm_barcode_format	0	info		CODE39	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
828	4	UPC-A 美国商品码	4	mes_wm_barcode_format	0	warning		UPC_A	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
829	3	库位	104	mes_wm_barcode_biz_type	0	default		AREA	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
830	4	装箱单	105	mes_wm_barcode_biz_type	0	default		PACKAGE	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
831	5	库存	106	mes_wm_barcode_biz_type	0	default		STOCK	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
832	6	批次	107	mes_wm_barcode_biz_type	0	default		BATCH	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
833	7	流转卡	300	mes_wm_barcode_biz_type	0	primary		PROCARD	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
834	8	工单	301	mes_wm_barcode_biz_type	0	primary		WORKORDER	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
835	9	流转单	302	mes_wm_barcode_biz_type	0	primary		TRANSORDER	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
836	10	设备	400	mes_wm_barcode_biz_type	0	success		MACHINERY	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
837	12	产品物料	600	mes_wm_barcode_biz_type	0	info		ITEM	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
838	13	供应商	601	mes_wm_barcode_biz_type	0	info		VENDOR	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
839	14	工作站	602	mes_wm_barcode_biz_type	0	info		WORKSTATION	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
840	15	车间	603	mes_wm_barcode_biz_type	0	info		WORKSHOP	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
841	16	人员	604	mes_wm_barcode_biz_type	0	info		USER	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
842	1	仓库	102	mes_wm_barcode_biz_type	0			\N		2026-03-07 06:22:27		2026-08-14 01:49:42	0
843	2	库区	103	mes_wm_barcode_biz_type	0			\N		2026-03-07 06:22:27		2026-08-14 01:49:42	0
844	11	工具	500	mes_wm_barcode_biz_type	0			\N		2026-03-07 06:22:27		2026-08-14 01:49:42	0
845	17	客户	605	mes_wm_barcode_biz_type	0			\N		2026-03-07 06:22:27		2026-08-14 01:49:42	0
846	1	草稿	0	mes_wm_package_status	0	info		草稿状态，可编辑	1	2026-03-08 02:05:46	1	2026-08-14 01:49:42	0
847	2	已完成	4	mes_wm_package_status	0	success		装箱已完成	1	2026-03-08 02:05:46	1	2026-08-14 01:49:42	0
848	1	草稿	0	mes_wm_transfer_status	0	info		草稿状态，可编辑	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
849	2	待确认	1	mes_wm_transfer_status	0	warning		外部调拨待确认到货	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
850	3	待上架	2	mes_wm_transfer_status	0	primary		待维护目标库位明细	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
851	4	待执行	3	mes_wm_transfer_status	0	success		目标库位已分配，待执行调拨	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
852	5	已完成	4	mes_wm_transfer_status	0	success		调拨已完成	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
853	6	已取消	5	mes_wm_transfer_status	0	danger		调拨已取消	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
854	1	内部调拨	1	mes_wm_transfer_type	0	success		内部仓储调拨	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
855	2	外部调拨	2	mes_wm_transfer_type	0	warning		外部配送/外部收货调拨	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
856	1	静态盘点	1	mes_wm_stock_taking_type	0	primary		静态盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
857	2	动态盘点	2	mes_wm_stock_taking_type	0	success		动态盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
858	1	仓库	102	mes_wm_stock_taking_plan_param_type	0	primary		按仓库盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
859	2	库区	103	mes_wm_stock_taking_plan_param_type	0	success		按库区盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
860	3	库位	104	mes_wm_stock_taking_plan_param_type	0	info		按库位盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
861	4	物料	600	mes_wm_stock_taking_plan_param_type	0	warning		按物料盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
862	5	批次	107	mes_wm_stock_taking_plan_param_type	0	danger		按批次盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
863	1	草稿	0	mes_wm_stock_taking_task_status	0	info		草稿	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
864	2	审批中	2	mes_wm_stock_taking_task_status	0	primary		盘点任务审批中	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
865	3	已完成	4	mes_wm_stock_taking_task_status	0	success		已完成	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
866	4	已取消	5	mes_wm_stock_taking_task_status	0	danger		已取消	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
867	1	正常	1	mes_wm_stock_taking_task_line_status	0	success		正常	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
868	2	盘盈	2	mes_wm_stock_taking_task_line_status	0	primary		盘盈	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
869	3	盘亏	3	mes_wm_stock_taking_task_line_status	0	danger		盘亏	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
870	6	质量状态	900	mes_wm_stock_taking_plan_param_type	0	default		按质量状态盘点	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
871	1	物料	ITEM	mes_md_item_or_product	0	info			1	2026-03-15 01:55:06	1	2026-08-14 01:49:42	0
872	2	产品	PRODUCT	mes_md_item_or_product	0	success			1	2026-03-15 01:55:06	1	2026-08-14 01:49:42	0
873	1	草稿	0	mes_wm_item_consume_status	0	info		草稿状态	1	2026-03-19 15:06:23	1	2026-08-14 01:49:42	0
874	2	已完成	4	mes_wm_item_consume_status	0	success		已完成	1	2026-03-19 15:06:23	1	2026-08-14 01:49:42	0
875	1	到货通知单	100	mes_qc_source_doc_type	0	primary		IQC	1	2026-03-26 13:01:09	1	2026-08-14 01:49:42	0
876	2	外协入库单	121	mes_qc_source_doc_type	0	warning		IQC	1	2026-03-26 13:01:09	1	2026-08-14 01:49:42	0
877	3	生产报工	304	mes_qc_source_doc_type	0	success		IPQC	1	2026-03-26 13:01:09	1	2026-08-14 01:49:42	0
878	4	销售出库单	118	mes_qc_source_doc_type	0	info		OQC	1	2026-03-26 13:01:09	1	2026-08-14 01:49:42	0
879	5	生产退料单	116	mes_qc_source_doc_type	0	danger		RQC	1	2026-03-26 13:01:09	1	2026-08-14 01:49:42	0
880	6	销售退货单	119	mes_qc_source_doc_type	0	default		RQC	1	2026-03-26 13:01:09	1	2026-08-14 01:49:42	0
881	2	待检测	1	mes_wm_product_sales_status	0	warning		OQC 检验中	1	2026-03-27 11:44:48	1	2026-08-14 01:49:42	0
882	0	草稿	0	mes_wm_return_vendor_status	0	info		\N		2026-03-29 13:49:57		2026-08-14 01:49:42	0
883	1	待拣货	2	mes_wm_return_vendor_status	0	primary		\N		2026-03-29 13:49:57		2026-08-14 01:49:42	0
884	2	待执行退货	3	mes_wm_return_vendor_status	0	warning		\N		2026-03-29 13:49:57		2026-08-14 01:49:42	0
885	3	已完成	4	mes_wm_return_vendor_status	0	success		\N		2026-03-29 13:49:57		2026-08-14 01:49:42	0
886	4	已取消	5	mes_wm_return_vendor_status	0	danger		\N		2026-03-29 13:49:57		2026-08-14 01:49:42	0
887	1	草稿	0	mes_wm_sales_notice_status	0	info		草稿状态，可以修改和删除	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0
888	2	待出库	3	mes_wm_sales_notice_status	0	success		已提交状态，不可修改和删除	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0
889	3	已完成	4	mes_wm_sales_notice_status	0			\N	1	2026-03-30 10:02:10	1	2026-08-14 01:49:42	0
890	1	草稿	0	mes_wm_misc_issue_status	0	info		草稿状态	1	2026-03-30 15:00:18	1	2026-08-14 01:49:42	0
891	2	待出库	3	mes_wm_misc_issue_status	0	warning		待出库状态	1	2026-03-30 15:00:18	1	2026-08-14 01:49:42	0
892	3	已完成	4	mes_wm_misc_issue_status	0	success		执行出库后的状态	1	2026-03-30 15:00:18	1	2026-08-14 01:49:42	0
893	4	已取消	5	mes_wm_misc_issue_status	0	danger		已取消状态	1	2026-03-30 15:00:18	1	2026-08-14 01:49:42	0
899	1	注塑	1	mes_cal_calendar_type	0	primary			1	2026-04-01 15:23:14	1	2026-08-14 01:49:42	0
900	2	机加工	2	mes_cal_calendar_type	0	success			1	2026-04-01 15:23:14	1	2026-08-14 01:49:42	0
901	3	组装	3	mes_cal_calendar_type	0	warning			1	2026-04-01 15:23:14	1	2026-08-14 01:49:42	0
902	4	仓库	4	mes_cal_calendar_type	0	danger			1	2026-04-01 15:23:14	1	2026-08-14 01:49:42	0
903	0	草稿	0	mes_dv_repair_status	0	info			1	2026-04-03 17:20:23	1	2026-08-14 01:49:42	0
904	1	维修中	1	mes_dv_repair_status	0	primary			1	2026-04-03 17:20:23	1	2026-08-14 01:49:42	0
905	2	待验收	2	mes_dv_repair_status	0	warning			1	2026-04-03 17:20:23	1	2026-08-14 01:49:42	0
906	3	已确认	4	mes_dv_repair_status	0	success			1	2026-04-03 17:20:23	1	2026-08-14 01:49:42	0
907	0	草稿	0	mes_wm_return_sales_status	0	info			1	2026-04-03 17:20:25	1	2026-08-14 01:49:42	0
908	1	待检验	1	mes_wm_return_sales_status	0	warning			1	2026-04-03 17:20:25	1	2026-08-14 01:49:42	0
909	2	待执行	2	mes_wm_return_sales_status	0	warning			1	2026-04-03 17:20:25	1	2026-08-14 01:49:42	0
910	3	待上架	3	mes_wm_return_sales_status	0	primary			1	2026-04-03 17:20:25	1	2026-08-14 01:49:42	0
911	4	已完成	4	mes_wm_return_sales_status	0	success			1	2026-04-03 17:20:25	1	2026-08-14 01:49:42	0
912	5	已取消	5	mes_wm_return_sales_status	0	danger			1	2026-04-03 17:20:25	1	2026-08-14 01:49:42	0
913	1	上工	1	mes_pro_work_record_type	0	success			1	2026-04-05 14:07:27	1	2026-08-14 01:49:42	0
914	2	下工	2	mes_pro_work_record_type	0	danger			1	2026-04-05 14:07:27	1	2026-08-14 01:49:42	0
915	1	草稿	0	mes_wm_product_produce_status	0	info		草稿状态	1	2026-04-05 15:53:46	1	2026-08-14 01:49:42	0
916	2	已完成	4	mes_wm_product_produce_status	0	success		已完成状态	1	2026-04-05 15:53:46	1	2026-08-14 01:49:42	0
917	3	已取消	5	mes_wm_product_produce_status	0	danger		已取消状态	1	2026-04-05 15:53:46	1	2026-08-14 01:49:42	0
918	0	草稿	0	mes_pro_task_status	0	default		PREPARE	1	2026-04-16 09:47:00	1	2026-08-14 01:49:42	0
919	1	已完成	4	mes_pro_task_status	0	success		FINISHED	1	2026-04-16 09:47:00	1	2026-08-14 01:49:42	0
920	2	已取消	5	mes_pro_task_status	0	danger		CANCELED	1	2026-04-16 09:47:00	1	2026-08-14 01:49:42	0
921	1	正常	0	im_message_status	0	success		正常（初始状态）	admin	2026-04-30 15:14:36	admin	2026-08-14 01:49:42	0
922	2	已撤回	2	im_message_status	0	danger		已撤回	admin	2026-04-30 15:14:36	admin	2026-08-14 01:49:42	0
923	1	不需要回执	0	im_message_receipt_status	0	info		NO_RECEIPT	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0
924	2	待完成	1	im_message_receipt_status	0	warning		PENDING	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0
925	3	已完成	2	im_message_receipt_status	0	success		DONE	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0
926	1	正常	0	im_friend_status	0	success		正常好友关系	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0
927	2	已删除	1	im_friend_status	0	danger		已删除好友关系	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0
928	1	正常	0	im_group_status	0	success		群正常	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0
929	2	已解散	1	im_group_status	0	info		群已解散	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0
930	1	群主	1	im_group_member_role	0	primary		\N	1	2026-05-02 02:14:12	1	2026-08-14 01:49:42	0
931	2	管理员	2	im_group_member_role	0	warning		\N	1	2026-05-02 02:14:12	1	2026-08-14 01:49:42	0
932	3	普通成员	3	im_group_member_role	0	info		\N	1	2026-05-02 02:14:12	1	2026-08-14 01:49:42	0
933	1	搜索	1	im_friend_add_source	0	default		\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0
934	2	群聊	2	im_friend_add_source	0	default		\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0
935	3	扫码	3	im_friend_add_source	0	default		\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0
936	4	名片	4	im_friend_add_source	0	default		\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0
937	1	等待验证	0	im_friend_request_handle_result	0	warning		\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0
938	2	已添加	1	im_friend_request_handle_result	0	success		\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0
939	3	已拒绝	2	im_friend_request_handle_result	0	info		\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0
940	101	文本	101	im_content_type	0			\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
941	102	图片	102	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
942	103	语音	103	im_content_type	0	warning		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
943	104	视频	104	im_content_type	0	warning		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
944	105	文件	105	im_content_type	0	info		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
945	2101	撤回	2101	im_content_type	0	danger		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
946	2200	回执	2200	im_content_type	0	warning		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
947	2201	已读	2201	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
948	1501	群创建	1501	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
949	1502	群信息变更	1502	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
950	1503	收到新的入群申请	1503	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
951	1504	成员退群	1504	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
952	1505	入群申请被同意	1505	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
953	1506	入群申请被拒绝	1506	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
954	1507	群主转让	1507	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
955	1508	成员被移出	1508	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
956	1509	成员加入	1509	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
957	1510	自由进群	1510	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
958	1511	群解散	1511	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
959	1512	成员禁言	1512	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
960	1513	成员取消禁言	1513	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
961	1514	全群禁言	1514	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
962	1515	全群取消禁言	1515	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
963	1516	成员昵称变更	1516	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
964	1517	添加管理员	1517	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
965	1518	撤销管理员	1518	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
966	1519	群公告变更	1519	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
967	1520	群名变更	1520	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
968	1531	群消息置顶	1531	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
969	1532	群消息取消置顶	1532	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
970	1533	群封禁变更	1533	im_content_type	0	success		\N	admin	2026-05-05 11:52:30	admin	2026-08-14 01:49:42	0
971	1204	新增好友	1204	im_content_type	0	success		\N	admin	2026-05-05 13:26:53	admin	2026-08-14 01:49:42	0
972	1205	好友被删除	1205	im_content_type	0	warning		\N	admin	2026-05-05 13:26:53	admin	2026-08-14 01:49:42	0
973	1	搜索	1	im_group_add_source	0			\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0
974	2	邀请	2	im_group_add_source	0			\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0
975	3	扫码	3	im_group_add_source	0			\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0
976	4	分享链接	4	im_group_add_source	0			\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0
977	1	未处理	0	im_group_request_handle_result	0			\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0
978	2	同意	1	im_group_request_handle_result	0			\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0
979	3	拒绝	2	im_group_request_handle_result	0			\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0
980	1	客户	1	merchant_type	0	primary		客户	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
981	2	供应商	2	merchant_type	0	success		供应商	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
982	3	客户/供应商	3	merchant_type	0	warning		客户/供应商	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
983	1	入库单	1	wms_order_type	0	success			1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0
984	2	出库单	2	wms_order_type	0	danger			1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0
985	3	移库单	3	wms_order_type	0	primary			1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0
986	4	盘库单	4	wms_order_type	0	warning			1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0
987	1	草稿	0	wms_order_status	0	info		草稿	1	2026-05-12 13:40:29	1	2026-08-14 01:49:42	0
988	2	已完成	4	wms_order_status	0	success		已完成	1	2026-05-12 13:40:29	1	2026-08-14 01:49:42	0
989	3	已作废	5	wms_order_status	0	danger		已作废	1	2026-05-12 13:40:29	1	2026-08-14 01:49:42	0
990	1	生产入库	100	wms_receipt_order_type	0	success			1	2026-05-11 11:21:49	1	2026-08-14 01:49:42	0
991	2	采购入库	101	wms_receipt_order_type	0	primary			1	2026-05-11 11:21:49	1	2026-08-14 01:49:42	0
992	3	退货入库	102	wms_receipt_order_type	0	warning			1	2026-05-11 11:21:49	1	2026-08-14 01:49:42	0
993	4	归还入库	103	wms_receipt_order_type	0	info			1	2026-05-13 16:02:33	1	2026-08-14 01:49:42	0
994	1	退货出库	200	wms_shipment_order_type	0	warning		退货出库	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
995	2	销售出库	201	wms_shipment_order_type	0	primary		销售出库	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
996	3	生产出库	202	wms_shipment_order_type	0	success		生产出库	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
997	1	语音	1	im_rtc_call_media_type	0			语音通话	admin	2026-05-16 11:34:50	admin	2026-08-14 01:49:42	0
998	2	视频	2	im_rtc_call_media_type	0			视频通话	admin	2026-05-16 11:34:50	admin	2026-08-14 01:49:42	0
999	1	私聊	1	im_rtc_call_conversation_type	0	primary		一对一私聊通话	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1000	2	群聊	2	im_rtc_call_conversation_type	0	success		群内多人通话	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1001	1	创建	10	im_rtc_call_status	0	info		通话已创建，等待接通	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1002	2	进行中	20	im_rtc_call_status	0	primary		已有人接通，通话中	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1003	3	已结束	30	im_rtc_call_status	0	success		通话结束	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1004	1	通话结束	1	im_rtc_call_end_reason	0	success		接通后任一方主动挂断	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1005	2	已拒绝	2	im_rtc_call_end_reason	0	warning		被叫接通前点拒接	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1006	3	已取消	3	im_rtc_call_end_reason	0	info		主叫接通前主动取消	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1007	4	无人接听	4	im_rtc_call_end_reason	0	info		振铃超时未接通	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1008	5	对方正忙	5	im_rtc_call_end_reason	0	warning		对方在另一通话中	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1009	6	通话异常	9	im_rtc_call_end_reason	0	danger		网络中断、设备失败等	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1010	1	发起人	1	im_rtc_participant_role	0	primary		通话发起者	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1011	2	被邀请者	2	im_rtc_participant_role	0	info		被邀请加入	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1012	3	主动加入者	3	im_rtc_participant_role	0	success		群通话场景，旁观者主动加入	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1013	1	邀请中	10	im_rtc_participant_status	0	info		已发出 invite，等待响应	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1014	2	已加入	20	im_rtc_participant_status	0	primary		已接通并进入房间	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1015	3	已拒绝	30	im_rtc_participant_status	0	warning		接通前点拒接	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1016	4	未应答	40	im_rtc_participant_status	0	info		通话已结束仍未应答	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1017	5	已离开	50	im_rtc_participant_status	0	success		接通后挂断 / 离开	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1018	1610	通话开始	1610	im_content_type	0	info		入消息流；私聊定向通知，群聊全员广播	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1019	1611	通话结束	1611	im_content_type	0	info		入消息流；私聊准气泡，群聊系统 tip	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1020	125	素材	125	im_content_type	0	success		频道运营推送的图文卡片消息	1	2026-05-18 13:14:34	admin	2026-08-14 01:49:42	0
1021	1	富文本	1	im_channel_material_type	0	primary			1	2026-05-19 14:09:25	1	2026-08-14 01:49:42	0
1022	2	外链	2	im_channel_material_type	0	info			1	2026-05-19 14:09:25	1	2026-08-14 01:49:42	0
1023	7	SN 码	109	mes_wm_barcode_biz_type	0	default		SN	1	2026-06-13 10:30:30	1	2026-08-14 01:49:42	0
1024	107	合并转发	107	im_content_type	0			\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1025	108	名片	108	im_content_type	0			\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1026	115	表情	115	im_content_type	0			\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1027	1201	好友申请被同意	1201	im_content_type	0	success		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1028	1202	好友申请被拒绝	1202	im_content_type	0	warning		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1029	1203	收到新的好友申请	1203	im_content_type	0	success		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1030	1207	加入黑名单	1207	im_content_type	0	danger		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1031	1208	移出黑名单	1208	im_content_type	0	success		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1032	1209	好友资料变更	1209	im_content_type	0	info		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1033	1210	好友信息批量更新	1210	im_content_type	0	info		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1034	1530	群成员个人设置变更	1530	im_content_type	0	info		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1035	1601	通话信令	1601	im_content_type	0	info		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1036	1602	通话参与者加入	1602	im_content_type	0	info		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1037	1603	通话参与者离开	1603	im_content_type	0	info		\N	admin	2026-06-16 03:47:00	admin	2026-08-14 01:49:42	0
1038	0	评论	0	bpm_comment_type	0	primary		流程评论类型 - 评论	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1039	1	审批通过	1	bpm_comment_type	0	success		流程评论类型 - 审批通过	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1040	2	不通过	2	bpm_comment_type	0	danger		流程评论类型 - 不通过	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1041	3	已取消	3	bpm_comment_type	0	info		流程评论类型 - 已取消	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1042	4	退回	4	bpm_comment_type	0	warning		流程评论类型 - 退回	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1043	5	委派发起	5	bpm_comment_type	0	primary		流程评论类型 - 委派发起	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1044	6	委派完成	6	bpm_comment_type	0	primary		流程评论类型 - 委派完成	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1045	7	转派	7	bpm_comment_type	0	warning		流程评论类型 - 转派	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1046	8	加签	8	bpm_comment_type	0	primary		流程评论类型 - 加签	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1047	9	减签	9	bpm_comment_type	0	info		流程评论类型 - 减签	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0
1048	1	在职	1	hrm_employee_entry_status	0	success		Wukong entry_status=1	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1049	2	待入职	2	hrm_employee_entry_status	0	primary		Wukong entry_status=2	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1050	3	待离职	3	hrm_employee_entry_status	0	warning		Wukong entry_status=3	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1051	4	离职	4	hrm_employee_entry_status	0	info		Wukong entry_status=4	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1052	1	正式	1	hrm_employee_status	0	success		Wukong status=1	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1053	2	试用	2	hrm_employee_status	0	primary		Wukong status=2	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1054	3	实习	3	hrm_employee_status	0	warning		Wukong status=3	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1055	4	兼职	4	hrm_employee_status	0	info		Wukong status=4	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1056	5	劳务	5	hrm_employee_status	0	info		Wukong status=5	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1057	6	顾问	6	hrm_employee_status	0	info		Wukong status=6	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1058	7	返聘	7	hrm_employee_status	0	warning		Wukong status=7	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1059	8	外包	8	hrm_employee_status	0	danger		Wukong status=8	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1060	1	正式	1	hrm_employee_type	0	success		Wukong employment_forms=1	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1061	2	非正式	2	hrm_employee_type	0	warning		Wukong employment_forms=2	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1062	2	停止招聘	0	hrm_recruit_post_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1063	1	招聘中	1	hrm_recruit_post_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1064	1	全职	1	hrm_recruit_job_nature	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1065	2	实习	2	hrm_recruit_job_nature	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1066	3	兼职	3	hrm_recruit_job_nature	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1067	1	不限	1	hrm_recruit_work_time	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1068	2	1 年以下	2	hrm_recruit_work_time	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1069	3	1-3 年	3	hrm_recruit_work_time	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1070	4	3-5 年	4	hrm_recruit_work_time	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1071	5	5-10 年	5	hrm_recruit_work_time	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1072	6	10 年以上	6	hrm_recruit_work_time	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1073	1	不限	1	hrm_recruit_post_education	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1074	2	高中及以上	2	hrm_recruit_post_education	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1075	3	大专及以上	3	hrm_recruit_post_education	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1076	4	本科及以上	4	hrm_recruit_post_education	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1077	5	硕士及以上	5	hrm_recruit_post_education	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1078	6	博士	6	hrm_recruit_post_education	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1079	1	元/月	1	hrm_recruit_salary_unit	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1080	2	元/年	2	hrm_recruit_salary_unit	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1081	1	紧急	1	hrm_recruit_emergency_level	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1082	2	一般	2	hrm_recruit_emergency_level	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1083	1	新候选人	1	hrm_recruit_candidate_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1084	2	初选通过	2	hrm_recruit_candidate_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1085	3	安排面试	3	hrm_recruit_candidate_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1086	4	面试通过	4	hrm_recruit_candidate_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1087	5	已发 offer	5	hrm_recruit_candidate_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1088	6	待入职	6	hrm_recruit_candidate_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1089	7	已淘汰	7	hrm_recruit_candidate_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1090	8	已入职	8	hrm_recruit_candidate_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1091	1	小学	1	hrm_recruit_candidate_education	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1092	2	初中	2	hrm_recruit_candidate_education	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1093	3	高中	3	hrm_recruit_candidate_education	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1094	4	大专	4	hrm_recruit_candidate_education	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1095	5	本科	5	hrm_recruit_candidate_education	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1096	6	硕士	6	hrm_recruit_candidate_education	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1097	7	博士	7	hrm_recruit_candidate_education	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1098	1	现场面试	1	hrm_recruit_interview_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1099	2	电话面试	2	hrm_recruit_interview_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1100	3	视频面试	3	hrm_recruit_interview_type	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1101	1	面试未完成	1	hrm_recruit_interview_result	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1102	2	面试通过	2	hrm_recruit_interview_result	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1103	3	面试未通过	3	hrm_recruit_interview_result	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1104	4	面试取消	4	hrm_recruit_interview_result	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1105	1	上班打卡	1	hrm_attendance_clock_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1106	2	下班打卡	2	hrm_attendance_clock_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1107	1	手机端打卡	1	hrm_attendance_clock_source	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1108	2	手工录入	2	hrm_attendance_clock_source	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1109	1	正常	0	hrm_attendance_clock_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1110	2	迟到	1	hrm_attendance_clock_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1111	3	早退	2	hrm_attendance_clock_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1112	4	缺卡	3	hrm_attendance_clock_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1113	1	上班	1	hrm_attendance_holiday_type	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1114	2	休息	2	hrm_attendance_holiday_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1115	1	否	0	hrm_attendance_yes_no	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1116	2	是	1	hrm_attendance_yes_no	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1117	1	年假	年假	hrm_attendance_leave_type	0	success			admin	2026-07-23 14:40:42	admin	2026-08-14 01:49:42	0
1118	2	事假	事假	hrm_attendance_leave_type	0	warning			admin	2026-07-23 14:40:42	admin	2026-08-14 01:49:42	0
1119	3	病假	病假	hrm_attendance_leave_type	0	danger			admin	2026-07-23 14:40:42	admin	2026-08-14 01:49:42	0
1120	4	调休	调休	hrm_attendance_leave_type	0	primary			admin	2026-07-23 14:40:42	admin	2026-08-14 01:49:42	0
1121	1	每月固定扣款	1	hrm_attendance_late_early_deduct_method	0	default			admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0
1122	2	按分钟扣款	2	hrm_attendance_late_early_deduct_method	0	default			admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0
1123	3	按次数扣款	3	hrm_attendance_late_early_deduct_method	0	default			admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0
1124	1	按旷工天数扣款	1	hrm_attendance_absenteeism_deduct_method	0	default			admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0
1125	1	按缺卡次数扣款	1	hrm_attendance_misscard_deduct_method	0	default			admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0
1126	1	入职定薪	0	hrm_salary_change_reason	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1127	2	入职核定	1	hrm_salary_change_reason	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1128	3	转正	2	hrm_salary_change_reason	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1129	4	晋升	3	hrm_salary_change_reason	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1130	5	调动	4	hrm_salary_change_reason	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1131	6	年中调薪	5	hrm_salary_change_reason	0	info			admin	2026-07-30 01:58:46	admin	2026-08-14 01:49:42	0
1132	7	年度调薪	6	hrm_salary_change_reason	0	info			admin	2026-07-30 01:58:46	admin	2026-08-14 01:49:42	0
1133	8	特别调薪	7	hrm_salary_change_reason	0	danger			admin	2026-07-30 01:58:46	admin	2026-08-14 01:49:42	0
1134	9	其他	8	hrm_salary_change_reason	0	info			admin	2026-07-30 01:58:46	admin	2026-08-14 01:49:42	0
1135	1	未定薪	0	hrm_salary_change_type	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1136	2	已定薪	1	hrm_salary_change_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1137	3	已调薪	2	hrm_salary_change_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1138	1	待生效	0	hrm_salary_change_record_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1139	2	生效	1	hrm_salary_change_record_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1140	3	已取消	2	hrm_salary_change_record_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1141	1	待核算	5	hrm_salary_month_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1142	2	已核算	11	hrm_salary_month_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1143	3	历史工资表	10	hrm_salary_month_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1144	1	工资薪金所得税	1	hrm_salary_tax_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1145	2	劳务报酬所得税	2	hrm_salary_tax_type	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1146	3	不计税	3	hrm_salary_tax_type	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1147	1	减项	0	hrm_salary_option_plus_type	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1148	2	加项	1	hrm_salary_option_plus_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1149	3	计算项	2	hrm_salary_option_plus_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1150	1	未读	0	hrm_salary_slip_read_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1151	2	已读	1	hrm_salary_slip_read_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1152	1	否	0	hrm_salary_yes_no	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1153	2	是	1	hrm_salary_yes_no	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1154	1	比例	1	hrm_insurance_scheme_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1155	2	金额	2	hrm_insurance_scheme_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1156	1	养老保险	1	hrm_insurance_project_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1157	2	医疗保险	2	hrm_insurance_project_type	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1158	3	失业保险	3	hrm_insurance_project_type	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1159	4	工伤保险	4	hrm_insurance_project_type	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1160	5	生育保险	5	hrm_insurance_project_type	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1161	6	补充大病医疗	6	hrm_insurance_project_type	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1162	7	补充养老	7	hrm_insurance_project_type	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1163	8	残保金	8	hrm_insurance_project_type	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1164	9	社保自定义	9	hrm_insurance_project_type	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1165	10	公积金	10	hrm_insurance_project_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1166	11	公积金自定义	11	hrm_insurance_project_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1167	1	未归档	0	hrm_insurance_month_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1168	2	已归档	1	hrm_insurance_month_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1169	1	停保	0	hrm_insurance_emp_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1170	2	正常	1	hrm_insurance_emp_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1171	1	否	0	hrm_insurance_yes_no	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1172	2	是	1	hrm_insurance_yes_no	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1173	1	草稿	1	hrm_performance_plan_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1174	2	未开始	2	hrm_performance_plan_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1175	3	进行中	3	hrm_performance_plan_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1176	4	已归档	4	hrm_performance_plan_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1177	5	终止	5	hrm_performance_plan_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1178	1	未开始	0	hrm_performance_stage_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1179	2	员工填写	1	hrm_performance_stage_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1180	3	目标确认	2	hrm_performance_stage_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1181	4	自评	3	hrm_performance_stage_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1182	5	他人评分	4	hrm_performance_stage_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1183	6	结果审核	5	hrm_performance_stage_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1184	7	结果确认	6	hrm_performance_stage_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1185	8	申诉确认	7	hrm_performance_stage_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1186	9	归档	8	hrm_performance_stage_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1187	10	结束	10	hrm_performance_stage_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1188	1	无申诉	0	hrm_performance_appeal_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1189	2	待处理	1	hrm_performance_appeal_status	0	warning			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1190	3	已通过	2	hrm_performance_appeal_status	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1191	4	已驳回	3	hrm_performance_appeal_status	0	danger			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1192	5	已取消	4	hrm_performance_appeal_status	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1193	10	执行中	9	hrm_performance_stage_status	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1194	1	加权计算	1	hrm_performance_score_calculation	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1195	1	不限制	0	hrm_performance_upper_limit_type	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1196	2	固定分	1	hrm_performance_upper_limit_type	0	primary			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1197	1	否	0	hrm_performance_yes_no	0	info			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1198	2	是	1	hrm_performance_yes_no	0	success			admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1199	1	未处理	0	hrm_performance_assessment_stage_status	0	info			admin	2026-07-30 08:36:21	admin	2026-08-14 01:49:42	0
1200	2	已处理	1	hrm_performance_assessment_stage_status	0	success			admin	2026-07-30 08:36:21	admin	2026-08-14 01:49:42	0
1201	3	待处理	2	hrm_performance_assessment_stage_status	0	warning			admin	2026-07-30 08:36:21	admin	2026-08-14 01:49:42	0
1202	4	已驳回	3	hrm_performance_assessment_stage_status	0	danger			admin	2026-07-30 08:36:21	admin	2026-08-14 01:49:42	0
1203	5	处理中	4	hrm_performance_assessment_stage_status	0	primary			admin	2026-07-30 08:36:21	admin	2026-08-14 01:49:42	0
1204	6	已申诉	5	hrm_performance_assessment_stage_status	0	warning			admin	2026-07-30 08:36:21	admin	2026-08-14 01:49:42	0
1205	1	小学	1	hrm_employee_education	0	info			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1206	2	初中	2	hrm_employee_education	0	info			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1207	3	中专	3	hrm_employee_education	0	primary			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1208	4	中职	4	hrm_employee_education	0	primary			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1209	5	技校	5	hrm_employee_education	0	primary			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1210	6	高中	6	hrm_employee_education	0	primary			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1211	7	大专	7	hrm_employee_education	0	primary			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1212	8	本科	8	hrm_employee_education	0	success			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1213	9	硕士	9	hrm_employee_education	0	warning			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1214	10	博士	10	hrm_employee_education	0	danger			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1215	11	博士后	11	hrm_employee_education	0	danger			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1216	12	其他	12	hrm_employee_education	0	info			admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0
1217	1	主管	1	fms_account_user_level	0	success			1	2026-08-06 21:49:33	1	2026-08-14 01:49:42	0
1218	2	会计	3	fms_account_user_level	0	primary			1	2026-08-06 21:49:33	1	2026-08-14 01:49:42	0
1219	3	查看者	2	fms_account_user_level	0	info			1	2026-08-06 21:49:33	1	2026-08-14 01:49:42	0
1220	1	流动资产	1-1	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1221	2	非流动资产	1-2	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1222	3	流动负债	2-1	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1223	4	非流动负债	2-2	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1224	5	所有者权益	3-1	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1225	6	成本	4-1	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1226	7	营业收入	5-1	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1227	8	其他收益	5-2	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1228	9	期间费用	5-3	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1229	10	其他损失	5-4	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1230	11	营业成本及税金	5-5	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1231	12	以前年度损益调整	5-6	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1232	13	所得税	5-7	fms_subject_category	0				1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1233	1	借	1	fms_debit_credit_direction	0	primary			1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1234	2	贷	2	fms_debit_credit_direction	0	warning			1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0
1235	1	资产负债表	1	fms_finance_indicator_type	0	primary			1	2026-08-12 22:44:06	1	2026-08-14 01:49:42	0
1236	2	利润表	2	fms_finance_indicator_type	0	success			1	2026-08-12 22:44:06	1	2026-08-14 01:49:42	0
1237	1	资产	1	fms_subject_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1238	2	负债	2	fms_subject_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1239	3	所有者权益	3	fms_subject_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1240	4	成本	4	fms_subject_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1241	5	损益	5	fms_subject_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1242	6	共同	6	fms_subject_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1243	1	客户	1	fms_auxiliary_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1244	2	供应商	2	fms_auxiliary_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1245	3	职员	3	fms_auxiliary_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1246	4	项目	4	fms_auxiliary_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1247	5	部门	5	fms_auxiliary_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1248	6	存货	6	fms_auxiliary_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1249	7	自定义	7	fms_auxiliary_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1250	1	待审核	0	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1251	2	已审核	1	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1252	3	已驳回	2	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1253	4	审核中	3	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1254	5	已撤回	4	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1255	6	未提交	5	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1256	7	已创建	6	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1257	8	已删除	7	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1258	9	已作废	8	fms_voucher_status	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1259	1	按凭证号顺次前移补齐断号	1	fms_voucher_tidy_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1260	2	按日期重新排序	2	fms_voucher_tidy_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1261	1	余额	0	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1262	2	借方余额	1	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1263	3	贷方余额	2	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1264	4	科目借方余额	3	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1265	5	科目贷方余额	4	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1266	6	借方发生额	5	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1267	7	贷方发生额	6	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1268	8	损益发生额	7	fms_formula_rule	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1269	1	资产负债表	1	fms_report_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1270	2	利润表	2	fms_report_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1271	3	现金流量表	3	fms_report_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1272	4	现金流量辅助数据	4	fms_report_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1273	1	月度	1	fms_report_period_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1274	2	季度	2	fms_report_period_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1275	1	与科目方向相同	1	fms_ledger_balance_mode	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1276	2	与科目方向相反	2	fms_ledger_balance_mode	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1277	1	小企业会计准则（2013 年颁）	1	fms_accounting_standard	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1278	1	常规结账	1	fms_closing_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1279	2	结转损益	2	fms_closing_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1280	3	转出未交增值税	3	fms_closing_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1281	4	计提地税	4	fms_closing_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1282	5	计提所得税	5	fms_closing_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1283	1	期末	1	fms_closing_time_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1284	2	期初	2	fms_closing_time_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1285	3	年初	3	fms_closing_time_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1286	1	收益和损失分开结转	1	fms_closing_voucher_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1287	2	收益和损失同时结转	2	fms_closing_voucher_type	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1288	1	日常开支	1	fms_closing_template_category	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1289	2	采购销售	2	fms_closing_template_category	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1290	3	往来款	3	fms_closing_template_category	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1291	4	转账业务	4	fms_closing_template_category	0				1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0
1292	0	草稿	0	cms_article_status	0	info			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1293	1	待审核	1	cms_article_status	0	warning			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1294	2	已下线	2	cms_article_status	0	info			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1295	3	已退回	3	cms_article_status	0	danger			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1296	10	待发布	10	cms_article_status	0	warning			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1297	11	已发布	11	cms_article_status	0	success			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1298	20	已删除	20	cms_article_status	0	danger			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1299	21	已归档	21	cms_article_status	0	info			1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0
1307	1	富文本	1	cms_editor_type	0				1	2026-08-15 21:33:04	1	2026-08-15 21:33:04	0
1308	2	Markdown	2	cms_editor_type	0				1	2026-08-15 21:33:04	1	2026-08-15 21:33:04	0
1310	1	文档	3	pms_knowledge_document_type	0	primary		文档	1	2026-08-23 17:41:22	1	2026-08-23 17:41:22	0
1311	2	文件	4	pms_knowledge_document_type	0	info		文件	1	2026-08-23 17:41:22	1	2026-08-23 17:41:22	0
1313	1	知识库	1	pms_knowledge_object_type	0	primary		知识库	1	2026-08-25 12:17:24	1	2026-08-25 12:17:24	0
1314	2	文件夹	2	pms_knowledge_object_type	0	warning		文件夹	1	2026-08-25 12:17:24	1	2026-08-25 12:17:24	0
1315	3	文档	3	pms_knowledge_object_type	0	info		文档	1	2026-08-25 12:17:24	1	2026-08-25 12:17:24	0
1316	4	文件	4	pms_knowledge_object_type	0	success		文件	1	2026-08-25 12:17:24	1	2026-08-25 12:17:24	0
1321	2	低	1	pms_work_item_priority	0	info		低	1	2026-08-29 17:15:11	1	2026-08-29 17:29:01	0
1322	3	中	2	pms_work_item_priority	0	warning		中	1	2026-08-29 17:15:11	1	2026-08-29 17:29:01	0
1323	4	高	3	pms_work_item_priority	0	danger		高	1	2026-08-29 17:15:11	1	2026-08-29 17:29:01	0
1327	1	功能问题	1	pms_work_item_defect_type	0	danger		功能问题	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0
1328	2	界面优化	2	pms_work_item_defect_type	0	warning		界面优化	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0
1329	3	易用性问题	3	pms_work_item_defect_type	0	info		易用性问题	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0
1330	4	安全问题	4	pms_work_item_defect_type	0	danger		安全问题	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0
1331	5	性能问题	5	pms_work_item_defect_type	0	warning		性能问题	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0
1332	6	代码错误	6	pms_work_item_defect_type	0	info		代码错误	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0
1334	1	无	0	pms_work_item_priority	0	default		无	1	2026-08-29 17:29:01	1	2026-08-29 17:29:01	0
1335	15	支付宝小程序支付	alipay_lite	pay_channel_code	0	primary		支付宝小程序支付	1	2026-08-30 11:54:48	1	2026-08-30 11:54:48	0
1336	7	TCP	tcp	iot_protocol_type	0			TCP 协议	1	2026-08-30 16:07:20	1	2026-08-30 16:07:20	0
1337	1	是	true	cms_boolean	0	success			1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1338	2	否	false	cms_boolean	0	info			1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1339	1	独立访客	1	cms_interaction_mode	0				1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1340	2	独立 IP	2	cms_interaction_mode	0				1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1341	3	独立用户	3	cms_interaction_mode	0				1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1342	0	正常	0	cms_vote_status	0	success			1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1343	1	未启用	1	cms_vote_status	0	info			1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1344	2	未开始	2	cms_vote_status	0	warning			1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1345	3	已结束	3	cms_vote_status	0	danger			1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0
1346	1	通用项目	1	pms_project_type	0	primary		通用项目	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1347	2	敏捷开发项目	2	pms_project_type	0	success		敏捷开发项目	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1348	1	进行中	1	pms_project_status	0	primary		进行中	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1349	2	已归档	2	pms_project_status	0	info		已归档	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1350	3	回收站	3	pms_project_status	0	danger		回收站	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1351	1	最高	1	pms_project_level	0	danger		最高	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1352	2	较高	2	pms_project_level	0	warning		较高	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1353	3	普通	3	pms_project_level	0	primary		普通	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1354	4	较低	4	pms_project_level	0	info		较低	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1355	5	最低	5	pms_project_level	0	info		最低	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1356	1	全部项目	1	pms_project_group_type	0	primary		全部项目	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1357	2	未分组	2	pms_project_group_type	0	info		未分组	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1358	3	自定义分组	3	pms_project_group_type	0	success		自定义分组	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1359	1	全部项目	1	pms_project_scene_type	0	primary		全部项目	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1360	2	我负责的	2	pms_project_scene_type	0	success		我负责的	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1361	3	我参与的	3	pms_project_scene_type	0	info		我参与的	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1362	1	按访问时间	1	pms_project_sort_type	0	primary		按访问时间	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1363	2	按创建时间	2	pms_project_sort_type	0	info		按创建时间	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1364	1	项目拥有者	1	pms_project_member_level	0	danger		项目拥有者	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1365	2	项目管理员	2	pms_project_member_level	0	warning		项目管理员	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1366	3	编辑	3	pms_project_member_level	0	primary		编辑	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1367	4	只读	4	pms_project_member_level	0	info		只读	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1368	1	未开始	1	pms_iteration_status	0	info		未开始	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1369	2	进行中	2	pms_iteration_status	0	primary		进行中	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1370	3	已完成	3	pms_iteration_status	0	success		已完成	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1371	1	需求	2	pms_work_item_type	0	primary		需求	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1372	2	任务	3	pms_work_item_type	0	warning		任务	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1373	3	缺陷	4	pms_work_item_type	0	danger		缺陷	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1374	1	未开始	1	pms_work_item_status_type	0	info		未开始	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1375	2	进行中	2	pms_work_item_status_type	0	primary		进行中	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1376	3	已完成	3	pms_work_item_status_type	0	success		已完成	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1377	1	正常	1	pms_work_item_lifecycle_status	0	primary		正常	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1378	2	已归档	2	pms_work_item_lifecycle_status	0	info		已归档	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1379	3	回收站	3	pms_work_item_lifecycle_status	0	danger		回收站	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1380	1	回收站	-1	pms_knowledge_document_status	0	danger		回收站	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1381	2	草稿	0	pms_knowledge_document_status	0	info		草稿	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1382	3	正常	1	pms_knowledge_document_status	0	success		正常	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1383	4	模板	2	pms_knowledge_document_status	0	primary		模板	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1384	1	管理员	1	pms_knowledge_content_level	0	danger		管理员	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1385	2	可编辑	2	pms_knowledge_content_level	0	primary		可编辑	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1386	3	仅预览	3	pms_knowledge_content_level	0	info		仅预览	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1387	4	可下载	4	pms_knowledge_content_level	0	warning		可下载	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1388	5	可上传下载	5	pms_knowledge_content_level	0	success		可上传下载	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1389	1	全部知识库	1	pms_knowledge_group_type	0	primary		全部知识库	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1390	2	未分组	2	pms_knowledge_group_type	0	info		未分组	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1391	3	自定义分组	3	pms_knowledge_group_type	0	success		自定义分组	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1392	1	创建人	1	pms_knowledge_library_member_level	0	danger		创建人	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1393	2	管理员	2	pms_knowledge_library_member_level	0	warning		管理员	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1394	3	成员	3	pms_knowledge_library_member_level	0	primary		成员	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0
1409	1	上班打卡	1	oa_attendance_type	0	primary			1	2026-09-05 09:26:25	1	2026-09-05 09:26:25	0
1410	2	下班打卡	2	oa_attendance_type	0	info			1	2026-09-05 09:26:25	1	2026-09-05 09:26:25	0
1411	1	正常	1	oa_attendance_status	0	success			1	2026-09-05 09:26:25	1	2026-09-05 09:26:25	0
1412	2	迟到	2	oa_attendance_status	0	warning			1	2026-09-05 09:26:25	1	2026-09-05 09:26:25	0
1413	3	早退	3	oa_attendance_status	0	danger			1	2026-09-05 09:26:25	1	2026-09-05 09:26:25	0
1416	0	未运行	0	cms_collection_status	0	info		\N	1	2026-09-05 21:01:49	1	2026-09-05 21:01:49	0
1417	1	等待执行	5	cms_collection_status	0	warning		\N	1	2026-09-05 21:01:49	1	2026-09-05 21:01:49	0
1418	2	运行中	1	cms_collection_status	0	success		\N	1	2026-09-05 21:01:49	1	2026-09-05 21:01:49	0
1419	3	暂停	2	cms_collection_status	0	warning		\N	1	2026-09-05 21:01:49	1	2026-09-05 21:01:49	0
1420	4	完成	3	cms_collection_status	0	success		\N	1	2026-09-05 21:01:49	1	2026-09-05 21:01:49	0
1421	5	出错	4	cms_collection_status	0	danger		\N	1	2026-09-05 21:01:49	1	2026-09-05 21:01:49	0
1423	1	一般	1	oa_priority	0	info			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1424	2	重要	2	oa_priority	0	warning			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1425	3	紧急	3	oa_priority	0	danger			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1426	1	日程提醒	1	oa_schedule_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1427	2	假日安排	2	oa_schedule_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1428	1	日计划	1	oa_plan_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1429	2	周计划	2	oa_plan_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1430	3	月计划	3	oa_plan_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1431	1	未完成	1	oa_plan_status	0	warning			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1432	2	已完成	2	oa_plan_status	0	success			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1433	3	已取消	3	oa_plan_status	0	info			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1434	1	我的笔记	1	oa_note_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1435	2	公司笔记	2	oa_note_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1436	3	共享笔记	3	oa_note_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1437	1	邮件	1	oa_mail_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1438	2	通知	2	oa_mail_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1439	3	公告	3	oa_mail_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1440	1	公告	1	oa_discussion_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1441	2	讨论	2	oa_discussion_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1442	3	投票	3	oa_discussion_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1443	1	公事	1	oa_task_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1444	2	私事	2	oa_task_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1445	1	新任务	1	oa_task_status	0	info			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1446	2	已接收	2	oa_task_status	0	primary			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1447	3	进行中	3	oa_task_status	0	warning			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1448	4	已提交	4	oa_task_status	0	warning			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1449	5	已完成	5	oa_task_status	0	success			1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1450	1	公告	1	oa_announcement_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1451	2	通知	2	oa_announcement_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1452	3	投票	3	oa_announcement_type	0				1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0
1454	1	公章	1	oa_seal_type	0	primary		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1455	2	合同章	2	oa_seal_type	0	success		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1456	3	财务章	3	oa_seal_type	0	warning		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1457	4	法人章	4	oa_seal_type	0	danger		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1458	5	发票章	5	oa_seal_type	0	info		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1459	6	部门章	6	oa_seal_type	0	info		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1460	1	行政类	1	oa_seal_category	0	primary		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1461	2	业务类	2	oa_seal_category	0	success		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1462	3	财务类	3	oa_seal_category	0	warning		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1463	4	其他类	4	oa_seal_category	0	info		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1464	1	在库	0	oa_seal_status	0	success		\N	1	2026-09-10 19:44:43	1	2026-09-11 16:26:36	0
1465	2	停用	1	oa_seal_status	0	info		\N	1	2026-09-10 19:44:43	1	2026-09-11 16:26:36	0
1466	3	使用中	2	oa_seal_status	0	warning		\N	1	2026-09-10 19:44:43	1	2026-09-11 16:26:36	0
1468	1	合同用印	1	oa_seal_apply_type	0	primary		\N	1	2026-09-10 19:44:43	1	2026-09-12 09:23:02	0
1469	2	协议用印	2	oa_seal_apply_type	0	success		\N	1	2026-09-10 19:44:43	1	2026-09-12 09:23:02	0
1470	3	证明用印	3	oa_seal_apply_type	0	warning		\N	1	2026-09-10 19:44:43	1	2026-09-12 09:23:02	0
1471	4	授权用印	4	oa_seal_apply_type	0	info		\N	1	2026-09-10 19:44:43	1	2026-09-12 09:23:02	0
1472	1	现场用印	1	oa_seal_use_mode	0	success		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1473	2	外借	2	oa_seal_use_mode	0	warning		\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
1474	1	待处理	0	oa_seal_use_status	0	info		\N	1	2026-09-10 19:44:43	1	2026-09-11 16:26:36	0
1475	2	已完成	1	oa_seal_use_status	0	success		\N	1	2026-09-10 19:44:43	1	2026-09-11 16:26:36	0
1476	3	外借中	2	oa_seal_use_status	0	warning		\N	1	2026-09-10 19:44:43	1	2026-09-11 16:26:36	0
1477	4	已归还	3	oa_seal_use_status	0	success		\N	1	2026-09-10 19:44:43	1	2026-09-11 16:26:36	0
1478	0	空闲	0	oa_vehicle_status	0	success		\N	1	2026-09-10 20:06:23	1	2026-09-10 20:06:23	0
1479	1	停用	1	oa_vehicle_status	0	info		\N	1	2026-09-10 20:06:23	1	2026-09-10 20:06:23	0
1480	2	使用中	2	oa_vehicle_status	0	warning		\N	1	2026-09-10 20:06:23	1	2026-09-10 20:06:23	0
1481	0	公务用车	公务用车	oa_vehicle_category	0	primary		\N	1	2026-09-10 20:06:23	1	2026-09-10 20:06:23	0
1485	1	商务接待	商务接待	oa_vehicle_category	0	success		\N	1	2026-09-10 20:22:10	1	2026-09-10 20:22:10	0
1486	2	员工通勤	员工通勤	oa_vehicle_category	0	primary		\N	1	2026-09-10 20:22:10	1	2026-09-10 20:22:10	0
1487	3	物流运输	物流运输	oa_vehicle_category	0	warning		\N	1	2026-09-10 20:22:10	1	2026-09-10 20:22:10	0
1488	4	生产作业	生产作业	oa_vehicle_category	0	warning		\N	1	2026-09-10 20:22:10	1	2026-09-10 20:22:10	0
1489	5	其他	其他	oa_vehicle_category	0	info		\N	1	2026-09-10 20:22:10	1	2026-09-10 20:22:10	0
1492	1	日报	1	oa_work_report_type	0	primary			1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
1493	2	周报	2	oa_work_report_type	0	warning			1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
1494	3	月报	3	oa_work_report_type	0	success			1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
1495	1	草稿	1	oa_work_report_status	0	info			1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
1496	2	已提交	2	oa_work_report_status	0	success			1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
1499	5	已逾期	4	oa_seal_use_status	0	danger		\N	1	2026-09-11 16:26:36	1	2026-09-11 16:26:36	0
1500	5	其他用印	5	oa_seal_apply_type	0	info		\N	1	2026-09-12 09:23:02	1	2026-09-12 09:23:02	0
1501	2	内部会议室	1	oa_meeting_room_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-13 00:14:30	0
1502	3	外部会议室	2	oa_meeting_room_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-13 00:14:30	0
1503	4	培训室	3	oa_meeting_room_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-13 00:14:30	0
1504	5	多功能厅	4	oa_meeting_room_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-13 00:14:30	0
1505	1	正常	0	oa_meeting_room_status	0	success		\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1506	2	维修中	1	oa_meeting_room_status	0	warning		\N	1	2026-09-12 22:35:18	1	2026-09-13 00:14:30	0
1507	3	不可用	2	oa_meeting_room_status	0	danger		\N	1	2026-09-12 22:35:18	1	2026-09-13 00:14:30	0
1508	2	电视	1	oa_meeting_room_equipment	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1509	3	电脑	2	oa_meeting_room_equipment	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1510	4	遥控器	3	oa_meeting_room_equipment	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1511	5	投影仪	4	oa_meeting_room_equipment	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1512	6	饮水机	5	oa_meeting_room_equipment	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1513	7	置物柜	6	oa_meeting_room_equipment	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1514	1	全部成员	0	oa_meeting_room_booking_scope	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1515	2	指定成员	1	oa_meeting_room_booking_scope	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1516	2	不提醒	1	oa_meeting_room_reminder_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1517	3	提前5分钟	2	oa_meeting_room_reminder_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1518	4	提前10分钟	3	oa_meeting_room_reminder_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1519	5	提前15分钟	4	oa_meeting_room_reminder_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1520	6	提前30分钟	5	oa_meeting_room_reminder_type	0			\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1521	1	待使用	0	oa_meeting_room_use_status	0	info		\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1522	2	使用中	1	oa_meeting_room_use_status	0	primary		\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1523	3	已完成	2	oa_meeting_room_use_status	0	success		\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1524	4	已取消	3	oa_meeting_room_use_status	0	danger		\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
1525	1	飞机	1	oa_transport_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1526	2	高铁/动车	2	oa_transport_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1527	3	火车	3	oa_transport_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1528	4	长途汽车	4	oa_transport_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1529	5	自驾	5	oa_transport_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1530	6	其他	6	oa_transport_type	0	info		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1531	1	交通费	1	oa_expense_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1532	2	住宿费	2	oa_expense_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1533	3	餐饮费	3	oa_expense_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1534	4	通讯费	4	oa_expense_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1535	5	市内交通	5	oa_expense_type	0	primary		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1536	6	其他	6	oa_expense_type	0	info		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1537	1	未报销	0	oa_reimburse_status	0	info		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1538	2	已报销	1	oa_reimburse_status	0	success		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1539	1	未支付	0	oa_pay_status	0	info		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1540	2	已支付	1	oa_pay_status	0	success		\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
1556	1	文具类	1	oa_supply_category	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1557	2	打印耗材	2	oa_supply_category	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1558	3	生活用品	3	oa_supply_category	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1559	4	电脑办公	4	oa_supply_category	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1560	5	办公设备	5	oa_supply_category	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-18 00:59:24	0
1561	7	财务用品	6	oa_supply_category	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-18 00:59:24	0
1563	0	消耗品	1	oa_supply_manage_type	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1564	1	借用品	2	oa_supply_manage_type	0	warning		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1565	2	资产品	3	oa_supply_manage_type	0	success		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1566	0	领用	1	oa_supply_use_type	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1567	1	借用	2	oa_supply_use_type	0	warning		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1568	0	自取	1	oa_supply_pickup_method	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1569	0	申请中	-1	oa_supply_item_status	0	info		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1570	1	待发放	0	oa_supply_item_status	0	warning		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1571	2	已领用	1	oa_supply_item_status	0	success		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1572	3	待归还	2	oa_supply_item_status	0	primary		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1573	4	已归还	3	oa_supply_item_status	0	success		\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
1574	0	公开	0	oa_official_doc_secret_level	0	info		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1575	1	内部	1	oa_official_doc_secret_level	0	primary		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1576	2	秘密	2	oa_official_doc_secret_level	0	warning		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1577	3	机密	3	oa_official_doc_secret_level	0	success		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1578	4	绝密	4	oa_official_doc_secret_level	0	danger		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1579	0	普通	0	oa_official_doc_urgency_level	0	info		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1580	1	急件	1	oa_official_doc_urgency_level	0	primary		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1581	2	特急	2	oa_official_doc_urgency_level	0	warning		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1582	0	主动公开	0	oa_official_doc_public_category	0	info		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1583	1	依申请公开	1	oa_official_doc_public_category	0	primary		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1584	2	不予公开	2	oa_official_doc_public_category	0	warning		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1585	0	单线	0	oa_official_doc_separator_type	0	info		\N	1	2026-09-13 21:57:29	1	2026-09-13 22:50:16	0
1586	0	待签收	0	oa_official_doc_handle_status	0	info		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1587	1	已签收	1	oa_official_doc_handle_status	0	primary		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1588	2	办理中	2	oa_official_doc_handle_status	0	warning		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1589	3	已办结	3	oa_official_doc_handle_status	0	success		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1590	0	主送（需办理）	0	oa_official_doc_receive_type	0	info		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1591	1	抄送（仅知会）	1	oa_official_doc_receive_type	0	primary		\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
1592	1	双线	1	oa_official_doc_separator_type	0	info		\N	1	2026-09-13 22:50:16	1	2026-09-13 22:50:16	0
1593	1	正常	1	oa_apply_urgency	0	primary		\N	1	2026-09-16 11:55:44	1	2026-09-16 11:55:44	0
1594	2	重要	2	oa_apply_urgency	0	primary		\N	1	2026-09-16 11:55:44	1	2026-09-16 11:55:44	0
1595	3	紧急	3	oa_apply_urgency	0	primary		\N	1	2026-09-16 11:55:44	1	2026-09-16 11:55:44	0
1596	1	工作日	1	oa_overtime_type	0	primary		\N	1	2026-09-16 11:55:44	1	2026-09-16 11:55:44	0
1597	2	休息日	2	oa_overtime_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1598	3	节假日	3	oa_overtime_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1599	4	其他	4	oa_overtime_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1600	1	年假	1	oa_leave_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1601	2	事假	2	oa_leave_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1602	3	病假	3	oa_leave_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1603	4	婚假	4	oa_leave_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1604	5	产假及哺乳假	5	oa_leave_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1605	6	陪产假	6	oa_leave_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1606	7	丧假	7	oa_leave_type	0	primary		\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
1607	0	全部	0	oa_file_category	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1608	1	图片	1	oa_file_category	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1609	2	文档	2	oa_file_category	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1610	3	视频	3	oa_file_category	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1611	4	音频	4	oa_file_category	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1612	5	压缩包	5	oa_file_category	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1613	6	其他	6	oa_file_category	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1614	1	查看	1	oa_file_permission_level	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1615	2	下载	2	oa_file_permission_level	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1616	3	编辑	3	oa_file_permission_level	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1617	4	管理	4	oa_file_permission_level	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1621	1	用户	1	oa_file_subject_type	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1622	2	部门	2	oa_file_subject_type	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1624	0	未生效	0	oa_vehicle_return_status	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1625	1	待还车	1	oa_vehicle_return_status	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1626	2	还车中	2	oa_vehicle_return_status	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1627	3	已还车	3	oa_vehicle_return_status	0	primary		\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0
1631	1	银行卡	1	oa_reimbursement_payment_method	0				1	2026-09-16 22:47:14	1	2026-09-16 22:47:14	0
1632	2	现金	2	oa_reimbursement_payment_method	0				1	2026-09-16 22:47:14	1	2026-09-16 22:47:14	0
1633	3	其他	3	oa_reimbursement_payment_method	0				1	2026-09-16 22:47:14	1	2026-09-16 22:47:14	0
1634	6	电器	7	oa_supply_category	0	primary		\N	1	2026-09-18 00:59:24	1	2026-09-18 00:59:24	0
\.


--
-- Data for Name: system_dict_type; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) FROM stdin;
1	用户性别	system_user_sex	0	\N	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0	\N
2	参数类型	infra_config_type	0	\N	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0	\N
3	通知类型	system_notice_type	0	\N	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0	\N
4	操作类型	infra_operate_type	0	\N	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0	\N
5	系统状态	common_status	0	\N	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0	\N
6	Boolean 是否类型	infra_boolean_string	0	boolean 转是否		2021-01-19 03:20:08		2026-08-14 01:49:42	0	\N
7	登陆结果	system_login_result	0	登陆结果		2021-01-18 06:17:11		2026-08-14 01:49:42	0	\N
8	代码生成模板类型	infra_codegen_template_type	0	\N		2021-02-05 07:08:06	1	2026-08-14 01:49:42	0	\N
9	定时任务状态	infra_job_status	0	\N		2021-02-07 07:44:16		2026-08-14 01:49:42	0	\N
10	定时任务日志状态	infra_job_log_status	0	\N		2021-02-08 10:03:51		2026-08-14 01:49:42	0	\N
11	用户类型	user_type	0	\N		2021-02-26 00:15:51		2026-08-14 01:49:42	0	\N
12	API 异常数据的处理状态	infra_api_error_log_process_status	0	\N		2021-02-26 07:07:01		2026-08-14 01:49:42	0	\N
13	短信渠道编码	system_sms_channel_code	0	\N	1	2021-04-05 01:04:50	1	2026-08-14 01:49:42	0	\N
14	短信模板的类型	system_sms_template_type	0	\N	1	2021-04-05 21:50:43	1	2026-08-14 01:49:42	0	\N
15	短信发送状态	system_sms_send_status	0	\N	1	2021-04-11 20:18:03	1	2026-08-14 01:49:42	0	\N
16	短信接收状态	system_sms_receive_status	0	\N	1	2021-04-11 20:27:14	1	2026-08-14 01:49:42	0	\N
17	登陆日志的类型	system_login_type	0	登陆日志的类型	1	2021-10-06 00:50:46	1	2026-08-14 01:49:42	0	\N
18	OA 请假类型	bpm_oa_leave_type	0	\N	1	2021-09-21 22:34:33	1	2026-08-14 01:49:42	0	\N
19	支付渠道编码类型	pay_channel_code	0	支付渠道的编码	1	2021-12-03 10:35:08	1	2026-08-14 01:49:42	0	\N
20	支付回调状态	pay_notify_status	0	支付回调状态（包括退款回调）	1	2021-12-03 10:53:29	1	2026-08-14 01:49:42	0	\N
21	支付订单状态	pay_order_status	0	支付订单状态	1	2021-12-03 11:17:50	1	2026-08-14 01:49:42	0	\N
22	退款订单状态	pay_refund_status	0	退款订单状态	1	2021-12-10 16:42:50	1	2026-08-14 01:49:42	0	\N
23	流程实例的状态	bpm_process_instance_status	0	流程实例的状态	1	2022-01-07 23:46:42	1	2026-08-14 01:49:42	0	\N
24	流程实例的结果	bpm_task_status	0	流程实例的结果	1	2022-01-07 23:48:10	1	2026-08-14 01:49:42	0	\N
25	流程的表单类型	bpm_model_form_type	0	流程的表单类型	103	2022-01-11 23:50:45	103	2026-08-14 01:49:42	0	\N
26	任务分配规则的类型	bpm_task_candidate_strategy	0	BPM 任务的候选人的策略	103	2022-01-12 23:21:04	103	2026-08-14 01:49:42	0	\N
27	代码生成的场景枚举	infra_codegen_scene	0	代码生成的场景枚举	1	2022-02-02 13:14:45	1	2026-08-14 01:49:42	0	\N
28	角色类型	system_role_type	0	角色类型	1	2022-02-16 13:01:46	1	2026-08-14 01:49:42	0	\N
29	文件存储器	infra_file_storage	0	文件存储器	1	2022-03-15 00:24:38	1	2026-08-14 01:49:42	0	\N
30	OAuth 2.0 授权类型	system_oauth2_grant_type	0	OAuth 2.0 授权类型（模式）	1	2022-05-12 00:20:52	1	2026-08-14 01:49:42	0	\N
31	商品 SPU 状态	product_spu_status	0	商品 SPU 状态	1	2022-10-24 21:19:04	1	2026-08-14 01:49:42	0	\N
32	优惠类型	promotion_discount_type	0	优惠类型	1	2022-11-01 12:46:06	1	2026-08-14 01:49:42	0	\N
33	优惠劵模板的有限期类型	promotion_coupon_template_validity_type	0	优惠劵模板的有限期类型	1	2022-11-02 00:06:20	1	2026-08-14 01:49:42	0	\N
34	营销的商品范围	promotion_product_scope	0	营销的商品范围	1	2022-11-02 00:28:01	1	2026-08-14 01:49:42	0	\N
35	优惠劵的状态	promotion_coupon_status	0	优惠劵的状态	1	2022-11-04 00:14:49	1	2026-08-14 01:49:42	0	\N
36	优惠劵的领取方式	promotion_coupon_take_type	0	优惠劵的领取方式	1	2022-11-04 19:12:27	1	2026-08-14 01:49:42	0	\N
37	促销活动的状态	promotion_activity_status	0	促销活动的状态	1	2022-11-04 22:54:23	1	2026-08-14 01:49:42	0	\N
38	营销的条件类型	promotion_condition_type	0	营销的条件类型	1	2022-11-04 22:59:23	1	2026-08-14 01:49:42	0	\N
39	交易售后状态	trade_after_sale_status	0	交易售后状态	1	2022-11-19 20:52:56	1	2026-08-14 01:49:42	0	\N
40	交易售后的类型	trade_after_sale_type	0	交易售后的类型	1	2022-11-19 21:04:09	1	2026-08-14 01:49:42	0	\N
41	交易售后的方式	trade_after_sale_way	0	交易售后的方式	1	2022-11-19 21:39:04	1	2026-08-14 01:49:42	0	\N
42	终端	terminal	0	终端	1	2022-12-10 10:50:50	1	2026-08-14 01:49:42	0	\N
43	交易订单的类型	trade_order_type	0	交易订单的类型	1	2022-12-10 16:33:54	1	2026-08-14 01:49:42	0	\N
44	交易订单的状态	trade_order_status	0	交易订单的状态	1	2022-12-10 16:48:44	1	2026-08-14 01:49:42	0	\N
45	交易订单项的售后状态	trade_order_item_after_sale_status	0	交易订单项的售后状态	1	2022-12-10 20:58:08	1	2026-08-14 01:49:42	0	\N
46	公众号自动回复的请求关键字匹配模式	mp_auto_reply_request_match	0	公众号自动回复的请求关键字匹配模式	1	2023-01-16 23:29:56	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
47	公众号的消息类型	mp_message_type	0	公众号的消息类型	1	2023-01-17 22:17:09	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
48	邮件发送状态	system_mail_send_status	0	邮件发送状态	1	2023-01-26 09:53:13	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
49	站内信模版的类型	system_notify_template_type	0	站内信模版的类型	1	2023-01-28 10:35:10	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
50	代码生成的前端类型	infra_codegen_front_type	0		1	2023-04-12 23:57:52	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
51	快递计费方式	trade_delivery_express_charge_mode	0	用于商城交易模块配送管理	1	2023-05-21 22:45:03	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
52	积分业务类型	member_point_biz_type	0		1	2023-06-10 12:15:00	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
53	支付通知类型	pay_notify_type	0	\N	1	2023-07-20 12:23:03	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
54	会员经验业务类型	member_experience_biz_type	0	\N		2023-08-22 12:41:01		2026-08-14 01:49:42	0	\N
55	交易配送类型	trade_delivery_type	0		1	2023-08-23 00:03:14	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
56	分佣模式	brokerage_enabled_condition	0	\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0	\N
57	分销关系绑定模式	brokerage_bind_mode	0	\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0	\N
58	佣金提现类型	brokerage_withdraw_type	0	\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0	\N
59	佣金记录业务类型	brokerage_record_biz_type	0	\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0	\N
60	佣金记录状态	brokerage_record_status	0	\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0	\N
61	佣金提现状态	brokerage_withdraw_status	0	\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0	\N
62	佣金提现银行	brokerage_bank_name	0	\N		2023-09-28 02:46:05		2026-08-14 01:49:42	0	\N
63	砍价记录的状态	promotion_bargain_record_status	0		1	2023-10-05 10:41:08	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
64	拼团记录的状态	promotion_combination_record_status	0		1	2023-10-08 07:24:25	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
65	回款-回款方式	crm_receivable_return_type	0	回款-回款方式	1	2023-10-18 21:54:10	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
66	CRM 客户行业	crm_customer_industry	0	CRM 客户所属行业	1	2023-10-28 22:57:07	1	2026-08-14 01:49:42	0	\N
67	客户等级	crm_customer_level	0	CRM 客户等级	1	2023-10-28 22:59:12	1	2026-08-14 01:49:42	0	\N
68	客户来源	crm_customer_source	0	CRM 客户来源	1	2023-10-28 23:00:34	1	2026-08-14 01:49:42	0	\N
69	Banner 位置	promotion_banner_position	0		1	2023-10-08 07:24:25	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
70	社交类型	system_social_type	0		1	2023-11-04 13:03:54	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
71	产品状态	crm_product_status	0		1	2023-10-30 21:47:59	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
72	CRM 数据权限的级别	crm_permission_level	0		1	2023-11-30 09:51:59	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
73	CRM 审批状态	crm_audit_status	0		1	2023-11-30 18:56:23	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
74	CRM 产品单位	crm_product_unit	0		1	2023-12-05 23:01:51	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
75	CRM 跟进方式	crm_follow_up_type	0		1	2024-01-15 20:48:05	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
76	转账订单状态	pay_transfer_status	0		1	2023-10-28 16:18:32	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
77	ERP 库存明细的业务类型	erp_stock_record_biz_type	0	ERP 库存明细的业务类型	1	2024-02-05 18:07:02	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
78	ERP 审批状态	erp_audit_status	0		1	2024-02-06 00:00:07	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
79	BPM 监听器类型	bpm_process_listener_type	0		1	2024-03-23 12:52:24	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
80	BPM 监听器值类型	bpm_process_listener_value_type	0		1	2024-03-23 13:00:31	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
81	时间间隔	date_interval	0		1	2024-03-29 22:50:09	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
82	CRM 商机结束状态类型	crm_business_end_status_type	0		1	2024-04-13 23:23:00	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
83	AI 模型平台	ai_platform	0		1	2024-05-09 22:27:38	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
84	AI 绘画状态	ai_image_status	0		1	2024-06-26 20:51:23	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
85	AI 音乐状态	ai_music_status	0		1	2024-06-27 22:45:07	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
86	AI 音乐生成模式	ai_generate_mode	0		1	2024-06-27 22:46:21	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
87	写作语气	ai_write_tone	0		1	2024-07-07 15:19:02	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
88	写作语言	ai_write_language	0		1	2024-07-07 15:18:52	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
89	写作长度	ai_write_length	0		1	2024-07-07 15:18:41	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
90	写作格式	ai_write_format	0		1	2024-07-07 15:14:34	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
91	AI 写作类型	ai_write_type	0		1	2024-07-10 21:25:29	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
92	BPM 流程模型类型	bpm_model_type	0		1	2024-08-26 15:21:43	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
93	AI 模型类型	ai_model_type	0		1	2025-03-03 12:24:07	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
94	IoT 产品设备类型	iot_product_device_type	0		1	2024-08-10 11:54:30	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
95	IoT 产品状态	iot_product_status	0		1	2024-08-10 12:06:09	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
96	IoT 联网方式	iot_net_type	0		1	2024-09-06 22:04:13	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
97	IoT 设备状态	iot_device_state	0		1	2024-09-21 08:12:55	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
98	IoT 物模型功能类型	iot_thing_model_type	0		1	2024-09-29 20:02:36	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
100	IoT 物模型单位	iot_thing_model_unit	0		1	2024-12-25 17:36:46	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
101	IoT 数据流转目的的类型枚举	iot_data_sink_type_enum	0		1	2025-03-09 12:39:36	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
102	IoT 场景流转的触发类型枚举	iot_rule_scene_trigger_type_enum	0		1	2025-03-20 14:59:44	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
103	IoT 设备消息类型枚举	iot_device_message_type_enum	0		1	2025-03-20 15:01:15	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
104	IoT 规则场景的触发类型枚举	iot_rule_scene_action_type_enum	0		1	2025-03-28 15:26:54	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
105	MES 物料消耗记录状态	mes_wm_item_consume_status	0	MES 物料消耗记录状态	1	2026-03-19 15:06:23	1	2026-08-14 01:49:42	0	\N
106	IoT 告警级别	iot_alert_level	0		1	2025-06-27 20:30:57	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
107	IoT 告警	iot_alert_receive_type	0		1	2025-06-27 22:49:19	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
108	IoT 固件设备范围	iot_ota_task_device_scope	0		1	2025-07-02 09:42:49	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
109	IoT 固件升级任务状态	iot_ota_task_status	0		1	2025-07-02 09:43:43	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
110	IoT 固件升级记录状态	iot_ota_task_record_status	0		1	2025-07-02 09:45:02	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
111	AI MCP 客户端名字	ai_mcp_client_name	0		1	2025-08-28 13:57:40	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
112	IoT 协议类型	iot_protocol_type	0	IoT 设备接入协议类型	1	2026-02-04 00:31:33	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
113	IoT 序列化类型	iot_serialize_type	0	IoT 设备消息序列化类型	1	2026-02-04 00:33:16	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
114	IoT Modbus 工作模式	iot_modbus_mode	0	Modbus 设备数据采集模式	1	2025-06-12 22:55:46	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
115	IoT Modbus 帧格式	iot_modbus_frame_format	0	Modbus 数据帧协议格式	1	2025-06-12 22:55:46	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
116	MES 客户类型	mes_client_type	0		1	2026-02-15 14:38:25	1	2026-08-14 01:49:42	0	\N
117	MES 供应商级别	mes_vendor_level	0		1	2026-02-15 15:59:15	1	2026-08-14 01:49:42	0	\N
118	MES 假期类型	mes_cal_holiday_type	0	MES 日历排班 - 假期类型（HOLIDAY=假期，WORKDAY=工作日）	1	2026-02-16 07:35:58	1	2026-08-14 01:49:42	0	\N
119	MES 工具状态	mes_tm_tool_status	0	MES 工具管理 - 工具状态（1=在库，2=领用中，3=维修中，4=报废）	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0	\N
120	MES 保养维护类型	mes_tm_mainten_type	0	MES 工具管理 - 保养维护类型（1=定期维护，2=按使用次数维护）	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0	\N
121	MES 设备状态	mes_dv_machinery_status	0	MES 设备管理 - 设备状态（1=运行中，2=停机，3=故障）	1	2026-02-17 01:00:06	1	2026-08-14 01:49:42	0	\N
122	MES 检测项类型	mes_indicator_type	0		1	2026-02-17 02:16:22	1	2026-08-14 01:49:42	0	\N
123	MES 缺陷等级	mes_defect_level	0		1	2026-02-17 02:16:22	1	2026-08-14 01:49:42	0	\N
124	MES 轮班方式	mes_cal_shift_type	0	MES 日历排班 - 轮班方式	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0	\N
125	MES 倒班方式	mes_cal_shift_method	0	MES 日历排班 - 倒班方式	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0	\N
126	MES 班组类型	mes_cal_calendar_type	0	MES 日历排班 - 班组类型	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0	\N
127	MES 排班计划状态	mes_cal_plan_status	0	MES 日历排班 - 排班计划状态	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0	\N
128	MES 检测种类	mes_qc_type	0	IQC/IPQC/OQC/RQC	1	2026-02-17 08:34:40	1	2026-08-14 01:49:42	0	\N
129	MES 生产工单状态	mes_pro_work_order_status	0	MES 生产管理 - 工单状态（0=草稿，1=已确认，2=已完成，3=已取消）	1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0	\N
130	MES 工单来源类型	mes_pro_work_order_source_type	0	MES 生产管理 - 工单来源类型（1=客户订单，2=库存备货）	1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0	\N
131	MES 工单类型	mes_pro_work_order_type	0	MES 生产管理 - 工单类型（1=自行生产，2=代工，3=采购）	1	2026-02-17 11:43:47	1	2026-08-14 01:49:42	0	\N
132	MES 工序关系类型	mes_pro_link_type	0	工艺路线中工序之间的关系类型	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0	\N
133	MES 时间单位	mes_time_unit_type	0	生产时间的计量单位	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0	\N
134	MES 生产任务状态	mes_pro_task_status	0	MES 生产管理 - 任务状态（0=草稿，4=已完成，5=已取消）	1	2026-02-19 15:25:27	1	2026-08-14 01:49:42	0	\N
135	MES 点检保养项目类型	mes_dv_subject_type	0	MES 设备管理 - 点检保养项目类型（1=设备点检，2=设备保养）	1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0	\N
136	MES 保养记录状态	mes_mainten_record_status	0	\N	admin	2026-02-20 02:59:55	admin	2026-08-14 01:49:42	0	\N
137	MES 保养结果	mes_mainten_status	0	\N	admin	2026-02-20 02:59:55	admin	2026-08-14 01:49:42	0	\N
138	MES 点检保养周期类型	mes_dv_cycle_type	0	MES 设备管理 - 点检保养周期类型（1=天，2=周，3=月，4=年）	1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0	\N
139	MES 点检保养方案状态	mes_dv_check_plan_status	0	MES 设备管理 - 点检保养方案状态（0=草稿，1=已启用）	1	2026-02-20 07:11:43	1	2026-08-14 01:49:42	0	\N
140	MES 点检记录状态	mes_dv_check_record_status	0	\N	admin	2026-02-20 09:46:19	admin	2026-08-14 01:49:42	0	\N
141	MES 点检结果	mes_dv_check_result	0	\N	admin	2026-02-20 09:46:19	admin	2026-08-14 01:49:42	0	\N
142	MES 维修工单状态	mes_dv_repair_status	0	MES 设备管理 - 维修工单状态（10=待维修，20=维修中，30=已完成，40=已验收）	1	2026-02-20 10:56:24	1	2026-08-14 01:49:42	0	\N
143	MES 维修结果	mes_dv_repair_result	0	MES 设备管理 - 维修结果（1=修复成功，2=报废）	1	2026-02-20 10:56:24	1	2026-08-14 01:49:42	0	\N
144	MES 检测结果	mes_qc_check_result	0	来料检验的最终结果判定	1	2026-02-20 11:23:35	1	2026-08-14 01:49:42	0	\N
145	MES 来源单据类型	mes_qc_source_doc_type	0	IQC 来料检验的来源单据类型	1	2026-02-20 11:23:35	1	2026-08-14 01:49:42	0	\N
146	MES 安灯处置状态	mes_pro_andon_status	0	MES 生产管理 - 安灯处置状态（0=未处置，1=已处置）	1	2026-02-21 00:08:38	1	2026-08-14 01:49:42	0	\N
147	MES 安灯级别	mes_pro_andon_level	0	MES 生产管理 - 安灯级别（1=一级，2=二级，3=三级）	1	2026-02-21 00:08:38	1	2026-08-14 01:49:42	0	\N
148	MES 生产报工状态	mes_pro_feedback_status	0	MES 生产管理 - 报工状态（0=草稿，1=审批中，2=待检验，3=已完成，4=已取消）	1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0	\N
149	MES 生产报工类型	mes_pro_feedback_type	0	MES 生产管理 - 报工类型（1=自行报工，2=统一报工）	1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0	\N
150	MES 生产报工途径	mes_pro_feedback_channel	0	MES 生产管理 - 报工途径（PC/APP/PDA）	1	2026-02-21 00:50:32	1	2026-08-14 01:49:42	0	\N
151	MES 质检值类型	mes_qc_result_type	0	检验结果明细的值类型：浮点/整数/文本/字典/文件	1	2026-02-21 13:37:17	1	2026-08-14 01:49:42	0	\N
152	MES 退货检验类型	mes_rqc_type	0	MES 退货检验类型	1	2026-02-22 06:43:18	1	2026-08-14 01:49:42	0	\N
153	MES IPQC 检验类型	mes_ipqc_type	0	IPQC 过程检验的检验类型	1	2026-02-22 07:01:04	1	2026-08-14 01:49:42	0	\N
154	MES 到货通知单状态	mes_wm_arrival_notice_status	0	MES 到货通知单状态	1	2026-02-22 14:53:18	1	2026-08-14 01:49:42	0	\N
155	MES 采购入库单状态	mes_wm_item_receipt_status	0	MES 采购入库单状态	1	2026-02-22 14:54:05	1	2026-08-14 01:49:42	0	\N
156	MES 单据状态	mes_order_status	0		1	2026-02-23 21:16:03	1	2026-08-14 01:49:42	0	\N
157	MES 领料出库单状态	mes_wm_product_issue_status	0	MES 领料出库单状态	1	2026-02-26 16:39:44	1	2026-08-14 01:49:42	0	\N
158	MES 生产退料单状态	mes_wm_return_issue_status	0	MES 生产退料单状态	1	2026-02-28 14:11:09	1	2026-08-14 01:49:42	0	\N
159	MES 生产退料类型	mes_wm_return_issue_type	0	MES 生产退料类型	1	2026-02-28 14:11:09	1	2026-08-14 01:49:42	0	\N
160	MES 质量状态	mes_wm_quality_status	0	MES 质量状态（待检/合格/不合格）	1	2026-02-28 15:00:53	1	2026-08-14 01:49:42	0	\N
161	MES 产品入库单状态	mes_wm_product_receipt_status	0	MES 产品入库单状态	1	2026-03-01 06:03:04	1	2026-08-14 01:49:42	0	\N
162	MES 销售出库单状态	mes_wm_product_sales_status	0	MES 销售出库单状态	1	2026-03-02 08:55:11	1	2026-08-14 01:49:42	0	\N
165	MES 杂项入库类型	mes_wm_misc_receipt_type	0	杂项入库类型	1	2026-03-03 07:18:12	1	2026-08-14 01:49:42	0	\N
166	MES 杂项入库状态	mes_wm_misc_receipt_status	0	杂项入库状态	1	2026-03-03 07:18:12	1	2026-08-14 01:49:42	0	\N
167	MES 杂项出库类型	mes_wm_misc_issue_type	0	MES 杂项出库类型	1	2026-03-03 07:34:33	1	2026-08-14 01:49:42	0	\N
168	MES 外协入库单状态	mes_wm_outsource_receipt_status	0	MES 外协入库单状态	1	2026-03-03 14:03:20	1	2026-08-14 01:49:42	0	\N
169	MES 外协发料单状态	mes_wm_outsource_issue_status	0	MES 外协发料单状态	1	2026-03-03 16:30:56	1	2026-08-14 01:49:42	0	\N
170	MES 编码规则分段类型	mes_md_auto_code_part_type	0	MES 编码规则分段类型	1	2026-03-04 14:45:46	1	2026-08-14 01:49:42	0	\N
171	MES 编码规则补齐方式	mes_md_auto_code_padded_method	0	MES 编码规则补齐方式	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0	\N
172	MES 编码规则循环方式	mes_md_auto_code_cycle_method	0	MES 编码规则循环方式	1	2026-03-04 14:46:22	1	2026-08-14 01:49:42	0	\N
173	MES 条码格式	mes_wm_barcode_format	0	MES 条码格式	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0	\N
174	MES 条码业务类型	mes_wm_barcode_biz_type	0	MES 条码业务类型	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0	\N
177	MES 装箱单状态	mes_wm_package_status	0	MES 装箱单状态	1	2026-03-08 02:05:46	1	2026-08-14 01:49:42	0	\N
178	MES 调拨单状态	mes_wm_transfer_status	0	MES 调拨单状态	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0	\N
179	MES 调拨类型	mes_wm_transfer_type	0	MES 调拨类型	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0	\N
180	MES 盘点类型	mes_wm_stock_taking_type	0	MES 盘点类型	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0	\N
181	MES 盘点方案参数类型	mes_wm_stock_taking_plan_param_type	0	MES 盘点方案参数类型	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0	\N
182	MES 盘点任务状态	mes_wm_stock_taking_task_status	0	MES 盘点任务状态	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0	\N
183	MES 盘点任务行状态	mes_wm_stock_taking_task_line_status	0	MES 盘点任务行状态	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0	\N
184	MES 物料产品标识	mes_md_item_or_product	0	物料分类：物料(ITEM) / 产品(PRODUCT)	1	2026-03-15 01:55:06	1	2026-08-14 01:49:42	0	\N
185	MES 供应商退货单状态	mes_wm_return_vendor_status	0	采购退货单状态		2026-03-29 13:49:57		2026-08-14 01:49:42	0	\N
186	MES 发货通知单状态	mes_wm_sales_notice_status	0	MES 发货通知单状态	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0	\N
187	MES 杂项出库单状态	mes_wm_misc_issue_status	0	杂项出库单状态	1	2026-03-30 15:00:18	1	2026-08-14 01:49:42	0	\N
188	MES 销售退货单状态	mes_wm_return_sales_status	0	MES 销售退货单状态枚举	1	2026-04-03 17:20:25	1	2026-08-14 01:49:42	0	\N
189	MES 上下工状态类型	mes_pro_work_record_type	0	MES 上下工状态类型	1	2026-04-05 14:07:27	1	2026-08-14 01:49:42	0	\N
190	MES 生产入库单状态	mes_wm_product_produce_status	0	MES 生产入库单状态	1	2026-04-05 15:53:46	1	2026-08-14 01:49:42	0	1970-01-01 00:00:00
191	IM 内容类型	im_content_type	0	对应 ImContentTypeEnum	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0	\N
192	IM 消息回执状态	im_message_receipt_status	0	对应 ImMessageReceiptStatusEnum	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0	\N
193	IM 好友状态	im_friend_status	0	0=正常 / 1=已删除	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0	\N
194	IM 群状态	im_group_status	0	0=正常 / 1=已解散	admin	2026-04-30 11:35:07	admin	2026-08-14 01:49:42	0	\N
195	IM 消息状态	im_message_status	0	对应 ImMessageStatusEnum；0=正常 / 2=已撤回（私聊 / 群聊共用）	admin	2026-04-30 15:14:36	admin	2026-08-14 01:49:42	0	\N
196	IM 群成员角色	im_group_member_role	0	\N	1	2026-05-02 02:14:12	1	2026-08-14 01:49:42	0	\N
197	IM 好友添加来源	im_friend_add_source	0	\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0	\N
198	IM 好友申请处理结果	im_friend_request_handle_result	0	\N	1	2026-05-04 02:43:41	1	2026-08-14 01:49:42	0	\N
199	IM 加群来源	im_group_add_source	0	\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0	\N
200	IM 加群申请处理结果	im_group_request_handle_result	0	\N		2026-05-06 09:26:36		2026-08-14 01:49:42	0	\N
201	往来企业类型	merchant_type	0	WMS 往来企业类型	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0	\N
202	WMS 单据类型	wms_order_type	0	WMS 单据类型	1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0	\N
203	WMS 单据状态	wms_order_status	0	WMS 单据状态	1	2026-05-12 13:40:29	1	2026-08-14 01:49:42	0	\N
204	入库单类型	wms_receipt_order_type	0	WMS 入库单类型	1	2026-05-11 11:21:49	1	2026-08-14 01:49:42	0	\N
205	出库单类型	wms_shipment_order_type	0	WMS 出库单类型	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0	\N
206	IM 通话媒体类型	im_rtc_call_media_type	0	\N	admin	2026-05-16 11:34:50	admin	2026-08-14 01:49:42	0	\N
207	IM 通话会话类型	im_rtc_call_conversation_type	0	1=私聊；2=群聊	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0	\N
208	IM 通话状态	im_rtc_call_status	0	10=创建；20=进行中；30=已结束	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0	\N
209	IM 通话结束原因	im_rtc_call_end_reason	0	1=通话结束；2=已拒绝；3=已取消；4=无人接听；5=对方正忙；9=通话异常	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0	\N
210	IM 通话参与角色	im_rtc_participant_role	0	1=发起人；2=被邀请者；3=主动加入者	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0	\N
211	IM 通话参与状态	im_rtc_participant_status	0	10=邀请中；20=已加入；30=已拒绝；40=未应答；50=已离开	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0	\N
212	IM 频道素材内容类型	im_channel_material_type	0	1=站内富文本 / 2=外链	1	2026-05-19 14:09:25	1	2026-08-14 01:49:42	0	\N
213	流程评论类型	bpm_comment_type	0	Flowable 评论类型	1	2026-07-02 01:29:09	1	2026-08-14 01:49:42	0	\N
214	HRM 员工入职状态	hrm_employee_entry_status	0	1 在职，2 待入职，3 待离职，4 离职	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
215	HRM 员工状态	hrm_employee_status	0	Wukong 员工 status 字段	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
216	HRM 聘用形式	hrm_employee_type	0	1 正式，2 非正式	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
217	HRM 员工最高学历	hrm_employee_education	0	Wukong 员工 highest_education 字段	admin	2026-07-18 10:04:42	admin	2026-08-14 01:49:42	0	\N
218	HRM 招聘职位状态	hrm_recruit_post_status	0	0 停止招聘，1 招聘中	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
219	HRM 招聘工作性质	hrm_recruit_job_nature	0	1 全职，2 实习，3 兼职	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
220	HRM 招聘工作经验	hrm_recruit_work_time	0	Wukong recruit work_time	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
221	HRM 招聘职位学历要求	hrm_recruit_post_education	0	Wukong recruit education_require	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
222	HRM 招聘薪资单位	hrm_recruit_salary_unit	0	1 元/年，2 元/月	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
223	HRM 招聘紧急程度	hrm_recruit_emergency_level	0	1 紧急，2 一般	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
224	HRM 招聘候选人状态	hrm_recruit_candidate_status	0	Wukong candidate status	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
225	HRM 招聘候选人学历	hrm_recruit_candidate_education	0	Wukong candidate education	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
226	HRM 招聘面试方式	hrm_recruit_interview_type	0	1 现场，2 电话，3 视频	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
227	HRM 招聘面试结果	hrm_recruit_interview_result	0	1 未完成，2 通过，3 未通过，4 取消	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
228	HRM 打卡类型	hrm_attendance_clock_type	0	1 上班，2 下班	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
229	HRM 打卡来源	hrm_attendance_clock_source	0	1 手机，2 手工，3 自动	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
230	HRM 打卡状态	hrm_attendance_clock_status	0	Wukong attendance clock_status	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
231	HRM 考勤节假日类型	hrm_attendance_holiday_type	0	1 上班，2 休息	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
232	HRM 考勤是否	hrm_attendance_yes_no	0	0 否，1 是	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
233	HRM 请假类型	hrm_attendance_leave_type	0	请假记录筛选与展示	admin	2026-07-23 14:40:42	admin	2026-08-14 01:49:42	0	\N
234	HRM 迟到早退扣款方式	hrm_attendance_late_early_deduct_method	0	考勤组迟到早退扣款方式	admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0	\N
235	HRM 旷工扣款方式	hrm_attendance_absenteeism_deduct_method	0	考勤组旷工扣款方式	admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0	\N
236	HRM 缺卡扣款方式	hrm_attendance_misscard_deduct_method	0	考勤组缺卡扣款方式	admin	2026-07-24 15:02:58	admin	2026-08-14 01:49:42	0	\N
237	HRM 薪资调整原因	hrm_salary_change_reason	0	定薪/调薪原因	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
238	HRM 薪资档案状态	hrm_salary_change_type	0	0 未定薪，1 已定薪，2 已调薪	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
239	HRM 薪资调整记录状态	hrm_salary_change_record_status	0	0 待生效，1 生效，2 已取消	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
240	HRM 工资表状态	hrm_salary_month_status	0	5 待核算，11 已核算，10 历史	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
241	HRM 薪资计税类型	hrm_salary_tax_type	0	计税规则类型	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
242	HRM 薪资项加减类型	hrm_salary_option_plus_type	0	0 减项，1 加项，2 计算项	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
243	HRM 工资条阅读状态	hrm_salary_slip_read_status	0	0 未读，1 已读	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
244	HRM 薪资是否	hrm_salary_yes_no	0	0 否，1 是	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
245	HRM 社保方案类型	hrm_insurance_scheme_type	0	1 比例，2 金额	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
246	HRM 社保项目类型	hrm_insurance_project_type	0	社保/公积金项目类型	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
247	HRM 社保表状态	hrm_insurance_month_status	0	0 未归档，1 已归档	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
248	HRM 参保状态	hrm_insurance_emp_status	0	0 停保，1 正常	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
249	HRM 社保是否	hrm_insurance_yes_no	0	0 否，1 是	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
250	HRM 绩效计划状态	hrm_performance_plan_status	0	1 草稿，2 未开始，3 进行中，4 已归档，5 终止	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
251	HRM 绩效阶段状态	hrm_performance_stage_status	0	悟空绩效阶段状态	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
252	HRM 绩效申诉状态	hrm_performance_appeal_status	0	0 无，1 待处理，2 通过，3 驳回，4 已取消	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
253	HRM 绩效计分方式	hrm_performance_score_calculation	0	1 加权计算	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
254	HRM 绩效上限类型	hrm_performance_upper_limit_type	0	0 不限制，1 固定分	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
255	HRM 绩效是否	hrm_performance_yes_no	0	0 否，1 是	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0	\N
256	HRM 绩效考核阶段处理状态	hrm_performance_assessment_stage_status	0	0 未处理，1 已处理，2 待处理，3 已驳回，4 处理中，5 已申诉	admin	2026-07-30 08:36:21	admin	2026-08-14 01:49:42	0	\N
257	FMS 账套用户权限级别	fms_account_user_level	0		1	2026-08-06 21:49:33	1	2026-08-14 01:49:42	0	\N
258	FMS 科目类别	fms_subject_category	0		1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0	\N
259	FMS 借贷方向	fms_debit_credit_direction	0		1	2026-08-07 10:04:25	1	2026-08-14 01:49:42	0	\N
260	FMS 财务指标取数报表类型	fms_finance_indicator_type	0		1	2026-08-12 22:44:06	1	2026-08-14 01:49:42	0	\N
261	FMS 科目类型	fms_subject_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
262	FMS 辅助核算类别	fms_auxiliary_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
263	FMS 凭证状态	fms_voucher_status	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
264	FMS 凭证整理方式	fms_voucher_tidy_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
265	FMS 报表公式取数规则	fms_formula_rule	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
266	FMS 财务报表类型	fms_report_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
267	FMS 财务报表期间类型	fms_report_period_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
268	FMS 账簿余额方向模式	fms_ledger_balance_mode	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
269	FMS 会计制度	fms_accounting_standard	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
270	FMS 结账方案类型	fms_closing_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
271	FMS 结账取数期间	fms_closing_time_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
272	FMS 结账凭证类型	fms_closing_voucher_type	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
273	FMS 结账模板分类	fms_closing_template_category	0		1	2026-08-14 01:43:15	1	2026-08-15 17:37:50	0	\N
274	CMS 文章状态	cms_article_status	0	CMS 文章状态（对齐后端 CmsArticleStatusEnum）	1	2026-08-15 09:43:09	1	2026-08-15 10:07:34	0	\N
275	CMS 编辑器类型	cms_editor_type	0	CMS 编辑器类型（对齐后端 CmsEditorTypeEnum）	1	2026-08-15 21:33:04	1	2026-08-15 21:33:04	0	\N
276	PMS 知识文档类型	pms_knowledge_document_type	0	PMS 知识文档类型	1	2026-08-23 17:41:22	1	2026-08-23 17:41:22	0	\N
277	PMS 知识对象类型	pms_knowledge_object_type	0	PMS 知识对象类型	1	2026-08-25 12:17:24	1	2026-08-25 12:17:24	0	\N
278	PMS 工作项优先级	pms_work_item_priority	0	PMS 工作项优先级	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0	\N
279	PMS 工作项缺陷类型	pms_work_item_defect_type	0	PMS 工作项缺陷类型	1	2026-08-29 17:15:11	1	2026-08-29 17:15:11	0	\N
280	CMS 布尔值	cms_boolean	0	CMS 布尔值（true=是，false=否）	1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0	\N
281	CMS 互动参与模式	cms_interaction_mode	0	CMS 互动参与模式（1=独立访客，2=独立 IP，3=独立用户）	1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0	\N
282	CMS 投票状态	cms_vote_status	0	CMS 投票状态（对齐后端 CmsVoteStatusEnum）	1	2026-09-01 21:26:46	1	2026-09-01 21:26:46	0	\N
283	PMS 项目类型	pms_project_type	0	PMS 项目类型	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
284	PMS 项目状态	pms_project_status	0	PMS 项目状态	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
285	PMS 项目优先级	pms_project_level	0	PMS 项目优先级	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
286	PMS 项目分组类型	pms_project_group_type	0	PMS 项目分组类型	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
287	PMS 项目列表场景	pms_project_scene_type	0	PMS 项目列表场景	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
288	PMS 项目排序类型	pms_project_sort_type	0	PMS 项目排序类型	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
289	PMS 项目成员权限级别	pms_project_member_level	0	PMS 项目成员权限级别	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
290	PMS 迭代状态	pms_iteration_status	0	PMS 迭代状态	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
291	PMS 工作项类型	pms_work_item_type	0	PMS 工作项类型	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
292	PMS 工作项语义状态	pms_work_item_status_type	0	PMS 工作项语义状态	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
293	PMS 工作项生命周期状态	pms_work_item_lifecycle_status	0	PMS 工作项生命周期状态	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
294	PMS 知识文档状态	pms_knowledge_document_status	0	PMS 知识文档状态	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
295	PMS 知识内容协作等级	pms_knowledge_content_level	0	PMS 知识内容协作等级	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
296	PMS 知识库分组类型	pms_knowledge_group_type	0	PMS 知识库分组类型	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
297	PMS 知识库成员等级	pms_knowledge_library_member_level	0	PMS 知识库成员等级	1	2026-09-03 08:49:27	1	2026-09-03 08:49:27	0	\N
298	OA 考勤类型	oa_attendance_type	0	OA 上下班打卡类型	1	2026-09-05 09:26:25	1	2026-09-05 09:26:25	0	\N
299	OA 考勤状态	oa_attendance_status	0	OA 考勤结果状态	1	2026-09-05 09:26:25	1	2026-09-05 09:26:25	0	\N
300	CMS 采集状态	cms_collection_status	0	采集任务运行状态	1	2026-09-05 21:01:49	1	2026-09-05 21:01:49	0	\N
301	OA 优先级	oa_priority	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
302	OA 日程类型	oa_schedule_type	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
303	OA 计划类型	oa_plan_type	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
304	OA 计划状态	oa_plan_status	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
305	OA 笔记类型	oa_note_type	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
306	OA 邮件类型	oa_mail_type	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
307	OA 讨论类型	oa_discussion_type	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
308	OA 任务类型	oa_task_type	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
309	OA 任务状态	oa_task_status	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
310	OA 公告类型	oa_announcement_type	0		1	2026-09-06 11:18:38	1	2026-09-06 11:18:38	0	\N
311	印章类型	oa_seal_type	0	\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0	\N
312	印章分类	oa_seal_category	0	\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0	\N
313	印章状态	oa_seal_status	0	\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0	\N
314	用印类型	oa_seal_apply_type	0	\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0	\N
315	用印方式	oa_seal_use_mode	0	\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0	\N
316	用印状态	oa_seal_use_status	0	\N	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0	\N
317	车辆状态	oa_vehicle_status	0	\N	1	2026-09-10 20:06:23	1	2026-09-10 20:06:23	0	\N
318	车辆分类	oa_vehicle_category	0	\N	1	2026-09-10 20:06:23	1	2026-09-10 20:06:23	0	\N
319	OA 工作汇报类型	oa_work_report_type	0		1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0	\N
320	OA 工作汇报状态	oa_work_report_status	0		1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0	\N
321	会议室类型	oa_meeting_room_type	0	\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0	\N
322	会议室状态	oa_meeting_room_status	0	\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0	\N
323	会议室设备	oa_meeting_room_equipment	0	\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0	\N
324	会议室预定范围	oa_meeting_room_booking_scope	0	\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0	\N
325	会议提醒方式	oa_meeting_room_reminder_type	0	\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0	\N
326	会议室使用状态	oa_meeting_room_use_status	0	\N	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0	\N
327	交通方式	oa_transport_type	0	\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0	\N
328	费用类型	oa_expense_type	0	\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0	\N
329	报销状态	oa_reimburse_status	0	\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0	\N
330	支付状态	oa_pay_status	0	\N	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0	\N
334	办公用品分类	oa_supply_category	0	\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	\N
335	办公用品管理类型	oa_supply_manage_type	0	\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	\N
336	办公用品使用类型	oa_supply_use_type	0	\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	\N
337	办公用品领取方式	oa_supply_pickup_method	0	\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	\N
338	办公用品明细状态	oa_supply_item_status	0	\N	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	\N
339	公文密级	oa_official_doc_secret_level	0	\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0	\N
340	公文紧急程度	oa_official_doc_urgency_level	0	\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0	\N
341	公文公开类别	oa_official_doc_public_category	0	\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0	\N
342	公文分隔线类型	oa_official_doc_separator_type	0	\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0	\N
343	收文办理状态	oa_official_doc_handle_status	0	\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0	\N
344	公文收文类型	oa_official_doc_receive_type	0	\N	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0	\N
345	申请紧急程度	oa_apply_urgency	0	\N	1	2026-09-16 11:55:44	1	2026-09-16 11:55:44	0	\N
346	加班类型	oa_overtime_type	0	\N	1	2026-09-16 11:55:44	1	2026-09-16 11:55:44	0	\N
347	请假类型	oa_leave_type	0	\N	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0	\N
348	云盘文件分类	oa_file_category	0	\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0	\N
349	云盘共享权限	oa_file_permission_level	0	\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0	\N
350	云盘共享对象类型	oa_file_subject_type	0	\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0	\N
351	车辆归还状态	oa_vehicle_return_status	0	\N	1	2026-09-16 17:44:42	1	2026-09-16 17:44:42	0	\N
352	OA 报销方式	oa_reimbursement_payment_method	0	\N	1	2026-09-16 22:47:14	1	2026-09-16 22:47:14	0	1970-01-01 00:00:00
\.


--
-- Data for Name: system_login_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_login_log (id, log_type, trace_id, user_id, user_type, username, result, user_ip, user_agent, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 16:32:19.684299	\N	2026-11-16 16:32:19.684299	0	1
2	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 16:37:06.054967	\N	2026-11-16 16:37:06.054967	0	1
3	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 16:40:02.939838	\N	2026-11-16 16:40:02.939838	0	1
4	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:34:27.562222	\N	2026-11-16 17:34:27.562222	0	1
5	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:38:31.647837	\N	2026-11-16 17:38:31.647837	0	1
6	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:38:32.055621	\N	2026-11-16 17:38:32.055621	0	1
7	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:44:15.427023	\N	2026-11-16 17:44:15.427023	0	1
8	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:44:15.818835	\N	2026-11-16 17:44:15.818835	0	1
9	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:44:15.923373	\N	2026-11-16 17:44:15.923373	0	1
10	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:46:04.817544	\N	2026-11-16 17:46:04.817544	0	1
11	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:46:05.202671	\N	2026-11-16 17:46:05.202671	0	1
12	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:46:05.289644	\N	2026-11-16 17:46:05.289644	0	1
13	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:46:05.37399	\N	2026-11-16 17:46:05.37399	0	1
14	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 17:46:05.457558	\N	2026-11-16 17:46:05.457558	0	1
15	100		0	2	admin	10	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 18:40:50.657024	\N	2026-11-16 18:40:50.657024	0	1
16	100		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 18:41:07.793007	\N	2026-11-16 18:41:07.793007	0	1
17	200		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	1	2026-11-16 18:44:50.124466	1	2026-11-16 18:44:50.124466	0	1
18	100		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 18:47:03.795424	\N	2026-11-16 18:47:03.795424	0	1
19	200		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	1	2026-11-16 19:12:04.24012	1	2026-11-16 19:12:04.24012	0	1
20	100		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 19:17:07.417897	\N	2026-11-16 19:17:07.417897	0	1
21	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 19:20:04.416332	\N	2026-11-16 19:20:04.416332	0	1
22	100		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 20:08:35.28302	\N	2026-11-16 20:08:35.28302	0	1
23	200		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	1	2026-11-16 20:13:44.480513	1	2026-11-16 20:13:44.480513	0	1
24	100		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 20:13:51.660929	\N	2026-11-16 20:13:51.660929	0	1
25	200		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	1	2026-11-16 20:31:49.130545	1	2026-11-16 20:31:49.130545	0	1
26	100		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 20:38:29.826872	\N	2026-11-16 20:38:29.826872	0	1
27	100		1	2	SunLin	0	10.126.126.2	curl/8.18.0	\N	2026-11-16 22:24:03.756594	\N	2026-11-16 22:24:03.756594	0	1
28	100		1	2	SunLin	0	10.126.126.2	node	\N	2026-11-16 22:24:29.713674	\N	2026-11-16 22:24:29.713674	0	1
29	100		1	2	SunLin	0	10.126.126.2	curl/8.18.0	\N	2026-11-16 22:28:53.77537	\N	2026-11-16 22:28:53.77537	0	1
30	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 22:55:33.27689	\N	2026-11-16 22:55:33.27689	0	1
31	100		1	2	SunLin	0	127.0.0.1	curl/8.18.0	\N	2026-11-16 22:56:40.692711	\N	2026-11-16 22:56:40.692711	0	1
32	100		1	2	SunLin	0	10.126.126.2	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36	\N	2026-11-16 23:27:36.238879	\N	2026-11-16 23:27:36.238879	0	1
\.


--
-- Data for Name: system_mail_account; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, creator, create_time, updater, update_time, deleted) FROM stdin;
1	7684413@qq.com	7684413@qq.com	1234576	127.0.0.1	8080	f	f	1	2023-01-25 17:39:52	1	2025-04-04 16:34:40	0
2	ydym_test@163.com	ydym_test@163.com	WBZTEINMIFVRYSOE	smtp.163.com	465	t	f	1	2023-01-26 01:26:03	1	2025-12-20 18:09:32	0
3	76854114@qq.com	3335	11234	yunai1.cn	466	f	f	1	2023-01-27 15:06:38	1	2023-01-27 07:08:36	1
4	7685413x@qq.com	2	3	4	5	t	f	1	2023-04-12 23:05:06	1	2023-04-12 15:05:11	1
\.


--
-- Data for Name: system_mail_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_mail_log (id, user_id, user_type, to_mails, cc_mails, bcc_mails, account_id, from_mail, template_id, template_code, template_nickname, template_title, template_content, template_params, send_status, send_time, send_message_id, send_exception, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: system_mail_template; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_mail_template (id, name, code, account_id, nickname, title, content, params, status, remark, creator, create_time, updater, update_time, deleted) FROM stdin;
13	后台用户短信登录	admin-sms-login	1	奥特曼	你猜我猜	<p>您的验证码是{code}，名字是{name}</p>	["code","name"]	0	3	1	2021-10-11 08:10:00	1	2023-12-02 19:51:14	0
14	测试模版	test_01	2	管理员	一个标题	<p>你是 {key01} 吗？</p><p><br></p><p>是的话，赶紧 {key02} 一下！</p>	["key01","key02"]	0	\N	1	2023-01-26 01:27:40	1	2025-07-26 21:48:45	0
15	3	2	2	7	4	<p>45</p>	[]	1	80	1	2023-01-27 15:50:35	1	2025-07-26 21:47:49	1
\.


--
-- Data for Name: system_menu; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) FROM stdin;
1	系统管理		1	10	0	/system	ep:tools	\N	\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-09-02 18:42:01	0
2	基础设施		1	20	0	/infra	ep:monitor	\N	\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-09-02 18:42:01	0
4	用户管理	system:user:list	2	1	1	user	ep:avatar	system/user/index	SystemUser	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
5	角色管理		2	2	1	role	ep:user	system/role/index	SystemRole	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
6	菜单管理		2	3	1	menu	ep:menu	system/menu/index	SystemMenu	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
7	部门管理		2	4	1	dept	fa:address-card	system/dept/index	SystemDept	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
8	岗位管理		2	5	1	post	fa:address-book-o	system/post/index	SystemPost	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
9	字典管理		2	6	1	dict	ep:collection	system/dict/index	SystemDictType	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
10	配置管理		2	8	2	config	fa:connectdevelop	infra/config/index	InfraConfig	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
11	通知公告		2	4	772	notice	ep:takeaway-box	system/notice/index	SystemNotice	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
12	审计日志		1	9	1	log	ep:document-copy		\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
13	令牌管理		2	2	201	token	fa:key	system/oauth2/token/index	SystemTokenClient	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
14	定时任务		2	7	2	job	fa-solid:tasks	infra/job/index	InfraJob	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
15	MySQL 监控		2	1	773	druid	fa-solid:box	infra/druid/index	InfraDruid	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
16	Java 监控		2	3	773	admin-server	ep:coffee-cup	infra/server/index	InfraAdminServer	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
17	Redis 监控		2	2	773	redis	fa:reddit-square	infra/redis/index	InfraRedis	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
18	表单构建	infra:build:list	2	2	2	build	fa:wpforms	infra/build/index	InfraBuild	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
19	代码生成	infra:codegen:query	2	1	2	codegen	ep:document-copy	infra/codegen/index	InfraCodegen	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
20	API 接口	infra:swagger:list	2	3	2	swagger	fa:fighter-jet	infra/swagger/index	InfraSwagger	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
21	操作日志		2	1	12	operate-log	ep:position	system/operatelog/index	SystemOperateLog	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
22	登录日志		2	2	12	login-log	ep:promotion	system/loginlog/index	SystemLoginLog	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
23	用户查询	system:user:query	3	1	4		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
24	用户新增	system:user:create	3	2	4				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
25	用户修改	system:user:update	3	3	4				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
26	用户删除	system:user:delete	3	4	4				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
27	用户导出	system:user:export	3	5	4		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
28	用户导入	system:user:import	3	6	4		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
29	重置密码	system:user:update-password	3	7	4				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
30	角色查询	system:role:query	3	1	5		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
31	角色新增	system:role:create	3	2	5				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
32	角色修改	system:role:update	3	3	5				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
33	角色删除	system:role:delete	3	4	5				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
34	角色导出	system:role:export	3	5	5		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
35	菜单查询	system:menu:query	3	1	6		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
36	菜单新增	system:menu:create	3	2	6		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
37	菜单修改	system:menu:update	3	3	6		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
38	菜单删除	system:menu:delete	3	4	6		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
39	部门查询	system:dept:query	3	1	7		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
40	部门新增	system:dept:create	3	2	7				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
41	部门修改	system:dept:update	3	3	7				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
42	部门删除	system:dept:delete	3	4	7				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
43	岗位查询	system:post:query	3	1	8		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
44	岗位新增	system:post:create	3	2	8				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
45	岗位修改	system:post:update	3	3	8				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
46	岗位删除	system:post:delete	3	4	8				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
47	岗位导出	system:post:export	3	5	8		#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
48	字典查询	system:dict:query	3	1	9	#	#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
49	字典新增	system:dict:create	3	2	9				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
50	字典修改	system:dict:update	3	3	9				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
51	字典删除	system:dict:delete	3	4	9				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
52	字典导出	system:dict:export	3	5	9	#	#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
53	配置查询	infra:config:query	3	1	10				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
54	配置新增	infra:config:create	3	2	10				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
55	配置修改	infra:config:update	3	3	10				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
56	配置删除	infra:config:delete	3	4	10				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
57	配置导出	infra:config:export	3	5	10				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
58	公告查询	system:notice:query	3	1	11	#	#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
59	公告新增	system:notice:create	3	2	11				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
60	公告修改	system:notice:update	3	3	11				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
61	公告删除	system:notice:delete	3	4	11				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
62	操作查询	system:operate-log:query	3	1	21				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
63	日志导出	system:operate-log:export	3	2	21				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
64	登录查询	system:login-log:query	3	1	22	#	#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
65	日志导出	system:login-log:export	3	3	22	#	#		\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
66	令牌列表	system:oauth2-token:page	3	1	13				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
67	令牌删除	system:oauth2-token:delete	3	2	13				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
68	任务新增	infra:job:create	3	2	14				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
69	任务修改	infra:job:update	3	3	14				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
70	任务删除	infra:job:delete	3	4	14				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
71	状态修改	infra:job:update	3	5	14				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
72	任务导出	infra:job:export	3	7	14				\N	0	t	t	t	admin	2021-01-05 17:03:48		2026-08-14 01:49:42	0
73	生成修改	infra:codegen:update	3	2	19				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
74	生成删除	infra:codegen:delete	3	3	19				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
75	导入代码	infra:codegen:create	3	2	19				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
76	预览代码	infra:codegen:preview	3	4	19				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
77	生成代码	infra:codegen:download	3	5	19				\N	0	t	t	t	admin	2021-01-05 17:03:48	1	2026-08-14 01:49:42	0
78	设置角色菜单权限	system:permission:assign-role-menu	3	6	5				\N	0	t	t	t		2021-01-06 17:53:44		2026-08-14 01:49:42	0
79	设置角色数据权限	system:permission:assign-role-data-scope	3	7	5				\N	0	t	t	t		2021-01-06 17:56:31		2026-08-14 01:49:42	0
80	设置用户角色	system:permission:assign-user-role	3	8	5				\N	0	t	t	t		2021-01-07 10:23:28		2026-08-14 01:49:42	0
81	获得 Redis 监控信息	infra:redis:get-monitor-info	3	1	17				\N	0	t	t	t		2021-01-26 01:02:31		2026-08-14 01:49:42	0
82	获得 Redis Key 列表	infra:redis:get-key-list	3	2	17				\N	0	t	t	t		2021-01-26 01:02:52		2026-08-14 01:49:42	0
83	代码生成案例		1	1	2	demo	ep:aim	infra/testDemo/index	\N	0	t	t	t		2021-02-06 12:42:49	1	2026-08-14 01:49:42	0
84	任务触发	infra:job:trigger	3	8	14				\N	0	t	t	t		2021-02-07 13:03:10		2026-08-14 01:49:42	0
85	链路追踪		2	4	773	skywalking	fa:eye	infra/skywalking/index	InfraSkyWalking	0	t	t	t		2021-02-08 20:41:31	1	2026-08-14 01:49:42	0
86	访问日志		2	1	88	api-access-log	ep:place	infra/apiAccessLog/index	InfraApiAccessLog	0	t	t	t		2021-02-26 01:32:59	1	2026-08-14 01:49:42	0
87	日志导出	infra:api-access-log:export	3	2	86				\N	0	t	t	t		2021-02-26 01:32:59	1	2026-08-14 01:49:42	0
88	API 日志		2	4	2	log	fa:tasks	\N	\N	0	t	t	t		2021-02-26 02:18:24	1	2026-08-14 01:49:42	0
89	错误日志	infra:api-error-log:query	2	2	88	api-error-log	ep:warning-filled	infra/apiErrorLog/index	InfraApiErrorLog	0	t	t	t		2021-02-26 07:53:20	1	2026-08-14 01:49:42	0
90	日志处理	infra:api-error-log:update-status	3	2	89				\N	0	t	t	t		2021-02-26 07:53:20	1	2026-08-14 01:49:42	0
91	日志导出	infra:api-error-log:export	3	3	89				\N	0	t	t	t		2021-02-26 07:53:20	1	2026-08-14 01:49:42	0
92	任务查询	infra:job:query	3	1	14				\N	0	t	t	t	1	2021-03-10 01:26:19	1	2026-08-14 01:49:42	0
93	日志查询	infra:api-access-log:query	3	1	86				\N	0	t	t	t	1	2021-03-10 01:28:04	1	2026-08-14 01:49:42	0
94	日志查询	infra:api-error-log:query	3	1	89				\N	0	t	t	t	1	2021-03-10 01:29:09	1	2026-08-14 01:49:42	0
95	文件列表		2	5	193	file	ep:upload-filled	infra/file/index	InfraFile	0	t	t	t		2021-03-12 20:16:20	1	2026-08-14 01:49:42	0
96	文件查询	infra:file:query	3	1	95				\N	0	t	t	t		2021-03-12 20:16:20		2026-08-14 01:49:42	0
97	文件删除	infra:file:delete	3	4	95				\N	0	t	t	t		2021-03-12 20:16:20		2026-08-14 01:49:42	0
98	短信管理		1	1	772	sms	ep:message	\N	\N	0	t	t	t	1	2021-04-05 01:10:16	1	2026-08-14 01:49:42	0
99	短信渠道		2	0	98	sms-channel	fa:stack-exchange	system/sms/channel/index	SystemSmsChannel	0	t	t	t		2021-04-01 11:07:15	1	2026-08-14 01:49:42	0
100	短信渠道查询	system:sms-channel:query	3	1	99				\N	0	t	t	t		2021-04-01 11:07:15		2026-08-14 01:49:42	0
101	短信渠道创建	system:sms-channel:create	3	2	99				\N	0	t	t	t		2021-04-01 11:07:15		2026-08-14 01:49:42	0
102	短信渠道更新	system:sms-channel:update	3	3	99				\N	0	t	t	t		2021-04-01 11:07:15		2026-08-14 01:49:42	0
103	短信渠道删除	system:sms-channel:delete	3	4	99				\N	0	t	t	t		2021-04-01 11:07:15		2026-08-14 01:49:42	0
104	短信模板		2	1	98	sms-template	ep:connection	system/sms/template/index	SystemSmsTemplate	0	t	t	t		2021-04-01 17:35:17	1	2026-08-14 01:49:42	0
105	短信模板查询	system:sms-template:query	3	1	104				\N	0	t	t	t		2021-04-01 17:35:17		2026-08-14 01:49:42	0
106	短信模板创建	system:sms-template:create	3	2	104				\N	0	t	t	t		2021-04-01 17:35:17		2026-08-14 01:49:42	0
107	短信模板更新	system:sms-template:update	3	3	104				\N	0	t	t	t		2021-04-01 17:35:17		2026-08-14 01:49:42	0
585	钱包管理		1	4	114	wallet	ep:wallet			0	t	t	t		2023-12-29 02:32:54	1	2026-08-14 01:49:42	0
108	短信模板删除	system:sms-template:delete	3	4	104				\N	0	t	t	t		2021-04-01 17:35:17		2026-08-14 01:49:42	0
109	短信模板导出	system:sms-template:export	3	5	104				\N	0	t	t	t		2021-04-01 17:35:17		2026-08-14 01:49:42	0
110	发送测试短信	system:sms-template:send-sms	3	6	104				\N	0	t	t	t	1	2021-04-11 00:26:40	1	2026-08-14 01:49:42	0
111	短信日志		2	2	98	sms-log	fa:edit	system/sms/log/index	SystemSmsLog	0	t	t	t		2021-04-11 08:37:05	1	2026-08-14 01:49:42	0
112	短信日志查询	system:sms-log:query	3	1	111				\N	0	t	t	t		2021-04-11 08:37:05		2026-08-14 01:49:42	0
113	短信日志导出	system:sms-log:export	3	5	111				\N	0	t	t	t		2021-04-11 08:37:05		2026-08-14 01:49:42	0
114	支付管理		1	30	0	/pay	ep:money	\N	\N	0	t	t	t	1	2021-12-25 16:43:41	1	2026-09-02 18:42:01	0
115	请假查询		2	0	3	leave	fa:leanpub	bpm/oa/leave/index	BpmOALeave	0	t	t	t		2021-09-20 08:51:03	1	2026-08-14 01:49:42	0
116	请假申请查询	bpm:oa-leave:query	3	1	115				\N	0	t	t	t		2021-09-20 08:51:03	1	2026-08-14 01:49:42	0
117	请假申请创建	bpm:oa-leave:create	3	2	115				\N	0	t	t	t		2021-09-20 08:51:03	1	2026-08-14 01:49:42	0
118	应用信息		2	1	114	app	fa:apple	pay/app/index	PayApp	0	t	t	t		2021-11-10 01:13:30	1	2026-08-14 01:49:42	0
119	支付应用信息查询	pay:app:query	3	1	118				\N	0	t	t	t		2021-11-10 01:13:31		2026-08-14 01:49:42	0
120	支付应用信息创建	pay:app:create	3	2	118				\N	0	t	t	t		2021-11-10 01:13:31		2026-08-14 01:49:42	0
121	支付应用信息更新	pay:app:update	3	3	118				\N	0	t	t	t		2021-11-10 01:13:31		2026-08-14 01:49:42	0
122	支付应用信息删除	pay:app:delete	3	4	118				\N	0	t	t	t		2021-11-10 01:13:31		2026-08-14 01:49:42	0
123	秘钥解析	pay:channel:parsing	3	6	121				\N	0	t	t	t	1	2021-11-08 15:15:47	1	2026-08-14 01:49:42	0
124	支付商户信息查询	pay:merchant:query	3	1	123				\N	0	t	t	t		2021-11-10 01:13:41		2026-08-14 01:49:42	0
125	支付商户信息创建	pay:merchant:create	3	2	123				\N	0	t	t	t		2021-11-10 01:13:41		2026-08-14 01:49:42	0
126	支付商户信息更新	pay:merchant:update	3	3	123				\N	0	t	t	t		2021-11-10 01:13:41		2026-08-14 01:49:42	0
127	支付商户信息删除	pay:merchant:delete	3	4	123				\N	0	t	t	t		2021-11-10 01:13:41		2026-08-14 01:49:42	0
128	支付商户信息导出	pay:merchant:export	3	5	123				\N	0	t	t	t		2021-11-10 01:13:41		2026-08-14 01:49:42	0
129	租户列表		2	0	181	list	ep:house	system/tenant/index	SystemTenant	0	t	t	t		2021-12-14 12:31:43	1	2026-08-14 01:49:42	0
130	租户查询	system:tenant:query	3	1	129				\N	0	t	t	t		2021-12-14 12:31:44		2026-08-14 01:49:42	0
131	租户创建	system:tenant:create	3	2	129				\N	0	t	t	t		2021-12-14 12:31:44		2026-08-14 01:49:42	0
132	租户更新	system:tenant:update	3	3	129				\N	0	t	t	t		2021-12-14 12:31:44		2026-08-14 01:49:42	0
133	租户删除	system:tenant:delete	3	4	129				\N	0	t	t	t		2021-12-14 12:31:44		2026-08-14 01:49:42	0
134	租户导出	system:tenant:export	3	5	129				\N	0	t	t	t		2021-12-14 12:31:44		2026-08-14 01:49:42	0
135	秘钥解析		3	6	121				\N	0	t	t	t	1	2021-11-08 15:15:47	1	2026-08-14 01:49:42	0
136	退款订单		2	3	114	refund	fa:registered	pay/refund/index	PayRefund	0	t	t	t		2021-12-25 08:29:07	1	2026-08-14 01:49:42	0
137	退款订单查询	pay:refund:query	3	1	136				\N	0	t	t	t		2021-12-25 08:29:07		2026-08-14 01:49:42	0
141	退款订单导出	pay:refund:export	3	5	136				\N	0	t	t	t		2021-12-25 08:29:07		2026-08-14 01:49:42	0
142	支付订单		2	2	114	order	fa:cc-paypal	pay/order/index	PayOrder	0	t	t	t		2021-12-25 08:49:43	1	2026-08-14 01:49:42	0
143	支付订单查询	pay:order:query	3	1	142				\N	0	t	t	t		2021-12-25 08:49:43		2026-08-14 01:49:42	0
147	支付订单导出	pay:order:export	3	5	142				\N	0	t	t	t		2021-12-25 08:49:43		2026-08-14 01:49:42	0
148	工作流程		1	50	0	/bpm	fa:medium	\N	\N	0	t	t	t	1	2021-12-30 20:26:36	1	2026-09-02 18:42:01	0
149	流程管理		1	10	148	manager	fa:dedent	\N	\N	0	t	t	t	1	2021-12-30 20:28:30	1	2026-08-14 01:49:42	0
150	流程表单		2	2	149	form	fa:hdd-o	bpm/form/index	BpmForm	0	t	t	t		2021-12-30 12:38:22	1	2026-08-14 01:49:42	0
151	表单查询	bpm:form:query	3	1	150				\N	0	t	t	t		2021-12-30 12:38:22	1	2026-08-14 01:49:42	0
152	表单创建	bpm:form:create	3	2	150				\N	0	t	t	t		2021-12-30 12:38:22	1	2026-08-14 01:49:42	0
153	表单更新	bpm:form:update	3	3	150				\N	0	t	t	t		2021-12-30 12:38:22	1	2026-08-14 01:49:42	0
154	表单删除	bpm:form:delete	3	4	150				\N	0	t	t	t		2021-12-30 12:38:22	1	2026-08-14 01:49:42	0
155	表单导出	bpm:form:export	3	5	150				\N	0	t	t	t		2021-12-30 12:38:22	1	2026-08-14 01:49:42	0
156	流程模型		2	1	149	model	fa-solid:project-diagram	bpm/model/index	BpmModel	0	t	t	t	1	2021-12-31 23:24:58	1	2026-08-14 01:49:42	0
157	模型查询	bpm:model:query	3	1	156				\N	0	t	t	t	1	2022-01-03 19:01:10	1	2026-08-14 01:49:42	0
158	模型创建	bpm:model:create	3	2	156				\N	0	t	t	t	1	2022-01-03 19:01:24	1	2026-08-14 01:49:42	0
160	模型更新	bpm:model:update	3	4	156				\N	0	t	t	t	1	2022-01-03 19:02:28	1	2026-08-14 01:49:42	0
161	模型删除	bpm:model:delete	3	5	156				\N	0	t	t	t	1	2022-01-03 19:02:43	1	2026-08-14 01:49:42	0
162	模型发布	bpm:model:deploy	3	6	156				\N	0	t	t	t	1	2022-01-03 19:03:24	1	2026-08-14 01:49:42	0
163	审批中心		2	20	148	task	fa:tasks	\N	\N	0	t	t	t	1	2022-01-07 23:51:48	1	2026-08-14 01:49:42	0
164	我的流程		2	1	163	my	fa-solid:book	bpm/processInstance/index	BpmProcessInstanceMy	0	t	t	t		2022-01-07 15:53:44	1	2026-08-14 01:49:42	0
165	流程实例的查询	bpm:process-instance:query	3	1	164				\N	0	t	t	t		2022-01-07 15:53:44	1	2026-08-14 01:49:42	0
166	待办任务		2	10	163	todo	fa:slack	bpm/task/todo/index	BpmTodoTask	0	t	t	t	1	2022-01-08 10:33:37	1	2026-08-14 01:49:42	0
167	已办任务		2	20	163	done	fa:delicious	bpm/task/done/index	BpmDoneTask	0	t	t	t	1	2022-01-08 10:34:13	1	2026-08-14 01:49:42	0
168	用户分组		2	4	149	user-group	fa:user-secret	bpm/group/index	BpmUserGroup	0	t	t	t		2022-01-14 02:14:20	1	2026-08-14 01:49:42	0
169	用户组查询	bpm:user-group:query	3	1	168				\N	0	t	t	t		2022-01-14 02:14:20		2026-08-14 01:49:42	0
170	用户组创建	bpm:user-group:create	3	2	168				\N	0	t	t	t		2022-01-14 02:14:20		2026-08-14 01:49:42	0
171	用户组更新	bpm:user-group:update	3	3	168				\N	0	t	t	t		2022-01-14 02:14:20		2026-08-14 01:49:42	0
172	用户组删除	bpm:user-group:delete	3	4	168				\N	0	t	t	t		2022-01-14 02:14:20		2026-08-14 01:49:42	0
173	流程定义查询	bpm:process-definition:query	3	10	156				\N	0	t	t	t	1	2022-01-23 00:21:43	1	2026-08-14 01:49:42	0
174	流程任务分配规则查询	bpm:task-assign-rule:query	3	20	156				\N	0	t	t	t	1	2022-01-23 00:26:53	1	2026-08-14 01:49:42	0
175	流程任务分配规则创建	bpm:task-assign-rule:create	3	21	156				\N	0	t	t	t	1	2022-01-23 00:28:15	1	2026-08-14 01:49:42	0
176	流程任务分配规则更新	bpm:task-assign-rule:update	3	22	156				\N	0	t	t	t	1	2022-01-23 00:28:41	1	2026-08-14 01:49:42	0
177	流程实例的创建	bpm:process-instance:create	3	2	164				\N	0	t	t	t	1	2022-01-23 00:36:15	1	2026-08-14 01:49:42	0
178	流程实例的取消	bpm:process-instance:cancel	3	3	164				\N	0	t	t	t	1	2022-01-23 00:36:33	1	2026-08-14 01:49:42	0
179	流程任务的查询	bpm:task:query	3	1	166				\N	0	t	t	t	1	2022-01-23 00:38:52	1	2026-08-14 01:49:42	0
180	流程任务的更新	bpm:task:update	3	2	166				\N	0	t	t	t	1	2022-01-23 00:39:24	1	2026-08-14 01:49:42	0
181	租户管理		2	0	1	tenant	fa-solid:house-user	\N	\N	0	t	t	t	1	2022-02-20 01:41:13	1	2026-08-14 01:49:42	0
182	租户套餐		2	0	181	package	fa:bars	system/tenantPackage/index	SystemTenantPackage	0	t	t	t		2022-02-19 17:44:06	1	2026-08-14 01:49:42	0
183	租户套餐查询	system:tenant-package:query	3	1	182				\N	0	t	t	t		2022-02-19 17:44:06		2026-08-14 01:49:42	0
184	租户套餐创建	system:tenant-package:create	3	2	182				\N	0	t	t	t		2022-02-19 17:44:06		2026-08-14 01:49:42	0
185	租户套餐更新	system:tenant-package:update	3	3	182				\N	0	t	t	t		2022-02-19 17:44:06		2026-08-14 01:49:42	0
186	租户套餐删除	system:tenant-package:delete	3	4	182				\N	0	t	t	t		2022-02-19 17:44:06		2026-08-14 01:49:42	0
187	文件配置		2	0	193	file-config	fa-solid:file-signature	infra/fileConfig/index	InfraFileConfig	0	t	t	t		2022-03-15 14:35:28	1	2026-08-14 01:49:42	0
188	文件配置查询	infra:file-config:query	3	1	187				\N	0	t	t	t		2022-03-15 14:35:28		2026-08-14 01:49:42	0
189	文件配置创建	infra:file-config:create	3	2	187				\N	0	t	t	t		2022-03-15 14:35:28		2026-08-14 01:49:42	0
190	文件配置更新	infra:file-config:update	3	3	187				\N	0	t	t	t		2022-03-15 14:35:28		2026-08-14 01:49:42	0
191	文件配置删除	infra:file-config:delete	3	4	187				\N	0	t	t	t		2022-03-15 14:35:28		2026-08-14 01:49:42	0
192	文件配置导出	infra:file-config:export	3	5	187				\N	0	t	t	t		2022-03-15 14:35:28		2026-08-14 01:49:42	0
193	文件管理		2	6	2	file	ep:files	\N		0	t	t	t	1	2022-03-16 23:47:40	1	2026-08-14 01:49:42	0
195	数据源配置		2	1	2	data-source-config	ep:data-analysis	infra/dataSourceConfig/index	InfraDataSourceConfig	0	t	t	t		2022-04-27 14:37:32	1	2026-08-14 01:49:42	0
196	数据源配置查询	infra:data-source-config:query	3	1	195				\N	0	t	t	t		2022-04-27 14:37:32		2026-08-14 01:49:42	0
197	数据源配置创建	infra:data-source-config:create	3	2	195				\N	0	t	t	t		2022-04-27 14:37:32		2026-08-14 01:49:42	0
198	数据源配置更新	infra:data-source-config:update	3	3	195				\N	0	t	t	t		2022-04-27 14:37:32		2026-08-14 01:49:42	0
199	数据源配置删除	infra:data-source-config:delete	3	4	195				\N	0	t	t	t		2022-04-27 14:37:32		2026-08-14 01:49:42	0
200	数据源配置导出	infra:data-source-config:export	3	5	195				\N	0	t	t	t		2022-04-27 14:37:32		2026-08-14 01:49:42	0
201	OAuth 2.0		2	10	1	oauth2	fa:dashcube	\N	\N	0	t	t	t	1	2022-05-09 23:38:17	1	2026-08-14 01:49:42	0
202	应用管理		2	0	201	oauth2/application	fa:hdd-o	system/oauth2/client/index	SystemOAuth2Client	0	t	t	t		2022-05-10 16:26:33	1	2026-08-14 01:49:42	0
203	客户端查询	system:oauth2-client:query	3	1	202				\N	0	t	t	t		2022-05-10 16:26:33	1	2026-08-14 01:49:42	0
204	客户端创建	system:oauth2-client:create	3	2	202				\N	0	t	t	t		2022-05-10 16:26:33	1	2026-08-14 01:49:42	0
205	客户端更新	system:oauth2-client:update	3	3	202				\N	0	t	t	t		2022-05-10 16:26:33	1	2026-08-14 01:49:42	0
206	客户端删除	system:oauth2-client:delete	3	4	202				\N	0	t	t	t		2022-05-10 16:26:33	1	2026-08-14 01:49:42	0
207	报表管理		2	40	0	/report	ep:pie-chart	\N	\N	0	t	t	t	1	2022-07-10 20:22:15	1	2026-09-02 18:42:01	0
208	报表设计器		2	1	207	jimu-report	ep:trend-charts	report/jmreport/index	JimuReport	0	t	t	t	1	2022-07-10 20:26:36	1	2026-08-14 01:49:42	0
209	商品中心		1	60	449	product	fa:product-hunt	\N	\N	0	t	t	t		2022-07-29 15:53:53	1	2026-08-14 01:49:42	0
211	分类查询	product:category:query	3	1	210				\N	0	t	t	t		2022-07-29 15:53:53		2026-08-14 01:49:42	0
212	分类创建	product:category:create	3	2	210				\N	0	t	t	t		2022-07-29 15:53:53		2026-08-14 01:49:42	0
213	分类更新	product:category:update	3	3	210				\N	0	t	t	t		2022-07-29 15:53:53		2026-08-14 01:49:42	0
214	分类删除	product:category:delete	3	4	210				\N	0	t	t	t		2022-07-29 15:53:53		2026-08-14 01:49:42	0
216	品牌查询	product:brand:query	3	1	215				\N	0	t	t	t		2022-07-30 13:52:44		2026-08-14 01:49:42	0
217	品牌创建	product:brand:create	3	2	215				\N	0	t	t	t		2022-07-30 13:52:44		2026-08-14 01:49:42	0
218	品牌更新	product:brand:update	3	3	215				\N	0	t	t	t		2022-07-30 13:52:44		2026-08-14 01:49:42	0
219	品牌删除	product:brand:delete	3	4	215				\N	0	t	t	t		2022-07-30 13:52:44		2026-08-14 01:49:42	0
221	商品查询	product:spu:query	3	1	220				\N	0	t	t	t		2022-07-30 14:22:58		2026-08-14 01:49:42	0
222	商品创建	product:spu:create	3	2	220				\N	0	t	t	t		2022-07-30 14:22:58		2026-08-14 01:49:42	0
223	商品更新	product:spu:update	3	3	220				\N	0	t	t	t		2022-07-30 14:22:58		2026-08-14 01:49:42	0
224	商品删除	product:spu:delete	3	4	220				\N	0	t	t	t		2022-07-30 14:22:58		2026-08-14 01:49:42	0
226	规格查询	product:property:query	3	1	225				\N	0	t	t	t		2022-08-01 14:55:35		2026-08-14 01:49:42	0
227	规格创建	product:property:create	3	2	225				\N	0	t	t	t		2022-08-01 14:55:35		2026-08-14 01:49:42	0
228	规格更新	product:property:update	3	3	225				\N	0	t	t	t		2022-08-01 14:55:35		2026-08-14 01:49:42	0
229	规格删除	product:property:delete	3	4	225				\N	0	t	t	t		2022-08-01 14:55:35		2026-08-14 01:49:42	0
231	Banner查询	promotion:banner:query	3	1	230					0	t	t	t		2022-08-01 14:56:14	1	2026-08-14 01:49:42	0
232	Banner创建	promotion:banner:create	3	2	230					0	t	t	t		2022-08-01 14:56:14	1	2026-08-14 01:49:42	0
233	Banner更新	promotion:banner:update	3	3	230					0	t	t	t		2022-08-01 14:56:14	1	2026-08-14 01:49:42	0
234	Banner删除	promotion:banner:delete	3	4	230					0	t	t	t		2022-08-01 14:56:14	1	2026-08-14 01:49:42	0
235	营销中心		1	70	449	promotion	ep:present	\N	\N	0	t	t	t	1	2022-10-31 21:25:09	1	2026-08-14 01:49:42	0
237	优惠劵模板查询	promotion:coupon-template:query	3	1	236				\N	0	t	t	t		2022-10-31 22:27:14		2026-08-14 01:49:42	0
238	优惠劵模板创建	promotion:coupon-template:create	3	2	236				\N	0	t	t	t		2022-10-31 22:27:14		2026-08-14 01:49:42	0
239	优惠劵模板更新	promotion:coupon-template:update	3	3	236				\N	0	t	t	t		2022-10-31 22:27:14		2026-08-14 01:49:42	0
240	优惠劵模板删除	promotion:coupon-template:delete	3	4	236				\N	0	t	t	t		2022-10-31 22:27:14		2026-08-14 01:49:42	0
242	优惠劵查询	promotion:coupon:query	3	1	241				\N	0	t	t	t		2022-11-03 23:21:31		2026-08-14 01:49:42	0
243	优惠劵删除	promotion:coupon:delete	3	4	241				\N	0	t	t	t		2022-11-03 23:21:31		2026-08-14 01:49:42	0
245	满减送活动查询	promotion:reward-activity:query	3	1	244				\N	0	t	t	t		2022-11-04 23:47:49		2026-08-14 01:49:42	0
246	满减送活动创建	promotion:reward-activity:create	3	2	244				\N	0	t	t	t		2022-11-04 23:47:49		2026-08-14 01:49:42	0
247	满减送活动更新	promotion:reward-activity:update	3	3	244				\N	0	t	t	t		2022-11-04 23:47:50		2026-08-14 01:49:42	0
248	满减送活动删除	promotion:reward-activity:delete	3	4	244				\N	0	t	t	t		2022-11-04 23:47:50		2026-08-14 01:49:42	0
249	满减送活动关闭	promotion:reward-activity:close	3	5	244				\N	0	t	t	t	1	2022-11-05 10:42:53	1	2026-08-14 01:49:42	0
251	限时折扣活动查询	promotion:discount-activity:query	3	1	250				\N	0	t	t	t		2022-11-05 17:12:15		2026-08-14 01:49:42	0
252	限时折扣活动创建	promotion:discount-activity:create	3	2	250				\N	0	t	t	t		2022-11-05 17:12:15		2026-08-14 01:49:42	0
253	限时折扣活动更新	promotion:discount-activity:update	3	3	250				\N	0	t	t	t		2022-11-05 17:12:16		2026-08-14 01:49:42	0
254	限时折扣活动删除	promotion:discount-activity:delete	3	4	250				\N	0	t	t	t		2022-11-05 17:12:16		2026-08-14 01:49:42	0
255	限时折扣活动关闭	promotion:discount-activity:close	3	5	250				\N	0	t	t	t		2022-11-05 17:12:16		2026-08-14 01:49:42	0
257	秒杀活动查询	promotion:seckill-activity:query	3	1	256				\N	0	t	t	t		2022-11-06 22:24:49		2026-08-14 01:49:42	0
258	秒杀活动创建	promotion:seckill-activity:create	3	2	256				\N	0	t	t	t		2022-11-06 22:24:49		2026-08-14 01:49:42	0
259	秒杀活动更新	promotion:seckill-activity:update	3	3	256				\N	0	t	t	t		2022-11-06 22:24:49		2026-08-14 01:49:42	0
260	秒杀活动删除	promotion:seckill-activity:delete	3	4	256				\N	0	t	t	t		2022-11-06 22:24:49		2026-08-14 01:49:42	0
262	秒杀时段查询	promotion:seckill-config:query	3	1	261					0	t	t	t		2022-11-15 19:46:51	1	2026-08-14 01:49:42	0
263	秒杀时段创建	promotion:seckill-config:create	3	2	261					0	t	t	t		2022-11-15 19:46:51	1	2026-08-14 01:49:42	0
264	秒杀时段更新	promotion:seckill-config:update	3	3	261					0	t	t	t		2022-11-15 19:46:51	1	2026-08-14 01:49:42	0
265	秒杀时段删除	promotion:seckill-config:delete	3	4	261					0	t	t	t		2022-11-15 19:46:51	1	2026-08-14 01:49:42	0
266	订单中心		1	65	449	trade	ep:eleme	\N	\N	0	t	t	t	1	2022-11-19 18:57:19	1	2026-08-14 01:49:42	0
268	售后查询	trade:after-sale:query	3	1	267				\N	0	t	t	t		2022-11-19 20:15:33	1	2026-08-14 01:49:42	0
269	秒杀活动关闭	promotion:seckill-activity:close	3	5	256					0	t	t	t	1	2022-11-28 20:20:15	1	2026-08-14 01:49:42	0
271	地区管理		2	14	1	area	fa:map-marker	system/area/index	SystemArea	0	t	t	t	1	2022-12-23 17:35:05	1	2026-08-14 01:49:42	0
272	MP 公众号管理		1	550	0	/mp	ep:compass	\N	\N	0	t	t	t	1	2023-01-01 20:11:04	1	2026-08-22 20:19:49	0
273	账号管理		2	1	272	account	fa:user	mp/account/index	MpAccount	0	t	t	t	1	2023-01-01 20:13:31	1	2026-08-14 01:49:42	0
274	新增账号	mp:account:create	3	1	273				\N	0	t	t	t	1	2023-01-01 20:21:40	1	2026-08-14 01:49:42	0
275	修改账号	mp:account:update	3	2	273				\N	0	t	t	t	1	2023-01-07 17:32:46	1	2026-08-14 01:49:42	0
276	查询账号	mp:account:query	3	0	273				\N	0	t	t	t	1	2023-01-07 17:33:07	1	2026-08-14 01:49:42	0
277	删除账号	mp:account:delete	3	3	273				\N	0	t	t	t	1	2023-01-07 17:33:21	1	2026-08-14 01:49:42	0
278	生成二维码	mp:account:qr-code	3	4	273				\N	0	t	t	t	1	2023-01-07 17:33:58	1	2026-08-14 01:49:42	0
279	清空 API 配额	mp:account:clear-quota	3	5	273				\N	0	t	t	t	1	2023-01-07 18:20:32	1	2026-08-14 01:49:42	0
280	数据统计	mp:statistics:query	2	2	272	statistics	ep:trend-charts	mp/statistics/index	MpStatistics	0	t	t	t	1	2023-01-07 20:17:36	1	2026-08-14 01:49:42	0
281	标签管理		2	3	272	tag	ep:collection-tag	mp/tag/index	MpTag	0	t	t	t	1	2023-01-08 11:37:32	1	2026-08-14 01:49:42	0
282	查询标签	mp:tag:query	3	0	281				\N	0	t	t	t	1	2023-01-08 11:59:03	1	2026-08-14 01:49:42	0
283	新增标签	mp:tag:create	3	1	281				\N	0	t	t	t	1	2023-01-08 11:59:23	1	2026-08-14 01:49:42	0
284	修改标签	mp:tag:update	3	2	281				\N	0	t	t	t	1	2023-01-08 11:59:41	1	2026-08-14 01:49:42	0
285	删除标签	mp:tag:delete	3	3	281				\N	0	t	t	t	1	2023-01-08 12:00:04	1	2026-08-14 01:49:42	0
286	同步标签	mp:tag:sync	3	4	281				\N	0	t	t	t	1	2023-01-08 12:00:29	1	2026-08-14 01:49:42	0
287	粉丝管理		2	4	272	user	fa:user-secret	mp/user/index	MpUser	0	t	t	t	1	2023-01-08 16:51:20	1	2026-08-14 01:49:42	0
288	查询粉丝	mp:user:query	3	0	287				\N	0	t	t	t	1	2023-01-08 17:16:59	1	2026-08-14 01:49:42	0
289	修改粉丝	mp:user:update	3	1	287				\N	0	t	t	t	1	2023-01-08 17:17:11	1	2026-08-14 01:49:42	0
290	同步粉丝	mp:user:sync	3	2	287				\N	0	t	t	t	1	2023-01-08 17:17:40	1	2026-08-14 01:49:42	0
291	消息管理		2	5	272	message	ep:message	mp/message/index	MpMessage	0	t	t	t	1	2023-01-08 18:44:19	1	2026-08-14 01:49:42	0
292	图文发表记录		2	10	272	free-publish	ep:edit-pen	mp/freePublish/index	MpFreePublish	0	t	t	t	1	2023-01-13 00:30:50	1	2026-08-14 01:49:42	0
293	查询发布列表	mp:free-publish:query	3	1	292				\N	0	t	t	t	1	2023-01-13 07:19:17	1	2026-08-14 01:49:42	0
294	发布草稿	mp:free-publish:submit	3	2	292				\N	0	t	t	t	1	2023-01-13 07:19:46	1	2026-08-14 01:49:42	0
295	删除发布记录	mp:free-publish:delete	3	3	292				\N	0	t	t	t	1	2023-01-13 07:20:01	1	2026-08-14 01:49:42	0
296	图文草稿箱		2	9	272	draft	ep:edit	mp/draft/index	MpDraft	0	t	t	t	1	2023-01-13 07:40:21	1	2026-08-14 01:49:42	0
297	新建草稿	mp:draft:create	3	1	296				\N	0	t	t	t	1	2023-01-13 23:15:30	1	2026-08-14 01:49:42	0
298	修改草稿	mp:draft:update	3	2	296				\N	0	t	t	t	1	2023-01-14 10:08:47	1	2026-08-14 01:49:42	0
299	查询草稿	mp:draft:query	3	0	296				\N	0	t	t	t	1	2023-01-14 10:09:01	1	2026-08-14 01:49:42	0
300	删除草稿	mp:draft:delete	3	3	296				\N	0	t	t	t	1	2023-01-14 10:09:19	1	2026-08-14 01:49:42	0
301	素材管理		2	8	272	material	ep:basketball	mp/material/index	MpMaterial	0	t	t	t	1	2023-01-14 14:12:07	1	2026-08-14 01:49:42	0
302	上传临时素材	mp:material:upload-temporary	3	1	301				\N	0	t	t	t	1	2023-01-14 15:33:55	1	2026-08-14 01:49:42	0
303	上传永久素材	mp:material:upload-permanent	3	2	301				\N	0	t	t	t	1	2023-01-14 15:34:14	1	2026-08-14 01:49:42	0
304	删除素材	mp:material:delete	3	3	301				\N	0	t	t	t	1	2023-01-14 15:35:37	1	2026-08-14 01:49:42	0
305	上传图文图片	mp:material:upload-news-image	3	4	301				\N	0	t	t	t	1	2023-01-14 15:36:31	1	2026-08-14 01:49:42	0
306	查询素材	mp:material:query	3	5	301				\N	0	t	t	t	1	2023-01-14 15:39:22	1	2026-08-14 01:49:42	0
307	菜单管理		2	6	272	menu	ep:menu	mp/menu/index	MpMenu	0	t	t	t	1	2023-01-14 17:43:54	1	2026-08-14 01:49:42	0
308	自动回复		2	7	272	auto-reply	fa-solid:republican	mp/autoReply/index	MpAutoReply	0	t	t	t	1	2023-01-15 22:13:09	1	2026-08-14 01:49:42	0
309	查询回复	mp:auto-reply:query	3	0	308				\N	0	t	t	t	1	2023-01-16 22:28:41	1	2026-08-14 01:49:42	0
310	新增回复	mp:auto-reply:create	3	1	308				\N	0	t	t	t	1	2023-01-16 22:28:54	1	2026-08-14 01:49:42	0
311	修改回复	mp:auto-reply:update	3	2	308				\N	0	t	t	t	1	2023-01-16 22:29:05	1	2026-08-14 01:49:42	0
312	删除回复	mp:auto-reply:delete	3	3	308				\N	0	t	t	t	1	2023-01-16 22:29:34	1	2026-08-14 01:49:42	0
313	查询菜单	mp:menu:query	3	0	307				\N	0	t	t	t	1	2023-01-17 23:05:41	1	2026-08-14 01:49:42	0
314	保存菜单	mp:menu:save	3	1	307				\N	0	t	t	t	1	2023-01-17 23:06:01	1	2026-08-14 01:49:42	0
315	删除菜单	mp:menu:delete	3	2	307				\N	0	t	t	t	1	2023-01-17 23:06:16	1	2026-08-14 01:49:42	0
316	查询消息	mp:message:query	3	0	291				\N	0	t	t	t	1	2023-01-17 23:07:14	1	2026-08-14 01:49:42	0
317	发送消息	mp:message:send	3	1	291				\N	0	t	t	t	1	2023-01-17 23:07:26	1	2026-08-14 01:49:42	0
318	邮箱管理		2	2	772	mail	fa-solid:mail-bulk	\N	\N	0	t	t	t	1	2023-01-25 17:27:44	1	2026-08-14 01:49:42	0
319	邮箱账号		2	0	318	mail-account	fa:universal-access	system/mail/account/index	SystemMailAccount	0	t	t	t		2023-01-25 09:33:48	1	2026-08-14 01:49:42	0
320	账号查询	system:mail-account:query	3	1	319				\N	0	t	t	t		2023-01-25 09:33:48		2026-08-14 01:49:42	0
321	账号创建	system:mail-account:create	3	2	319				\N	0	t	t	t		2023-01-25 09:33:48		2026-08-14 01:49:42	0
322	账号更新	system:mail-account:update	3	3	319				\N	0	t	t	t		2023-01-25 09:33:48		2026-08-14 01:49:42	0
323	账号删除	system:mail-account:delete	3	4	319				\N	0	t	t	t		2023-01-25 09:33:48		2026-08-14 01:49:42	0
324	邮件模版		2	0	318	mail-template	fa:tag	system/mail/template/index	SystemMailTemplate	0	t	t	t		2023-01-25 12:05:31	1	2026-08-14 01:49:42	0
325	模版查询	system:mail-template:query	3	1	324				\N	0	t	t	t		2023-01-25 12:05:31		2026-08-14 01:49:42	0
326	模版创建	system:mail-template:create	3	2	324				\N	0	t	t	t		2023-01-25 12:05:31		2026-08-14 01:49:42	0
327	模版更新	system:mail-template:update	3	3	324				\N	0	t	t	t		2023-01-25 12:05:31		2026-08-14 01:49:42	0
328	模版删除	system:mail-template:delete	3	4	324				\N	0	t	t	t		2023-01-25 12:05:31		2026-08-14 01:49:42	0
329	邮件记录		2	0	318	mail-log	fa:edit	system/mail/log/index	SystemMailLog	0	t	t	t		2023-01-26 02:16:50	1	2026-08-14 01:49:42	0
330	日志查询	system:mail-log:query	3	1	329				\N	0	t	t	t		2023-01-26 02:16:50		2026-08-14 01:49:42	0
331	发送测试邮件	system:mail-template:send-mail	3	5	324				\N	0	t	t	t	1	2023-01-26 23:29:15	1	2026-08-14 01:49:42	0
332	站内信管理		1	3	772	notify	ep:message-box	\N	\N	0	t	t	t	1	2023-01-28 10:25:18	1	2026-08-14 01:49:42	0
333	模板管理		2	0	332	notify-template	fa:archive	system/notify/template/index	SystemNotifyTemplate	0	t	t	t		2023-01-28 02:26:42	1	2026-08-14 01:49:42	0
334	站内信模板查询	system:notify-template:query	3	1	333				\N	0	t	t	t		2023-01-28 02:26:42		2026-08-14 01:49:42	0
335	站内信模板创建	system:notify-template:create	3	2	333				\N	0	t	t	t		2023-01-28 02:26:42		2026-08-14 01:49:42	0
336	站内信模板更新	system:notify-template:update	3	3	333				\N	0	t	t	t		2023-01-28 02:26:42		2026-08-14 01:49:42	0
337	站内信模板删除	system:notify-template:delete	3	4	333				\N	0	t	t	t		2023-01-28 02:26:42		2026-08-14 01:49:42	0
338	发送测试站内信	system:notify-template:send-notify	3	5	333				\N	0	t	t	t	1	2023-01-28 10:54:43	1	2026-08-14 01:49:42	0
339	消息记录		2	0	332	notify-message	fa:edit	system/notify/message/index	SystemNotifyMessage	0	t	t	t		2023-01-28 04:28:22	1	2026-08-14 01:49:42	0
340	站内信消息查询	system:notify-message:query	3	1	339				\N	0	t	t	t		2023-01-28 04:28:22		2026-08-14 01:49:42	0
341	大屏设计器		2	2	207	go-view	fa:area-chart	report/goview/index	GoView	0	t	t	t	1	2023-02-07 00:03:19	1	2026-08-14 01:49:42	0
342	创建项目	report:go-view-project:create	3	1	341				\N	0	t	t	t	1	2023-02-07 19:25:14	1	2026-08-14 01:49:42	0
343	更新项目	report:go-view-project:update	3	2	341					0	t	t	t	1	2023-02-07 19:25:34	1	2026-08-14 01:49:42	0
344	查询项目	report:go-view-project:query	3	0	341				\N	0	t	t	t	1	2023-02-07 19:25:53	1	2026-08-14 01:49:42	0
345	使用 SQL 查询数据	report:go-view-data:get-by-sql	3	3	341				\N	0	t	t	t	1	2023-02-07 19:26:15	1	2026-08-14 01:49:42	0
346	使用 HTTP 查询数据	report:go-view-data:get-by-http	3	4	341				\N	0	t	t	t	1	2023-02-07 19:26:35	1	2026-08-14 01:49:42	0
350	商品导出	product:spu:export	3	5	220				\N	0	t	t	t		2022-07-30 14:22:58		2026-08-14 01:49:42	0
351	配送管理		1	3	266	delivery	ep:shopping-cart			0	t	t	t	1	2023-05-18 09:18:02	1	2026-08-14 01:49:42	0
352	快递发货		1	0	351	express	ep:bicycle			0	t	t	t	1	2023-05-18 09:22:06	1	2026-08-14 01:49:42	0
353	门店自提		1	1	351	pick-up-store	ep:add-location			0	t	t	t	1	2023-05-18 09:23:14	1	2026-08-14 01:49:42	0
355	快递公司查询	trade:delivery:express:query	3	1	354				\N	0	t	t	t		2023-05-18 09:37:53		2026-08-14 01:49:42	0
356	快递公司创建	trade:delivery:express:create	3	2	354				\N	0	t	t	t		2023-05-18 09:37:53		2026-08-14 01:49:42	0
357	快递公司更新	trade:delivery:express:update	3	3	354				\N	0	t	t	t		2023-05-18 09:37:53		2026-08-14 01:49:42	0
358	快递公司删除	trade:delivery:express:delete	3	4	354				\N	0	t	t	t		2023-05-18 09:37:53		2026-08-14 01:49:42	0
359	快递公司导出	trade:delivery:express:export	3	5	354				\N	0	t	t	t		2023-05-18 09:37:53		2026-08-14 01:49:42	0
361	快递运费模板查询	trade:delivery:express-template:query	3	1	360				\N	0	t	t	t		2023-05-20 06:49:53		2026-08-14 01:49:42	0
362	快递运费模板创建	trade:delivery:express-template:create	3	2	360				\N	0	t	t	t		2023-05-20 06:49:53		2026-08-14 01:49:42	0
363	快递运费模板更新	trade:delivery:express-template:update	3	3	360				\N	0	t	t	t		2023-05-20 06:49:53		2026-08-14 01:49:42	0
364	快递运费模板删除	trade:delivery:express-template:delete	3	4	360				\N	0	t	t	t		2023-05-20 06:49:53		2026-08-14 01:49:42	0
365	快递运费模板导出	trade:delivery:express-template:export	3	5	360				\N	0	t	t	t		2023-05-20 06:49:53		2026-08-14 01:49:42	0
367	自提门店查询	trade:delivery:pick-up-store:query	3	1	366				\N	0	t	t	t		2023-05-25 10:53:29		2026-08-14 01:49:42	0
368	自提门店创建	trade:delivery:pick-up-store:create	3	2	366				\N	0	t	t	t		2023-05-25 10:53:29		2026-08-14 01:49:42	0
369	自提门店更新	trade:delivery:pick-up-store:update	3	3	366				\N	0	t	t	t		2023-05-25 10:53:29		2026-08-14 01:49:42	0
370	自提门店删除	trade:delivery:pick-up-store:delete	3	4	366				\N	0	t	t	t		2023-05-25 10:53:29		2026-08-14 01:49:42	0
371	自提门店导出	trade:delivery:pick-up-store:export	3	5	366				\N	0	t	t	t		2023-05-25 10:53:29		2026-08-14 01:49:42	0
372	秒杀活动		2	3	235	seckill	ep:place			0	t	t	t	1	2023-06-24 17:39:13	1	2026-08-14 01:49:42	0
1087	工具创建	mes:tm-tool:create	3	2	1085					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
378	积分签到规则查询	point:sign-in-config:query	3	1	377				\N	0	t	t	t		2023-06-10 03:26:12		2026-08-14 01:49:42	0
379	积分签到规则创建	point:sign-in-config:create	3	2	377				\N	0	t	t	t		2023-06-10 03:26:12		2026-08-14 01:49:42	0
380	积分签到规则更新	point:sign-in-config:update	3	3	377				\N	0	t	t	t		2023-06-10 03:26:12		2026-08-14 01:49:42	0
381	积分签到规则删除	point:sign-in-config:delete	3	4	377				\N	0	t	t	t		2023-06-10 03:26:12		2026-08-14 01:49:42	0
383	用户积分记录查询	point:record:query	3	1	382				\N	0	t	t	t		2023-06-10 04:18:50		2026-08-14 01:49:42	0
385	用户签到积分查询	point:sign-in-record:query	3	1	384				\N	0	t	t	t		2023-06-10 04:48:22		2026-08-14 01:49:42	0
386	用户签到积分删除	point:sign-in-record:delete	3	4	384				\N	0	t	t	t		2023-06-10 04:48:22		2026-08-14 01:49:42	0
388	回调通知		2	5	114	notify	ep:mute-notification	pay/notify/index	PayNotify	0	t	t	t		2023-07-20 04:41:32	1	2026-08-14 01:49:42	0
389	支付通知查询	pay:notify:query	3	1	388				\N	0	t	t	t		2023-07-20 04:41:32		2026-08-14 01:49:42	0
390	拼团活动		2	3	235	combination	fa:group			0	t	t	t	1	2023-08-12 17:19:54	1	2026-08-14 01:49:42	0
392	拼团活动查询	promotion:combination-activity:query	3	1	391					0	t	t	t	1	2023-08-12 17:54:32	1	2026-08-14 01:49:42	0
393	拼团活动创建	promotion:combination-activity:create	3	2	391					0	t	t	t	1	2023-08-12 17:54:49	1	2026-08-14 01:49:42	0
394	拼团活动更新	promotion:combination-activity:update	3	3	391					0	t	t	t	1	2023-08-12 17:55:04	1	2026-08-14 01:49:42	0
395	拼团活动删除	promotion:combination-activity:delete	3	4	391					0	t	t	t	1	2023-08-12 17:55:23	1	2026-08-14 01:49:42	0
396	拼团活动关闭	promotion:combination-activity:close	3	5	391					0	t	t	t	1	2023-08-12 17:55:37	1	2026-08-14 01:49:42	0
397	砍价活动		2	4	235	bargain	ep:box			0	t	t	t	1	2023-08-13 00:27:25	1	2026-08-14 01:49:42	0
399	砍价活动查询	promotion:bargain-activity:query	3	1	398					0	t	t	t	1	2023-08-13 00:32:30	1	2026-08-14 01:49:42	0
400	砍价活动创建	promotion:bargain-activity:create	3	2	398					0	t	t	t	1	2023-08-13 00:32:44	1	2026-08-14 01:49:42	0
401	砍价活动更新	promotion:bargain-activity:update	3	3	398					0	t	t	t	1	2023-08-13 00:32:55	1	2026-08-14 01:49:42	0
402	砍价活动删除	promotion:bargain-activity:delete	3	4	398					0	t	t	t	1	2023-08-13 00:34:50	1	2026-08-14 01:49:42	0
403	砍价活动关闭	promotion:bargain-activity:close	3	5	398					0	t	t	t	1	2023-08-13 00:35:02	1	2026-08-14 01:49:42	0
418	用户分组查询	member:group:query	3	1	417				\N	0	t	t	t		2023-08-22 13:50:06		2026-08-14 01:49:42	0
419	用户分组创建	member:group:create	3	2	417				\N	0	t	t	t		2023-08-22 13:50:06		2026-08-14 01:49:42	0
420	用户分组更新	member:group:update	3	3	417				\N	0	t	t	t		2023-08-22 13:50:06		2026-08-14 01:49:42	0
421	用户分组删除	member:group:delete	3	4	417				\N	0	t	t	t		2023-08-22 13:50:06		2026-08-14 01:49:42	0
422	用户等级修改	member:user:update-level	3	5	404				\N	0	t	t	t		2023-08-23 16:49:05		2026-08-14 01:49:42	0
424	评论查询	product:comment:query	3	1	423					0	t	t	t	1	2023-08-26 11:04:01	1	2026-08-14 01:49:42	0
425	添加自评	product:comment:create	3	2	423					0	t	t	t	1	2023-08-26 11:04:23	1	2026-08-14 01:49:42	0
426	商家回复	product:comment:update	3	3	423					0	t	t	t	1	2023-08-26 11:04:37	1	2026-08-14 01:49:42	0
427	显隐评论	product:comment:update	3	4	423					0	t	t	t	1	2023-08-26 11:04:55	1	2026-08-14 01:49:42	0
428	优惠劵发送	promotion:coupon:send	3	2	241					0	t	t	t	1	2023-09-02 00:03:14	1	2026-08-14 01:49:42	0
1088	工具更新	mes:tm-tool:update	3	3	1085					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
430	交易中心配置查询	trade:config:query	3	1	429				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
431	交易中心配置保存	trade:config:save	3	2	429				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
432	分销管理		1	4	266	brokerage	fa-solid:project-diagram			0	t	t	t		2023-09-28 02:46:22	1	2026-08-14 01:49:42	0
434	分销用户查询	trade:brokerage-user:query	3	1	433				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
435	分销用户推广人查询	trade:brokerage-user:user-query	3	2	433				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
436	分销用户推广订单查询	trade:brokerage-user:order-query	3	3	433				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
437	分销用户修改推广资格	trade:brokerage-user:update-brokerage-enable	3	4	433				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
438	修改推广员	trade:brokerage-user:update-bind-user	3	5	433					0	t	t	t		2023-09-28 02:46:22	1	2026-08-14 01:49:42	0
439	清除推广员	trade:brokerage-user:clear-bind-user	3	6	433					0	t	t	t		2023-09-28 02:46:22	1	2026-08-14 01:49:42	0
441	佣金记录查询	trade:brokerage-record:query	3	1	440				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
443	佣金提现查询	trade:brokerage-withdraw:query	3	1	442				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
444	佣金提现审核	trade:brokerage-withdraw:audit	3	2	442				\N	0	t	t	t		2023-09-28 02:46:22		2026-08-14 01:49:42	0
445	统计中心		1	75	449	statistics	ep:data-line			0	t	t	t		2023-09-30 03:22:40	1	2026-08-14 01:49:42	0
447	交易统计查询	statistics:trade:query	3	1	446				\N	0	t	t	t		2023-09-30 03:22:40		2026-08-14 01:49:42	0
448	交易统计导出	statistics:trade:export	3	2	446				\N	0	t	t	t		2023-09-30 03:22:40		2026-08-14 01:49:42	0
450	用户积分修改	member:user:update-point	3	6	404				\N	0	t	t	t		2023-10-01 14:39:43		2026-08-14 01:49:42	0
451	用户余额修改	pay:wallet:update-balance	3	7	404					0	t	t	t		2023-10-01 14:39:43	1	2026-08-14 01:49:42	0
452	优惠劵		1	2	235	coupon	fa-solid:disease			0	t	t	t	1	2023-10-03 12:39:15	1	2026-08-14 01:49:42	0
454	砍价记录查询	promotion:bargain-record:query	3	1	453				\N	0	t	t	t		2023-10-05 02:49:06		2026-08-14 01:49:42	0
455	助力记录查询	promotion:bargain-help:query	3	2	453					0	t	t	t	1	2023-10-05 12:27:49	1	2026-08-14 01:49:42	0
459	订单核销	trade:order:pick-up	3	10	270					0	t	t	t	1	2023-10-14 17:11:58	1	2026-08-14 01:49:42	0
461	分类查询	promotion:article-category:query	3	1	460				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
462	分类创建	promotion:article-category:create	3	2	460				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
463	分类更新	promotion:article-category:update	3	3	460				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
464	分类删除	promotion:article-category:delete	3	4	460				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
466	文章管理查询	promotion:article:query	3	1	465				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
467	文章管理创建	promotion:article:create	3	2	465				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
468	文章管理更新	promotion:article:update	3	3	465				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
469	文章管理删除	promotion:article:delete	3	4	465				\N	0	t	t	t		2023-10-16 01:26:18		2026-08-14 01:49:42	0
470	内容管理		1	1	235	content	ep:collection			0	t	t	t	1	2023-10-16 09:37:31	1	2026-08-14 01:49:42	0
473	优惠活动		1	99	235	youhui	ep:aim			0	t	t	t	1	2023-10-21 19:23:49	1	2026-08-14 01:49:42	0
475	客户查询	crm:customer:query	3	1	474				\N	0	t	t	t		2023-10-29 09:04:21		2026-08-14 01:49:42	0
476	客户创建	crm:customer:create	3	2	474				\N	0	t	t	t		2023-10-29 09:04:21		2026-08-14 01:49:42	0
477	客户更新	crm:customer:update	3	3	474				\N	0	t	t	t		2023-10-29 09:04:21		2026-08-14 01:49:42	0
478	客户删除	crm:customer:delete	3	4	474				\N	0	t	t	t		2023-10-29 09:04:21		2026-08-14 01:49:42	0
479	客户导出	crm:customer:export	3	5	474				\N	0	t	t	t		2023-10-29 09:04:21		2026-08-14 01:49:42	0
482	合同查询	crm:contract:query	3	1	481				\N	0	t	t	t		2023-10-29 10:50:41		2026-08-14 01:49:42	0
483	合同创建	crm:contract:create	3	2	481				\N	0	t	t	t		2023-10-29 10:50:41		2026-08-14 01:49:42	0
484	合同更新	crm:contract:update	3	3	481				\N	0	t	t	t		2023-10-29 10:50:41		2026-08-14 01:49:42	0
485	合同删除	crm:contract:delete	3	4	481				\N	0	t	t	t		2023-10-29 10:50:41		2026-08-14 01:49:42	0
486	合同导出	crm:contract:export	3	5	481				\N	0	t	t	t		2023-10-29 10:50:41		2026-08-14 01:49:42	0
488	线索查询	crm:clue:query	3	1	487				\N	0	t	t	t		2023-10-29 11:06:29		2026-08-14 01:49:42	0
489	线索创建	crm:clue:create	3	2	487				\N	0	t	t	t		2023-10-29 11:06:29		2026-08-14 01:49:42	0
490	线索更新	crm:clue:update	3	3	487				\N	0	t	t	t		2023-10-29 11:06:29		2026-08-14 01:49:42	0
491	线索删除	crm:clue:delete	3	4	487				\N	0	t	t	t		2023-10-29 11:06:29		2026-08-14 01:49:42	0
492	线索导出	crm:clue:export	3	5	487				\N	0	t	t	t		2023-10-29 11:06:29		2026-08-14 01:49:42	0
494	商机查询	crm:business:query	3	1	493				\N	0	t	t	t		2023-10-29 11:12:35		2026-08-14 01:49:42	0
495	商机创建	crm:business:create	3	2	493				\N	0	t	t	t		2023-10-29 11:12:35		2026-08-14 01:49:42	0
496	商机更新	crm:business:update	3	3	493				\N	0	t	t	t		2023-10-29 11:12:35		2026-08-14 01:49:42	0
497	商机删除	crm:business:delete	3	4	493				\N	0	t	t	t		2023-10-29 11:12:35		2026-08-14 01:49:42	0
498	商机导出	crm:business:export	3	5	493				\N	0	t	t	t		2023-10-29 11:12:35		2026-08-14 01:49:42	0
500	联系人查询	crm:contact:query	3	1	499				\N	0	t	t	t		2023-10-29 11:14:56		2026-08-14 01:49:42	0
501	联系人创建	crm:contact:create	3	2	499				\N	0	t	t	t		2023-10-29 11:14:56		2026-08-14 01:49:42	0
502	联系人更新	crm:contact:update	3	3	499				\N	0	t	t	t		2023-10-29 11:14:56		2026-08-14 01:49:42	0
503	联系人删除	crm:contact:delete	3	4	499				\N	0	t	t	t		2023-10-29 11:14:56		2026-08-14 01:49:42	0
504	联系人导出	crm:contact:export	3	5	499				\N	0	t	t	t		2023-10-29 11:14:56		2026-08-14 01:49:42	0
506	回款管理查询	crm:receivable:query	3	1	505				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
507	回款管理创建	crm:receivable:create	3	2	505				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
508	回款管理更新	crm:receivable:update	3	3	505				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
509	回款管理删除	crm:receivable:delete	3	4	505				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
510	回款管理导出	crm:receivable:export	3	5	505				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
512	回款计划查询	crm:receivable-plan:query	3	1	511				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
513	回款计划创建	crm:receivable-plan:create	3	2	511				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
514	回款计划更新	crm:receivable-plan:update	3	3	511				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
515	回款计划删除	crm:receivable-plan:delete	3	4	511				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
516	回款计划导出	crm:receivable-plan:export	3	5	511				\N	0	t	t	t		2023-10-29 11:18:09		2026-08-14 01:49:42	0
519	装修模板查询	promotion:diy-template:query	3	1	518				\N	0	t	t	t		2023-10-29 14:19:25		2026-08-14 01:49:42	0
520	装修模板创建	promotion:diy-template:create	3	2	518				\N	0	t	t	t		2023-10-29 14:19:25		2026-08-14 01:49:42	0
521	装修模板更新	promotion:diy-template:update	3	3	518				\N	0	t	t	t		2023-10-29 14:19:25		2026-08-14 01:49:42	0
522	装修模板删除	promotion:diy-template:delete	3	4	518				\N	0	t	t	t		2023-10-29 14:19:25		2026-08-14 01:49:42	0
523	装修模板使用	promotion:diy-template:use	3	5	518				\N	0	t	t	t		2023-10-29 14:19:25		2026-08-14 01:49:42	0
525	装修页面查询	promotion:diy-page:query	3	1	524				\N	0	t	t	t		2023-10-29 14:19:25		2026-08-14 01:49:42	0
526	装修页面创建	promotion:diy-page:create	3	2	524				\N	0	t	t	t		2023-10-29 14:19:26		2026-08-14 01:49:42	0
527	装修页面更新	promotion:diy-page:update	3	3	524				\N	0	t	t	t		2023-10-29 14:19:26		2026-08-14 01:49:42	0
528	装修页面删除	promotion:diy-page:delete	3	4	524				\N	0	t	t	t		2023-10-29 14:19:26		2026-08-14 01:49:42	0
529	三方登录		1	10	1	social	fa:rocket			0	t	t	t	1	2023-11-04 12:12:01	1	2026-08-14 01:49:42	0
530	三方应用		2	1	529	client	ep:set-up	system/social/client/index.vue	SocialClient	0	t	t	t	1	2023-11-04 12:17:19	1	2026-08-14 01:49:42	0
531	三方应用查询	system:social-client:query	3	1	530					0	t	t	t	1	2023-11-04 12:43:12	1	2026-08-14 01:49:42	0
532	三方应用创建	system:social-client:create	3	2	530					0	t	t	t	1	2023-11-04 12:43:58	1	2026-08-14 01:49:42	0
533	三方应用更新	system:social-client:update	3	3	530					0	t	t	t	1	2023-11-04 12:44:27	1	2026-08-14 01:49:42	0
534	三方应用删除	system:social-client:delete	3	4	530					0	t	t	t	1	2023-11-04 12:44:43	1	2026-08-14 01:49:42	0
535	三方用户	system:social-user:query	2	2	529	user	ep:avatar	system/social/user/index.vue	SocialUser	0	t	t	t	1	2023-11-04 14:01:05	1	2026-08-14 01:49:42	0
536	主子表（内嵌）		2	12	83	demo03-inner	fa:power-off	infra/demo/demo03/inner/index	Demo03StudentInner	0	t	t	t		2023-11-13 04:39:51	1	2026-08-14 01:49:42	0
537	单表（增删改查）		2	1	83	demo01-contact	ep:bicycle	infra/demo/demo01/index	Demo01Contact	0	t	t	t		2023-11-15 14:42:30	1	2026-08-14 01:49:42	0
543	树表（增删改查）		2	2	83	demo02-category	fa:tree	infra/demo/demo02/index	Demo02Category	0	t	t	t		2023-11-16 12:18:27	1	2026-08-14 01:49:42	0
549	主子表（标准）		2	10	83	demo03-normal	fa:battery-3	infra/demo/demo03/normal/index	Demo03StudentNormal	0	t	t	t		2023-11-16 12:53:37	1	2026-08-14 01:49:42	0
550	学生查询	infra:demo03-student:query	3	1	549				\N	0	t	t	t		2023-11-16 12:53:37		2026-08-14 01:49:42	0
551	学生创建	infra:demo03-student:create	3	2	549				\N	0	t	t	t		2023-11-16 12:53:37		2026-08-14 01:49:42	0
552	学生更新	infra:demo03-student:update	3	3	549				\N	0	t	t	t		2023-11-16 12:53:37		2026-08-14 01:49:42	0
553	学生删除	infra:demo03-student:delete	3	4	549				\N	0	t	t	t		2023-11-16 12:53:37		2026-08-14 01:49:42	0
554	学生导出	infra:demo03-student:export	3	5	549				\N	0	t	t	t		2023-11-16 12:53:37		2026-08-14 01:49:42	0
557	客户公海配置保存	crm:customer-pool-config:update	3	1	556				\N	0	t	t	t		2023-11-18 13:33:31		2026-08-14 01:49:42	0
559	客户限制配置查询	crm:customer-limit-config:query	3	1	558				\N	0	t	t	t		2023-11-18 13:33:53		2026-08-14 01:49:42	0
560	客户限制配置创建	crm:customer-limit-config:create	3	2	558				\N	0	t	t	t		2023-11-18 13:33:53		2026-08-14 01:49:42	0
561	客户限制配置更新	crm:customer-limit-config:update	3	3	558				\N	0	t	t	t		2023-11-18 13:33:53		2026-08-14 01:49:42	0
562	客户限制配置删除	crm:customer-limit-config:delete	3	4	558				\N	0	t	t	t		2023-11-18 13:33:53		2026-08-14 01:49:42	0
563	客户限制配置导出	crm:customer-limit-config:export	3	5	558				\N	0	t	t	t		2023-11-18 13:33:53		2026-08-14 01:49:42	0
564	系统配置		1	999	480	config	ep:connection			0	t	t	t	1	2023-11-18 21:58:00	1	2026-08-14 01:49:42	0
565	WebSocket		2	5	2	websocket	ep:connection	infra/webSocket/index	InfraWebSocket	0	t	t	t	1	2023-11-23 19:41:55	1	2026-08-14 01:49:42	0
567	产品查询	crm:product:query	3	1	566					0	t	t	t	1	2023-12-05 22:47:16	1	2026-08-14 01:49:42	0
568	产品创建	crm:product:create	3	2	566					0	t	t	t	1	2023-12-05 22:47:41	1	2026-08-14 01:49:42	0
569	产品更新	crm:product:update	3	3	566					0	t	t	t	1	2023-12-05 22:48:03	1	2026-08-14 01:49:42	0
570	产品删除	crm:product:delete	3	4	566					0	t	t	t	1	2023-12-05 22:48:17	1	2026-08-14 01:49:42	0
571	产品导出	crm:product:export	3	5	566					0	t	t	t	1	2023-12-05 22:48:29	1	2026-08-14 01:49:42	0
573	产品分类查询	crm:product-category:query	3	1	572					0	t	t	t	1	2023-12-06 12:53:23	1	2026-08-14 01:49:42	0
574	产品分类创建	crm:product-category:create	3	2	572					0	t	t	t	1	2023-12-06 12:53:41	1	2026-08-14 01:49:42	0
575	产品分类更新	crm:product-category:update	3	3	572					0	t	t	t	1	2023-12-06 12:53:59	1	2026-08-14 01:49:42	0
576	产品分类删除	crm:product-category:delete	3	4	572					0	t	t	t	1	2023-12-06 12:54:14	1	2026-08-14 01:49:42	0
577	关联商机	crm:contact:create-business	3	10	499					0	t	t	t	1	2024-01-02 17:28:25	1	2026-08-14 01:49:42	0
578	取关商机	crm:contact:delete-business	3	11	499					0	t	t	t	1	2024-01-02 17:28:43	1	2026-08-14 01:49:42	0
581	订单查询	trade:order:query	3	1	270					0	t	t	t	1	2024-01-16 08:52:00	1	2026-08-14 01:49:42	0
582	订单更新	trade:order:update	3	2	270					0	t	t	t	1	2024-01-16 08:52:21	1	2026-08-14 01:49:42	0
583	支付&退款案例		2	1	349	order	fa:paypal	pay/demo/order/index		0	t	t	t	1	2024-01-18 23:45:00	1	2026-08-14 01:49:42	0
584	提现转账案例		2	2	349	transfer	fa:transgender-alt	pay/demo/withdraw/index		0	t	t	t	1	2024-01-18 23:51:16	1	2026-08-14 01:49:42	0
586	充值套餐		2	2	585	wallet-recharge-package	fa:leaf	pay/wallet/rechargePackage/index	WalletRechargePackage	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
587	钱包充值套餐查询	pay:wallet-recharge-package:query	3	1	586				\N	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
588	钱包充值套餐创建	pay:wallet-recharge-package:create	3	2	586				\N	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
589	钱包充值套餐更新	pay:wallet-recharge-package:update	3	3	586				\N	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
590	钱包充值套餐删除	pay:wallet-recharge-package:delete	3	4	586				\N	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
591	钱包余额		2	1	585	wallet-balance	fa:leaf	pay/wallet/balance/index	WalletBalance	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
592	钱包余额查询	pay:wallet:query	3	1	591				\N	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
593	转账订单		2	3	114	transfer	ep:credit-card	pay/transfer/index	PayTransfer	0	t	t	t		2023-12-29 02:32:54		2026-08-14 01:49:42	0
594	数据统计		1	200	480	statistics	ep:data-line			0	t	t	t	1	2024-01-26 22:50:35	1	2026-08-14 01:49:42	0
596	客户导入	crm:customer:import	3	6	474					0	t	t	t	1	2024-02-01 13:09:00	1	2026-08-14 01:49:42	0
598	产品管理		1	40	597	product	fa:product-hunt			0	t	t	t	1	2024-02-04 15:38:43	1	2026-08-14 01:49:42	0
600	产品查询	erp:product:query	3	1	599					0	t	t	t		2024-02-04 07:52:15	1	2026-08-14 01:49:42	0
601	产品创建	erp:product:create	3	2	599					0	t	t	t		2024-02-04 07:52:15	1	2026-08-14 01:49:42	0
602	产品更新	erp:product:update	3	3	599					0	t	t	t		2024-02-04 07:52:15	1	2026-08-14 01:49:42	0
603	产品删除	erp:product:delete	3	4	599					0	t	t	t		2024-02-04 07:52:15	1	2026-08-14 01:49:42	0
604	产品导出	erp:product:export	3	5	599					0	t	t	t		2024-02-04 07:52:15	1	2026-08-14 01:49:42	0
606	分类查询	erp:product-category:query	3	1	605				\N	0	t	t	t		2024-02-04 09:21:04		2026-08-14 01:49:42	0
607	分类创建	erp:product-category:create	3	2	605				\N	0	t	t	t		2024-02-04 09:21:04		2026-08-14 01:49:42	0
608	分类更新	erp:product-category:update	3	3	605				\N	0	t	t	t		2024-02-04 09:21:04		2026-08-14 01:49:42	0
609	分类删除	erp:product-category:delete	3	4	605				\N	0	t	t	t		2024-02-04 09:21:04		2026-08-14 01:49:42	0
610	分类导出	erp:product-category:export	3	5	605				\N	0	t	t	t		2024-02-04 09:21:04		2026-08-14 01:49:42	0
612	单位查询	erp:product-unit:query	3	1	611				\N	0	t	t	t		2024-02-04 11:54:08		2026-08-14 01:49:42	0
613	单位创建	erp:product-unit:create	3	2	611				\N	0	t	t	t		2024-02-04 11:54:08		2026-08-14 01:49:42	0
614	单位更新	erp:product-unit:update	3	3	611				\N	0	t	t	t		2024-02-04 11:54:08		2026-08-14 01:49:42	0
615	单位删除	erp:product-unit:delete	3	4	611				\N	0	t	t	t		2024-02-04 11:54:08		2026-08-14 01:49:42	0
616	单位导出	erp:product-unit:export	3	5	611				\N	0	t	t	t		2024-02-04 11:54:08		2026-08-14 01:49:42	0
617	库存管理		1	30	597	stock	fa:window-restore			0	t	t	t	1	2024-02-05 00:29:37	1	2026-08-14 01:49:42	0
619	仓库查询	erp:warehouse:query	3	1	618				\N	0	t	t	t		2024-02-04 17:12:09		2026-08-14 01:49:42	0
620	仓库创建	erp:warehouse:create	3	2	618				\N	0	t	t	t		2024-02-04 17:12:09		2026-08-14 01:49:42	0
621	仓库更新	erp:warehouse:update	3	3	618				\N	0	t	t	t		2024-02-04 17:12:09		2026-08-14 01:49:42	0
622	仓库删除	erp:warehouse:delete	3	4	618				\N	0	t	t	t		2024-02-04 17:12:09		2026-08-14 01:49:42	0
623	仓库导出	erp:warehouse:export	3	5	618				\N	0	t	t	t		2024-02-04 17:12:09		2026-08-14 01:49:42	0
625	库存查询	erp:stock:query	3	1	624				\N	0	t	t	t		2024-02-05 06:40:50		2026-08-14 01:49:42	0
626	库存导出	erp:stock:export	3	5	624				\N	0	t	t	t		2024-02-05 06:40:50		2026-08-14 01:49:42	0
628	库存明细查询	erp:stock-record:query	3	1	627				\N	0	t	t	t		2024-02-05 10:27:21		2026-08-14 01:49:42	0
629	库存明细导出	erp:stock-record:export	3	5	627				\N	0	t	t	t		2024-02-05 10:27:21		2026-08-14 01:49:42	0
631	其它入库单查询	erp:stock-in:query	3	1	630				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
632	其它入库单创建	erp:stock-in:create	3	2	630				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
633	其它入库单更新	erp:stock-in:update	3	3	630				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
634	其它入库单删除	erp:stock-in:delete	3	4	630				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
635	其它入库单导出	erp:stock-in:export	3	5	630				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
636	采购管理		1	10	597	purchase	fa:buysellads			0	t	t	t	1	2024-02-06 16:01:01	1	2026-08-14 01:49:42	0
638	供应商查询	erp:supplier:query	3	1	637				\N	0	t	t	t		2024-02-06 08:21:55		2026-08-14 01:49:42	0
639	供应商创建	erp:supplier:create	3	2	637				\N	0	t	t	t		2024-02-06 08:21:55		2026-08-14 01:49:42	0
640	供应商更新	erp:supplier:update	3	3	637				\N	0	t	t	t		2024-02-06 08:21:55		2026-08-14 01:49:42	0
641	供应商删除	erp:supplier:delete	3	4	637				\N	0	t	t	t		2024-02-06 08:21:55		2026-08-14 01:49:42	0
642	供应商导出	erp:supplier:export	3	5	637				\N	0	t	t	t		2024-02-06 08:21:55		2026-08-14 01:49:42	0
643	其它入库单审批	erp:stock-in:update-status	3	6	630				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
645	其它出库单查询	erp:stock-out:query	3	1	644				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
646	其它出库单创建	erp:stock-out:create	3	2	644				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
647	其它出库单更新	erp:stock-out:update	3	3	644				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
648	其它出库单删除	erp:stock-out:delete	3	4	644				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
649	其它出库单导出	erp:stock-out:export	3	5	644				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
650	其它出库单审批	erp:stock-out:update-status	3	6	644				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
651	销售管理		1	20	597	sale	fa:sellsy			0	t	t	t	1	2024-02-07 15:12:32	1	2026-08-14 01:49:42	0
653	客户查询	erp:customer:query	3	1	652				\N	0	t	t	t		2024-02-07 07:21:45		2026-08-14 01:49:42	0
654	客户创建	erp:customer:create	3	2	652				\N	0	t	t	t		2024-02-07 07:21:45		2026-08-14 01:49:42	0
655	客户更新	erp:customer:update	3	3	652				\N	0	t	t	t		2024-02-07 07:21:45		2026-08-14 01:49:42	0
656	客户删除	erp:customer:delete	3	4	652				\N	0	t	t	t		2024-02-07 07:21:45		2026-08-14 01:49:42	0
657	客户导出	erp:customer:export	3	5	652				\N	0	t	t	t		2024-02-07 07:21:45		2026-08-14 01:49:42	0
659	库存调度单查询	erp:stock-move:query	3	1	658				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
660	库存调度单创建	erp:stock-move:create	3	2	658				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
661	库存调度单更新	erp:stock-move:update	3	3	658				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
662	库存调度单删除	erp:stock-move:delete	3	4	658				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
663	库存调度单导出	erp:stock-move:export	3	5	658				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
664	库存调度单审批	erp:stock-move:update-status	3	6	658				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
666	库存盘点单查询	erp:stock-check:query	3	1	665				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
667	库存盘点单创建	erp:stock-check:create	3	2	665				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
668	库存盘点单更新	erp:stock-check:update	3	3	665				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
669	库存盘点单删除	erp:stock-check:delete	3	4	665				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
670	库存盘点单导出	erp:stock-check:export	3	5	665				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
671	库存盘点单审批	erp:stock-check:update-status	3	6	665				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
673	销售订单查询	erp:sale-order:query	3	1	672				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
674	销售订单创建	erp:sale-order:create	3	2	672				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
675	销售订单更新	erp:sale-order:update	3	3	672				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
676	销售订单删除	erp:sale-order:delete	3	4	672				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
677	销售订单导出	erp:sale-order:export	3	5	672				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
678	销售订单审批	erp:sale-order:update-status	3	6	672				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
679	财务管理		1	50	597	finance	ep:money			0	t	t	t	1	2024-02-10 08:05:58	1	2026-08-14 01:49:42	0
681	结算账户查询	erp:account:query	3	1	680				\N	0	t	t	t		2024-02-10 00:15:07		2026-08-14 01:49:42	0
682	结算账户创建	erp:account:create	3	2	680				\N	0	t	t	t		2024-02-10 00:15:07		2026-08-14 01:49:42	0
683	结算账户更新	erp:account:update	3	3	680				\N	0	t	t	t		2024-02-10 00:15:07		2026-08-14 01:49:42	0
684	结算账户删除	erp:account:delete	3	4	680				\N	0	t	t	t		2024-02-10 00:15:07		2026-08-14 01:49:42	0
685	结算账户导出	erp:account:export	3	5	680				\N	0	t	t	t		2024-02-10 00:15:07		2026-08-14 01:49:42	0
687	销售出库查询	erp:sale-out:query	3	1	686				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
688	销售出库创建	erp:sale-out:create	3	2	686				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
689	销售出库更新	erp:sale-out:update	3	3	686				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
690	销售出库删除	erp:sale-out:delete	3	4	686				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
691	销售出库导出	erp:sale-out:export	3	5	686				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
692	销售出库审批	erp:sale-out:update-status	3	6	686				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
694	销售退货查询	erp:sale-return:query	3	1	693				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
695	销售退货创建	erp:sale-return:create	3	2	693				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
696	销售退货更新	erp:sale-return:update	3	3	693				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
697	销售退货删除	erp:sale-return:delete	3	4	693				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
698	销售退货导出	erp:sale-return:export	3	5	693				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
699	销售退货审批	erp:sale-return:update-status	3	6	693				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
701	采购订单查询	erp:purchase-order:query	3	1	700				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
702	采购订单创建	erp:purchase-order:create	3	2	700				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
703	采购订单更新	erp:purchase-order:update	3	3	700				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
704	采购订单删除	erp:purchase-order:delete	3	4	700				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
705	采购订单导出	erp:purchase-order:export	3	5	700				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
706	采购订单审批	erp:purchase-order:update-status	3	6	700				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
708	采购入库查询	erp:purchase-in:query	3	1	707				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
709	采购入库创建	erp:purchase-in:create	3	2	707				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
710	采购入库更新	erp:purchase-in:update	3	3	707				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
711	采购入库删除	erp:purchase-in:delete	3	4	707				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
712	采购入库导出	erp:purchase-in:export	3	5	707				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
713	采购入库审批	erp:purchase-in:update-status	3	6	707				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
715	采购退货查询	erp:purchase-return:query	3	1	714				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
716	采购退货创建	erp:purchase-return:create	3	2	714				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
717	采购退货更新	erp:purchase-return:update	3	3	714				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
718	采购退货删除	erp:purchase-return:delete	3	4	714				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
719	采购退货导出	erp:purchase-return:export	3	5	714				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
720	采购退货审批	erp:purchase-return:update-status	3	6	714				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
722	付款单查询	erp:finance-payment:query	3	1	721				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
723	付款单创建	erp:finance-payment:create	3	2	721				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
724	付款单更新	erp:finance-payment:update	3	3	721				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
725	付款单删除	erp:finance-payment:delete	3	4	721				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
726	付款单导出	erp:finance-payment:export	3	5	721				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
727	付款单审批	erp:finance-payment:update-status	3	6	721				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
729	收款单查询	erp:finance-receipt:query	3	1	728				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
730	收款单创建	erp:finance-receipt:create	3	2	728				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
731	收款单更新	erp:finance-receipt:update	3	3	728				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
732	收款单删除	erp:finance-receipt:delete	3	4	728				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
733	收款单导出	erp:finance-receipt:export	3	5	728				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
734	收款单审批	erp:finance-receipt:update-status	3	6	728				\N	0	t	t	t		2024-02-05 16:08:56		2026-08-14 01:49:42	0
738	商机状态查询	crm:business-status:query	3	1	737					0	t	t	t	1	2024-02-21 20:35:36	1	2026-08-14 01:49:42	0
739	商机状态创建	crm:business-status:create	3	2	737					0	t	t	t	1	2024-02-21 20:35:57	1	2026-08-14 01:49:42	0
740	商机状态更新	crm:business-status:update	3	3	737					0	t	t	t	1	2024-02-21 20:36:21	1	2026-08-14 01:49:42	0
741	商机状态删除	crm:business-status:delete	3	4	737					0	t	t	t	1	2024-02-21 20:36:36	1	2026-08-14 01:49:42	0
743	客户公海配置查询	crm:customer-pool-config:query	3	2	556					0	t	t	t	1	2024-02-24 16:45:19	1	2026-08-14 01:49:42	0
744	合同配置更新	crm:contract-config:update	3	1	742					0	t	t	t	1	2024-02-24 16:45:56	1	2026-08-14 01:49:42	0
745	合同配置查询	crm:contract-config:query	3	2	742					0	t	t	t	1	2024-02-24 16:46:16	1	2026-08-14 01:49:42	0
747	抄送我的	bpm:process-instance-cc:query	2	30	163	copy	ep:copy-document	bpm/task/copy/index	BpmProcessInstanceCopy	0	t	t	t	1	2024-03-17 21:50:23	1	2026-08-14 01:49:42	0
748	流程分类		2	3	149	category	fa:object-ungroup	bpm/category/index	BpmCategory	0	t	t	t		2024-03-08 02:00:51	1	2026-08-14 01:49:42	0
749	分类查询	bpm:category:query	3	1	748					0	t	t	t		2024-03-08 02:00:51	1	2026-08-14 01:49:42	0
750	分类创建	bpm:category:create	3	2	748					0	t	t	t		2024-03-08 02:00:51	1	2026-08-14 01:49:42	0
751	分类更新	bpm:category:update	3	3	748					0	t	t	t		2024-03-08 02:00:51	1	2026-08-14 01:49:42	0
752	分类删除	bpm:category:delete	3	4	748					0	t	t	t		2024-03-08 02:00:51	1	2026-08-14 01:49:42	0
753	发起流程		2	0	163	create	fa-solid:grin-stars	bpm/processInstance/create/index	BpmProcessInstanceCreate	0	t	f	t	1	2024-03-19 19:46:05	1	2026-08-14 01:49:42	0
754	流程实例		2	10	149	process-instance/manager	fa:square	bpm/processInstance/manager/index	BpmProcessInstanceManager	0	t	t	t	1	2024-03-21 23:57:30	1	2026-08-14 01:49:42	0
755	流程实例的查询（管理员）	bpm:process-instance:manager-query	3	1	754					0	t	t	t	1	2024-03-22 08:18:27	1	2026-08-14 01:49:42	0
756	流程实例的取消（管理员）	bpm:process-instance:cancel-by-admin	3	2	754					0	t	t	t	1	2024-03-22 08:19:25	1	2026-08-14 01:49:42	0
757	流程任务		2	11	149	process-tasnk	ep:collection-tag	bpm/task/manager/index	BpmManagerTask	0	t	t	t	1	2024-03-22 08:43:22	1	2026-08-14 01:49:42	0
758	流程任务的查询（管理员）	bpm:task:manager-query	3	1	757					0	t	t	t	1	2024-03-22 08:43:49	1	2026-08-14 01:49:42	0
759	流程监听器		2	5	149	process-listener	fa:assistive-listening-systems	bpm/processListener/index	BpmProcessListener	0	t	t	t		2024-03-09 16:05:34	1	2026-08-14 01:49:42	0
760	流程监听器查询	bpm:process-listener:query	3	1	759				\N	0	t	t	t		2024-03-09 16:05:34		2026-08-14 01:49:42	0
761	流程监听器创建	bpm:process-listener:create	3	2	759				\N	0	t	t	t		2024-03-09 16:05:34		2026-08-14 01:49:42	0
762	流程监听器更新	bpm:process-listener:update	3	3	759				\N	0	t	t	t		2024-03-09 16:05:34		2026-08-14 01:49:42	0
763	流程监听器删除	bpm:process-listener:delete	3	4	759				\N	0	t	t	t		2024-03-09 16:05:34		2026-08-14 01:49:42	0
764	流程表达式		2	6	149	process-expression	fa:wpexplorer	bpm/processExpression/index	BpmProcessExpression	0	t	t	t		2024-03-09 22:35:08	1	2026-08-14 01:49:42	0
765	流程表达式查询	bpm:process-expression:query	3	1	764				\N	0	t	t	t		2024-03-09 22:35:08		2026-08-14 01:49:42	0
766	流程表达式创建	bpm:process-expression:create	3	2	764				\N	0	t	t	t		2024-03-09 22:35:08		2026-08-14 01:49:42	0
767	流程表达式更新	bpm:process-expression:update	3	3	764				\N	0	t	t	t		2024-03-09 22:35:08		2026-08-14 01:49:42	0
768	流程表达式删除	bpm:process-expression:delete	3	4	764				\N	0	t	t	t		2024-03-09 22:35:08		2026-08-14 01:49:42	0
772	消息中心		1	7	1	messages	ep:chat-dot-round			0	t	t	t	1	2024-04-22 23:54:30	1	2026-08-14 01:49:42	0
773	监控中心		1	10	2	monitors	ep:monitor			0	t	t	t	1	2024-04-23 00:04:44	1	2026-08-14 01:49:42	0
774	领取公海客户	crm:customer:receive	3	1	580					0	t	t	t	1	2024-04-24 19:47:45	1	2026-08-14 01:49:42	0
775	分配公海客户	crm:customer:distribute	3	2	580					0	t	t	t	1	2024-04-24 19:48:05	1	2026-08-14 01:49:42	0
776	商品统计查询	statistics:product:query	3	1	579					0	t	t	t	1	2024-04-24 19:50:05	1	2026-08-14 01:49:42	0
777	商品统计导出	statistics:product:export	3	2	579					0	t	t	t	1	2024-04-24 19:50:26	1	2026-08-14 01:49:42	0
778	支付渠道查询	pay:channel:query	3	10	118					0	t	t	t	1	2024-04-24 19:53:01	1	2026-08-14 01:49:42	0
779	支付渠道创建	pay:channel:create	3	11	118					0	t	t	t	1	2024-04-24 19:53:18	1	2026-08-14 01:49:42	0
780	支付渠道更新	pay:channel:update	3	12	118					0	t	t	t	1	2024-04-24 19:53:32	1	2026-08-14 01:49:42	0
781	支付渠道删除	pay:channel:delete	3	13	118					0	t	t	t	1	2024-04-24 19:54:34	1	2026-08-14 01:49:42	0
782	商品收藏查询	product:favorite:query	3	10	220					0	t	t	t	1	2024-04-24 19:55:47	1	2026-08-14 01:49:42	0
783	商品浏览查询	product:browse-history:query	3	20	220					0	t	t	t	1	2024-04-24 19:57:43	1	2026-08-14 01:49:42	0
784	售后同意	trade:after-sale:agree	3	2	267					0	t	t	t	1	2024-04-24 19:58:40	1	2026-08-14 01:49:42	0
785	售后不同意	trade:after-sale:disagree	3	3	267					0	t	t	t	1	2024-04-24 19:59:03	1	2026-08-14 01:49:42	0
786	售后确认退货	trade:after-sale:receive	3	4	267					0	t	t	t	1	2024-04-24 20:00:07	1	2026-08-14 01:49:42	0
787	售后确认退款	trade:after-sale:refund	3	5	267					0	t	t	t	1	2024-04-24 20:00:24	1	2026-08-14 01:49:42	0
788	删除项目	report:go-view-project:delete	3	2	341					0	t	t	t	1	2024-04-24 20:01:37	1	2026-08-14 01:49:42	0
791	AI 大模型		1	400	0	/ai	tabler:ai			0	t	t	t	1	2024-05-07 15:07:56	1	2026-09-02 18:42:01	0
792	AI 对话		2	1	791	chat	ep:message	ai/chat/index/index.vue	AiChat	0	t	t	t	1	2024-05-07 15:09:14	1	2026-08-14 01:49:42	0
793	控制台		1	100	791	console	ep:setting			0	t	t	t	1	2024-05-09 22:39:09	1	2026-08-14 01:49:42	0
794	API 密钥		2	0	793	api-key	ep:key	ai/model/apiKey/index.vue	AiApiKey	0	t	t	t		2024-05-09 14:52:56	1	2026-08-14 01:49:42	0
795	API 密钥查询	ai:api-key:query	3	1	794					0	t	t	t		2024-05-09 14:52:56	1	2026-08-14 01:49:42	0
796	API 密钥创建	ai:api-key:create	3	2	794					0	t	t	t		2024-05-09 14:52:56	1	2026-08-14 01:49:42	0
797	API 密钥更新	ai:api-key:update	3	3	794					0	t	t	t		2024-05-09 14:52:56	1	2026-08-14 01:49:42	0
798	API 密钥删除	ai:api-key:delete	3	4	794					0	t	t	t		2024-05-09 14:52:56	1	2026-08-14 01:49:42	0
800	模型配置		2	0	793	model	fa-solid:abacus	ai/model/model/index.vue	AiModel	0	t	t	t		2024-05-10 14:42:48	1	2026-08-14 01:49:42	0
801	聊天模型查询	ai:model:query	3	1	800					0	t	t	t		2024-05-10 14:42:48	1	2026-08-14 01:49:42	0
802	聊天模型创建	ai:model:create	3	2	800					0	t	t	t		2024-05-10 14:42:48	1	2026-08-14 01:49:42	0
803	聊天模型更新	ai:model:update	3	3	800					0	t	t	t		2024-05-10 14:42:48	1	2026-08-14 01:49:42	0
804	聊天模型删除	ai:model:delete	3	4	800					0	t	t	t		2024-05-10 14:42:48	1	2026-08-14 01:49:42	0
806	聊天角色		2	0	793	chat-role	fa:user-secret	ai/model/chatRole/index.vue	AiChatRole	0	t	t	t		2024-05-13 12:39:28	1	2026-08-14 01:49:42	0
807	聊天角色查询	ai:chat-role:query	3	1	806				\N	0	t	t	t		2024-05-13 12:39:28		2026-08-14 01:49:42	0
808	聊天角色创建	ai:chat-role:create	3	2	806				\N	0	t	t	t		2024-05-13 12:39:28		2026-08-14 01:49:42	0
809	聊天角色更新	ai:chat-role:update	3	3	806				\N	0	t	t	t		2024-05-13 12:39:28		2026-08-14 01:49:42	0
810	聊天角色删除	ai:chat-role:delete	3	4	806					0	t	t	t	1	2024-05-13 21:43:38	1	2026-08-14 01:49:42	0
811	聊天管理		2	10	793	chat-conversation	ep:chat-square	ai/chat/manager/index.vue	AiChatManager	0	t	t	t		2024-05-24 15:39:18	1	2026-08-14 01:49:42	0
812	会话查询	ai:chat-conversation:query	3	1	811					0	t	t	t		2024-05-24 15:39:18	1	2026-08-14 01:49:42	0
813	会话删除	ai:chat-conversation:delete	3	2	811					0	t	t	t		2024-05-24 15:39:18	1	2026-08-14 01:49:42	0
814	消息查询	ai:chat-message:query	3	11	811					0	t	t	t	1	2024-05-25 08:38:56	1	2026-08-14 01:49:42	0
815	消息删除	ai:chat-message:delete	3	12	811					0	t	t	t	1	2024-05-25 08:39:10	1	2026-08-14 01:49:42	0
816	AI 绘画		2	2	791	image	ep:picture-rounded	ai/image/index/index.vue	AiImage	0	t	t	t	1	2024-05-26 11:45:17	1	2026-08-14 01:49:42	0
817	绘画管理		2	11	793	image	fa:file-image-o	ai/image/manager/index.vue	AiImageManager	0	t	t	t		2024-06-26 13:32:31	1	2026-08-14 01:49:42	0
818	绘画查询	ai:image:query	3	1	817					0	t	t	t		2024-06-26 13:32:31	1	2026-08-14 01:49:42	0
819	绘画删除	ai:image:delete	3	4	817					0	t	t	t		2024-06-26 13:32:31	1	2026-08-14 01:49:42	0
820	绘图更新	ai:image:update	3	2	817					0	t	t	t	1	2024-06-26 22:47:56	1	2026-08-14 01:49:42	0
821	音乐管理		2	12	793	music	fa:music	ai/music/manager/index.vue	AiMusicManager	0	t	t	t		2024-06-27 15:03:33	1	2026-08-14 01:49:42	0
822	音乐查询	ai:music:query	3	1	821				\N	0	t	t	t		2024-06-27 15:03:33		2026-08-14 01:49:42	0
823	音乐更新	ai:music:update	3	3	821				\N	0	t	t	t		2024-06-27 15:03:33		2026-08-14 01:49:42	0
824	音乐删除	ai:music:delete	3	4	821				\N	0	t	t	t		2024-06-27 15:03:33		2026-08-14 01:49:42	0
825	AI 写作		2	3	791	write	fa-solid:book-reader	ai/write/index/index.vue	AiWrite	0	t	t	t	1	2024-07-08 09:26:44	1	2026-08-14 01:49:42	0
826	写作管理		2	13	793	write	fa:bookmark-o	ai/write/manager/index.vue	AiWriteManager	0	t	t	t		2024-07-10 13:24:34	1	2026-08-14 01:49:42	0
827	AI 写作查询	ai:write:query	3	1	826				\N	0	t	t	t		2024-07-10 13:24:34		2026-08-14 01:49:42	0
828	AI 写作删除	ai:write:delete	3	4	826				\N	0	t	t	t		2024-07-10 13:24:34		2026-08-14 01:49:42	0
829	AI 音乐		2	4	791	music	fa:music	ai/music/index/index.vue	AiMusic	0	t	t	t	1	2024-07-17 09:21:12	1	2026-08-14 01:49:42	0
831	AI 思维导图		2	6	791	mind-map	fa:sitemap	ai/mindmap/index/index.vue	AiMindMap	0	t	t	t	1	2024-07-29 21:31:59	1	2026-08-14 01:49:42	0
832	导图管理		2	14	793	mind-map	fa:map	ai/mindmap/manager/index	AiMindMapManager	0	t	t	t		2024-08-10 09:15:09	1	2026-08-14 01:49:42	0
833	思维导图查询	ai:mind-map:query	3	1	832				\N	0	t	t	t		2024-08-10 09:15:09		2026-08-14 01:49:42	0
834	思维导图删除	ai:mind-map:delete	3	4	832				\N	0	t	t	t		2024-08-10 09:15:09		2026-08-14 01:49:42	0
835	会话查询	promotion:kefu-conversation:query	3	1	830					0	t	t	t	1	2024-08-31 09:17:52	1	2026-08-14 01:49:42	0
836	会话更新	promotion:kefu-conversation:update	3	2	830					0	t	t	t	1	2024-08-31 09:18:15	1	2026-08-14 01:49:42	0
837	消息查询	promotion:kefu-message:query	3	10	830					0	t	t	t	1	2024-08-31 09:18:42	1	2026-08-14 01:49:42	0
838	会话删除	promotion:kefu-conversation:delete	3	3	830					0	t	t	t	1	2024-08-31 09:19:51	1	2026-08-14 01:49:42	0
839	消息发送	promotion:kefu-message:send	3	12	830					0	t	t	t	1	2024-08-31 09:20:06	1	2026-08-14 01:49:42	0
840	消息更新	promotion:kefu-message:update	3	11	830					0	t	t	t	1	2024-08-31 09:20:22	1	2026-08-14 01:49:42	0
847	创建推广员	trade:brokerage-user:create	3	7	433					0	t	t	t	1	2024-12-01 14:32:39	1	2026-08-14 01:49:42	0
848	流程清理	bpm:model:clean	3	7	156					0	t	t	t	1	2025-01-17 19:32:06	1	2026-08-14 01:49:42	0
850	AI 知识库		2	5	791	knowledge	ep:notebook	ai/knowledge/knowledge/index	AiKnowledge	0	t	t	t		2025-02-28 07:04:21	1	2026-08-14 01:49:42	0
851	AI 知识库查询	ai:knowledge:query	3	1	850				\N	0	t	t	t		2025-02-28 07:04:21		2026-08-14 01:49:42	0
852	AI 知识库创建	ai:knowledge:create	3	2	850				\N	0	t	t	t		2025-02-28 07:04:21		2026-08-14 01:49:42	0
853	AI 知识库更新	ai:knowledge:update	3	3	850				\N	0	t	t	t		2025-02-28 07:04:21		2026-08-14 01:49:42	0
854	AI 知识库删除	ai:knowledge:delete	3	4	850				\N	0	t	t	t		2025-02-28 07:04:21		2026-08-14 01:49:42	0
855	工具管理		2	0	793	tool	fa-solid:tools	ai/model/tool/index.vue	AiTool	0	t	t	t		2025-03-14 11:19:29	1	2026-08-14 01:49:42	0
856	工具查询	ai:tool:query	3	1	855				\N	0	t	t	t		2025-03-14 11:19:29		2026-08-14 01:49:42	0
857	工具创建	ai:tool:create	3	2	855				\N	0	t	t	t		2025-03-14 11:19:29		2026-08-14 01:49:42	0
858	工具更新	ai:tool:update	3	3	855				\N	0	t	t	t		2025-03-14 11:19:29		2026-08-14 01:49:42	0
859	工具删除	ai:tool:delete	3	4	855				\N	0	t	t	t		2025-03-14 11:19:29		2026-08-14 01:49:42	0
861	设备接入		1	2	860	device	ep:platform			0	t	t	t	1	2024-08-10 09:57:56	1	2026-08-14 01:49:42	0
863	产品查询	iot:product:query	3	1	862				\N	0	t	t	t		2024-08-10 02:38:02		2026-08-14 01:49:42	0
864	产品创建	iot:product:create	3	2	862				\N	0	t	t	t		2024-08-10 02:38:02		2026-08-14 01:49:42	0
865	产品更新	iot:product:update	3	3	862				\N	0	t	t	t		2024-08-10 02:38:02		2026-08-14 01:49:42	0
866	产品删除	iot:product:delete	3	4	862				\N	0	t	t	t		2024-08-10 02:38:02		2026-08-14 01:49:42	0
867	产品导出	iot:product:export	3	5	862				\N	0	t	t	t		2024-08-10 02:38:02		2026-08-14 01:49:42	0
869	设备查询	iot:device:query	3	1	868					0	t	t	t		2024-09-16 18:48:19	1	2026-08-14 01:49:42	0
870	设备创建	iot:device:create	3	2	868					0	t	t	t		2024-09-16 18:48:19	1	2026-08-14 01:49:42	0
871	设备更新	iot:device:update	3	3	868					0	t	t	t		2024-09-16 18:48:19	1	2026-08-14 01:49:42	0
872	设备删除	iot:device:delete	3	4	868					0	t	t	t		2024-09-16 18:48:19	1	2026-08-14 01:49:42	0
873	设备导出	iot:device:export	3	5	868					0	t	t	t		2024-09-16 18:48:19	1	2026-08-14 01:49:42	0
875	产品分类查询	iot:product-category:query	3	1	874				\N	0	t	t	t		2024-12-07 16:01:35		2026-08-14 01:49:42	0
876	产品分类创建	iot:product-category:create	3	2	874				\N	0	t	t	t		2024-12-07 16:01:35		2026-08-14 01:49:42	0
877	产品分类更新	iot:product-category:update	3	3	874				\N	0	t	t	t		2024-12-07 16:01:35		2026-08-14 01:49:42	0
878	产品分类删除	iot:product-category:delete	3	4	874				\N	0	t	t	t		2024-12-07 16:01:35		2026-08-14 01:49:42	0
886	设备分组查询	iot:device-group:query	3	1	885				\N	0	t	t	t		2024-12-14 17:08:29		2026-08-14 01:49:42	0
887	设备分组创建	iot:device-group:create	3	2	885				\N	0	t	t	t		2024-12-14 17:08:29		2026-08-14 01:49:42	0
888	设备分组更新	iot:device-group:update	3	3	885				\N	0	t	t	t		2024-12-14 17:08:29		2026-08-14 01:49:42	0
889	设备分组删除	iot:device-group:delete	3	4	885				\N	0	t	t	t		2024-12-14 17:08:29		2026-08-14 01:49:42	0
890	设备导入	iot:device:import	3	6	868					0	t	t	t	1	2024-12-15 10:35:47	1	2026-08-14 01:49:42	0
892	产品物模型功能查询	iot:thing-model:query	3	1	891				\N	0	t	t	t		2024-12-16 17:17:51		2026-08-14 01:49:42	0
893	产品物模型功能创建	iot:thing-model:create	3	2	891				\N	0	t	t	t		2024-12-16 17:17:52		2026-08-14 01:49:42	0
894	产品物模型功能更新	iot:thing-model:update	3	3	891				\N	0	t	t	t		2024-12-16 17:17:52		2026-08-14 01:49:42	0
895	产品物模型功能删除	iot:thing-model:delete	3	4	891				\N	0	t	t	t		2024-12-16 17:17:52		2026-08-14 01:49:42	0
896	产品物模型功能导出	iot:thing-model:export	3	5	891				\N	0	t	t	t		2024-12-16 17:17:53		2026-08-14 01:49:42	0
897	设备消息发送	iot:device:message-send	3	12	868					0	t	t	t	1	2025-01-28 04:40:16	1	2026-08-14 01:49:42	0
898	设备属性查询	iot:device:property-query	3	10	868					0	t	t	t	1	2025-01-28 11:52:54	1	2026-08-14 01:49:42	0
899	设备消息查询	iot:device:message-query	3	11	868					0	t	t	t	1	2025-01-28 11:53:22	1	2026-08-14 01:49:42	0
901	运维管理		1	4	860	operation	fa:align-center			0	t	t	t	1	2025-02-05 22:21:37	"1"	2026-08-14 01:49:42	0
902	规则引擎		1	3	860	rule	fa-solid:cogs			0	t	t	t	1	2025-02-11 14:10:54	1	2026-08-14 01:49:42	0
906	数据流转规则查询	iot:data-rule:query	3	1	905					0	t	t	t		2025-03-09 13:47:11	1	2026-08-14 01:49:42	0
907	数据流转规则创建	iot:data-rule:create	3	2	905					0	t	t	t		2025-03-09 13:47:11	1	2026-08-14 01:49:42	0
908	数据流转规则更新	iot:data-rule:update	3	3	905					0	t	t	t		2025-03-09 13:47:11	1	2026-08-14 01:49:42	0
909	数据流转规则删除	iot:data-rule:delete	3	4	905					0	t	t	t		2025-03-09 13:47:12	1	2026-08-14 01:49:42	0
911	AI 工作流		2	5	791	workflow	fa:hand-grab-o	ai/workflow/index.vue	AiWorkflow	0	t	t	t	1	2025-03-25 09:50:27	1	2026-08-14 01:49:42	0
912	AI 工作流查询	ai:workflow:query	3	1	911					0	t	t	t	1	2025-03-25 09:51:11	1	2026-08-14 01:49:42	0
913	AI 工作流创建	ai:workflow:create	3	2	911					0	t	t	t	1	2025-03-25 09:51:28	1	2026-08-14 01:49:42	0
914	AI 工作流更新	ai:workflow:update	3	3	911					0	t	t	t	1	2025-03-25 09:51:42	1	2026-08-14 01:49:42	0
915	AI 工作流删除	ai:workflow:delete	3	4	911					0	t	t	t	1	2025-03-25 09:51:55	1	2026-08-14 01:49:42	0
916	AI 工作流测试	ai:workflow:test	3	5	911					0	t	t	t	1	2025-03-30 10:29:41	1	2026-08-14 01:49:42	0
919	仪表盘设计器		2	1	207	jimu-bi	fa:y-combinator	report/jmreport/bi	JimuBI	0	t	t	t	1	2025-05-03 09:57:15	1	2026-08-14 01:49:42	0
920	租户切换	system:tenant:visit	3	999	129					0	t	t	t	1	2025-05-05 15:25:32	1	2026-08-14 01:49:42	0
921	转账订单查询	pay:transfer:query	3	1	593					0	t	t	t	1	2025-05-08 12:46:53	1	2026-08-14 01:49:42	0
922	转账订单导出	pay:transfer:export	3	2	593					0	t	t	t	1	2025-05-10 17:00:28	1	2026-08-14 01:49:42	0
923	场景联动查询	iot:rule-scene:query	3	1	903					0	t	t	t	1	2025-06-20 16:53:01	1	2026-08-14 01:49:42	0
924	场景联动创建	iot:rule-scene:create	3	2	903					0	t	t	t	1	2025-06-20 16:54:31	1	2026-08-14 01:49:42	0
925	场景联动更新	iot:rule-scene:update	3	3	903					0	t	t	t	1	2025-06-20 16:54:47	1	2026-08-14 01:49:42	0
926	场景联动删除	iot:rule-scene:delete	3	4	903					0	t	t	t	1	2025-06-20 16:55:04	1	2026-08-14 01:49:42	0
927	场景联动导出	iot:rule-scene:export	3	5	903					0	t	t	t	1	2025-06-20 16:57:56	1	2026-08-14 01:49:42	0
928	数据流转目的查询	iot:data-sink:query	3	11	905					0	t	t	t	1	2025-06-24 20:48:40	1	2026-08-14 01:49:42	0
929	数据流转目的创建	iot:data-sink:create	3	12	905					0	t	t	t	1	2025-06-24 20:48:57	1	2026-08-14 01:49:42	0
930	数据流转目的更新	iot:data-sink:update	3	13	905					0	t	t	t	1	2025-06-24 20:49:10	1	2026-08-14 01:49:42	0
931	数据流转目的删除	iot:data-sink:delete	3	14	905					0	t	t	t	1	2025-06-24 20:49:23	1	2026-08-14 01:49:42	0
933	告警配置查询	iot:alert-config:query	3	1	932					0	t	t	t		2025-06-27 14:28:59	1	2026-08-14 01:49:42	0
934	告警配置创建	iot:alert-config:create	3	2	932					0	t	t	t		2025-06-27 14:28:59	1	2026-08-14 01:49:42	0
935	告警配置更新	iot:alert-config:update	3	3	932					0	t	t	t		2025-06-27 14:28:59	1	2026-08-14 01:49:42	0
936	告警配置删除	iot:alert-config:delete	3	4	932					0	t	t	t		2025-06-27 14:29:00	1	2026-08-14 01:49:42	0
938	告警中心		1	3	860	alert	fa:soundcloud			0	t	t	t	1	2025-06-27 22:30:04	1	2026-08-14 01:49:42	0
940	告警记录查询	iot:alert-record:query	3	1	939					0	t	t	t		2025-06-28 07:59:32	1	2026-08-14 01:49:42	0
941	告警记录处理	iot:alert-record:process	3	2	939					0	t	t	t		2025-06-28 07:59:32	1	2026-08-14 01:49:42	0
943	OTA 固件查询	iot:ota-firmware:query	3	1	942					0	t	t	t		2025-06-30 07:50:29	"1"	2026-08-14 01:49:42	0
944	OTA 固件创建	iot:ota-firmware:create	3	2	942					0	t	t	t		2025-06-30 07:50:29	"1"	2026-08-14 01:49:42	0
945	OTA 固件更新	iot:ota-firmware:update	3	3	942					0	t	t	t		2025-06-30 07:50:29	"1"	2026-08-14 01:49:42	0
946	OTA 固件删除	iot:ota-firmware:delete	3	4	942					0	t	t	t		2025-06-30 07:50:29	"1"	2026-08-14 01:49:42	0
947	OTA 升级任务查询	iot:ota-task:query	3	11	942					0	t	t	t	1	2025-07-02 23:56:56	1	2026-08-14 01:49:42	0
948	OTA 升级任务取消	iot:ota-task:cancel	3	13	942					0	t	t	t	1	2025-07-02 23:57:26	1	2026-08-14 01:49:42	0
949	OTA 升级任务创建	iot:ota-task:create	3	12	942					0	t	t	t	1	2025-07-02 23:57:52	1	2026-08-14 01:49:42	0
950	OTA 升级记录查询	iot:ota-task-record:query	3	21	942					0	t	t	t	1	2025-07-02 23:58:30	1	2026-08-14 01:49:42	0
951	OTA 升级记录取消	iot:ota-task-record:cancel	3	23	942					0	t	t	t	1	2025-07-02 23:59:18	1	2026-08-14 01:49:42	0
952	模版消息		2	5	272	message-template	ep:notebook	mp/messageTemplate/index	MpMessageTemplate	0	t	t	t	1	2025-11-26 16:45:35	1	2026-08-14 01:49:42	0
953	查询模版消息	mp:message-template:query	3	1	952					0	t	t	t	1	2025-11-26 17:00:15	1	2026-08-14 01:49:42	0
954	删除模版消息	mp:message-template:delete	3	2	952					0	t	t	t	1	2025-11-26 17:00:31	1	2026-08-14 01:49:42	0
955	同步公众号模板	mp:message-template:sync	3	3	952					0	t	t	t	1	2025-11-26 17:00:55	1	2026-08-14 01:49:42	0
956	给粉丝发送模版消息	mp:message-template:send	3	4	952					0	t	t	t	1	2025-11-26 17:01:11	1	2026-08-14 01:49:42	0
960	基础数据		1	10	959	md	ep:data-analysis			0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
962	分类查询	mes:md-item-type:query	3	1	961					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
963	分类创建	mes:md-item-type:create	3	2	961					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
964	分类更新	mes:md-item-type:update	3	3	961					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
965	分类删除	mes:md-item-type:delete	3	4	961					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
968	物料查询	mes:md-item:query	3	1	967					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
969	物料创建	mes:md-item:create	3	2	967					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
970	物料更新	mes:md-item:update	3	3	967					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
971	物料删除	mes:md-item:delete	3	4	967					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
972	物料导出	mes:md-item:export	3	5	967					0	t	t	t	1	2026-02-15 00:40:13	1	2026-08-14 01:49:42	0
973	物料导入	mes:md-item:import	3	6	967					0	t	t	t	1	2026-02-15 14:13:01	1	2026-08-14 01:49:42	0
975	单位查询	mes:md-unit-measure:query	3	1	974					0	t	t	t	1	2026-02-15 13:55:16	1	2026-08-14 01:49:42	0
976	单位创建	mes:md-unit-measure:create	3	2	974					0	t	t	t	1	2026-02-15 13:55:16	1	2026-08-14 01:49:42	0
977	单位更新	mes:md-unit-measure:update	3	3	974					0	t	t	t	1	2026-02-15 13:55:16	1	2026-08-14 01:49:42	0
978	单位删除	mes:md-unit-measure:delete	3	4	974					0	t	t	t	1	2026-02-15 13:55:16	1	2026-08-14 01:49:42	0
979	单位导出	mes:md-unit-measure:export	3	5	974					0	t	t	t	1	2026-02-15 13:55:16	1	2026-08-14 01:49:42	0
981	客户查询	mes:md-client:query	3	1	980					0	t	t	t	1	2026-02-15 15:06:41	1	2026-08-14 01:49:42	0
982	客户创建	mes:md-client:create	3	2	980					0	t	t	t	1	2026-02-15 15:06:41	1	2026-08-14 01:49:42	0
983	客户更新	mes:md-client:update	3	3	980					0	t	t	t	1	2026-02-15 15:06:41	1	2026-08-14 01:49:42	0
984	客户删除	mes:md-client:delete	3	4	980					0	t	t	t	1	2026-02-15 15:06:41	1	2026-08-14 01:49:42	0
985	客户导出	mes:md-client:export	3	5	980					0	t	t	t	1	2026-02-15 15:06:41	1	2026-08-14 01:49:42	0
986	客户导入	mes:md-client:import	3	6	980					0	t	t	t	1	2026-02-15 15:06:41	1	2026-08-14 01:49:42	0
988	供应商查询	mes:md-vendor:query	3	1	987					0	t	t	t	1	2026-02-15 16:01:11	1	2026-08-14 01:49:42	0
989	供应商创建	mes:md-vendor:create	3	2	987					0	t	t	t	1	2026-02-15 16:01:11	1	2026-08-14 01:49:42	0
990	供应商更新	mes:md-vendor:update	3	3	987					0	t	t	t	1	2026-02-15 16:01:11	1	2026-08-14 01:49:42	0
991	供应商删除	mes:md-vendor:delete	3	4	987					0	t	t	t	1	2026-02-15 16:01:11	1	2026-08-14 01:49:42	0
992	供应商导出	mes:md-vendor:export	3	5	987					0	t	t	t	1	2026-02-15 16:01:11	1	2026-08-14 01:49:42	0
993	供应商导入	mes:md-vendor:import	3	6	987					0	t	t	t	1	2026-02-15 16:01:11	1	2026-08-14 01:49:42	0
995	车间查询	mes:md-workshop:query	3	1	994					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
996	车间创建	mes:md-workshop:create	3	2	994					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
997	车间更新	mes:md-workshop:update	3	3	994					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
998	车间删除	mes:md-workshop:delete	3	4	994					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
1001	工位查询	mes:md-workstation:query	3	1	1000					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
1002	工位创建	mes:md-workstation:create	3	2	1000					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
1003	工位更新	mes:md-workstation:update	3	3	1000					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
1004	工位删除	mes:md-workstation:delete	3	4	1000					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
1005	工位导出	mes:md-workstation:export	3	5	1000					0	t	t	t	1	2026-02-15 16:47:47	1	2026-08-14 01:49:42	0
1007	编码规则查询	mes:auto-code-rule:query	3	1	1006				\N	0	t	t	t	1	2026-03-04 05:26:04	1	2026-08-14 01:49:42	0
1008	编码规则创建	mes:auto-code-rule:create	3	2	1006				\N	0	t	t	t	1	2026-03-04 05:26:04	1	2026-08-14 01:49:42	0
1009	编码规则更新	mes:auto-code-rule:update	3	3	1006				\N	0	t	t	t	1	2026-03-04 05:26:04	1	2026-08-14 01:49:42	0
1010	编码规则删除	mes:auto-code-rule:delete	3	4	1006				\N	0	t	t	t	1	2026-03-04 05:26:04	1	2026-08-14 01:49:42	0
1011	编码规则导出	mes:auto-code-rule:export	3	5	1006				\N	0	t	t	t	1	2026-03-04 05:26:04	1	2026-08-14 01:49:42	0
1012	排班管理		1	70	959	cal	ep:calendar			0	t	t	t	1	2026-02-16 07:35:50	1	2026-08-14 01:49:42	0
1014	班组查询	mes:cal-team:query	3	1	1013					0	t	t	t	1	2026-02-18 01:16:03	1	2026-08-14 01:49:42	0
1015	班组创建	mes:cal-team:create	3	2	1013					0	t	t	t	1	2026-02-18 01:16:03	1	2026-08-14 01:49:42	0
1016	班组更新	mes:cal-team:update	3	3	1013					0	t	t	t	1	2026-02-18 01:16:03	1	2026-08-14 01:49:42	0
1017	班组删除	mes:cal-team:delete	3	4	1013					0	t	t	t	1	2026-02-18 01:16:03	1	2026-08-14 01:49:42	0
1018	班组导出	mes:cal-team:export	3	5	1013					0	t	t	t	1	2026-02-18 01:16:03	1	2026-08-14 01:49:42	0
1020	排班计划查询	mes:cal-plan:query	3	1	1019					0	t	t	t	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
1021	排班计划创建	mes:cal-plan:create	3	2	1019					0	t	t	t	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
1022	排班计划更新	mes:cal-plan:update	3	3	1019					0	t	t	t	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
1023	排班计划删除	mes:cal-plan:delete	3	4	1019					0	t	t	t	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
1024	排班计划导出	mes:cal-plan:export	3	5	1019					0	t	t	t	1	2026-02-17 03:40:09	1	2026-08-14 01:49:42	0
1026	假期查询	mes:cal-holiday:query	3	1	1025					0	t	t	t	1	2026-02-16 07:35:50	1	2026-08-14 01:49:42	0
1027	假期创建	mes:cal-holiday:create	3	2	1025					0	t	t	t	1	2026-02-16 07:35:50	1	2026-08-14 01:49:42	0
1028	假期更新	mes:cal-holiday:update	3	3	1025					0	t	t	t	1	2026-02-16 07:35:50	1	2026-08-14 01:49:42	0
1029	假期删除	mes:cal-holiday:delete	3	4	1025					0	t	t	t	1	2026-02-16 07:35:50	1	2026-08-14 01:49:42	0
1030	假期导出	mes:cal-holiday:export	3	5	1025					0	t	t	t	1	2026-02-16 07:35:50	1	2026-08-14 01:49:42	0
1032	排班日历查询	mes:cal-team-shift:query	3	1	1031					0	t	t	t	1	2026-02-19 04:19:33	1	2026-08-14 01:49:42	0
1033	设备管理		1	30	959	dv	ep:cpu			0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1035	类型查询	mes:dv-machinery-type:query	3	1	1034					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1036	类型创建	mes:dv-machinery-type:create	3	2	1034					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1037	类型更新	mes:dv-machinery-type:update	3	3	1034					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1038	类型删除	mes:dv-machinery-type:delete	3	4	1034					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1039	类型导出	mes:dv-machinery-type:export	3	5	1034					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1041	设备查询	mes:dv-machinery:query	3	1	1040					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1042	设备创建	mes:dv-machinery:create	3	2	1040					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1043	设备更新	mes:dv-machinery:update	3	3	1040					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1044	设备删除	mes:dv-machinery:delete	3	4	1040					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1045	设备导出	mes:dv-machinery:export	3	5	1040					0	t	t	t	1	2026-02-17 00:59:58	1	2026-08-14 01:49:42	0
1046	设备导入	mes:dv-machinery:import	3	6	1040					0	t	t	t	1	2026-04-02 15:40:42	1	2026-08-14 01:49:42	0
1048	项目查询	mes:dv-subject:query	3	1	1047					0	t	t	t	1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0
1049	项目创建	mes:dv-subject:create	3	2	1047					0	t	t	t	1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0
1050	项目更新	mes:dv-subject:update	3	3	1047					0	t	t	t	1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0
1051	项目删除	mes:dv-subject:delete	3	4	1047					0	t	t	t	1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0
1052	项目导出	mes:dv-subject:export	3	5	1047					0	t	t	t	1	2026-02-20 01:42:58	1	2026-08-14 01:49:42	0
1054	保养记录查询	mes:dv-mainten-record:query	3	1	1053					0	t	t	t		2026-02-20 02:59:55		2026-08-14 01:49:42	0
1055	保养记录创建	mes:dv-mainten-record:create	3	2	1053					0	t	t	t		2026-02-20 02:59:55		2026-08-14 01:49:42	0
1056	保养记录更新	mes:dv-mainten-record:update	3	3	1053					0	t	t	t		2026-02-20 02:59:55		2026-08-14 01:49:42	0
1057	保养记录删除	mes:dv-mainten-record:delete	3	4	1053					0	t	t	t		2026-02-20 02:59:55		2026-08-14 01:49:42	0
1058	保养记录导出	mes:dv-mainten-record:export	3	5	1053					0	t	t	t		2026-02-20 02:59:55		2026-08-14 01:49:42	0
1060	方案查询	mes:dv-check-plan:query	3	1	1059					0	t	t	t	1	2026-02-20 07:13:08	1	2026-08-14 01:49:42	0
1061	方案创建	mes:dv-check-plan:create	3	2	1059					0	t	t	t	1	2026-02-20 07:13:08	1	2026-08-14 01:49:42	0
1062	方案更新	mes:dv-check-plan:update	3	3	1059					0	t	t	t	1	2026-02-20 07:13:08	1	2026-08-14 01:49:42	0
1063	方案删除	mes:dv-check-plan:delete	3	4	1059					0	t	t	t	1	2026-02-20 07:13:08	1	2026-08-14 01:49:42	0
1064	方案导出	mes:dv-check-plan:export	3	5	1059					0	t	t	t	1	2026-02-20 07:13:08	1	2026-08-14 01:49:42	0
1066	点检记录查询	mes:dv-check-record:query	3	1	1065					0	t	t	t		2026-02-20 09:46:19		2026-08-14 01:49:42	0
1067	点检记录创建	mes:dv-check-record:create	3	2	1065					0	t	t	t		2026-02-20 09:46:19		2026-08-14 01:49:42	0
1068	点检记录更新	mes:dv-check-record:update	3	3	1065					0	t	t	t		2026-02-20 09:46:19		2026-08-14 01:49:42	0
1069	点检记录删除	mes:dv-check-record:delete	3	4	1065					0	t	t	t		2026-02-20 09:46:19		2026-08-14 01:49:42	0
1070	点检记录导出	mes:dv-check-record:export	3	5	1065					0	t	t	t		2026-02-20 09:46:19		2026-08-14 01:49:42	0
1071	工单导出	mes:dv-repair:export	3	5	1065					0	t	t	t	1	2026-02-20 11:07:06	1	2026-08-14 01:49:42	0
1073	工单查询	mes:dv-repair:query	3	1	1072					0	t	t	t	1	2026-02-20 11:06:28	1	2026-08-14 01:49:42	0
1074	工单创建	mes:dv-repair:create	3	2	1072					0	t	t	t	1	2026-02-20 11:06:28	1	2026-08-14 01:49:42	0
1075	工单更新	mes:dv-repair:update	3	3	1072					0	t	t	t	1	2026-02-20 11:54:20	1	2026-08-14 01:49:42	0
1076	工单删除	mes:dv-repair:delete	3	4	1072					0	t	t	t	1	2026-02-20 11:54:15	1	2026-08-14 01:49:42	0
1077	工单导出	mes:dv-repair:export	3	5	1072					0	t	t	t	1	2026-02-20 11:54:04	1	2026-08-14 01:49:42	0
1078	工具管理		1	40	959	tm	ep:scissor			0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1080	类型查询	mes:tm-tool-type:query	3	1	1079					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1081	类型创建	mes:tm-tool-type:create	3	2	1079					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1082	类型更新	mes:tm-tool-type:update	3	3	1079					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1083	类型删除	mes:tm-tool-type:delete	3	4	1079					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1084	类型导出	mes:tm-tool-type:export	3	5	1079					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1086	工具查询	mes:tm-tool:query	3	1	1085					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1089	工具删除	mes:tm-tool:delete	3	4	1085					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1090	工具导出	mes:tm-tool:export	3	5	1085					0	t	t	t	1	2026-02-16 11:10:55	1	2026-08-14 01:49:42	0
1091	质量管理		1	60	959	qc	ep:check			0	t	t	t	1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
1093	缺陷类型查询	mes:qc-defect:query	3	1	1092					0	t	t	t	1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
1094	缺陷类型创建	mes:qc-defect:create	3	2	1092					0	t	t	t	1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
1095	缺陷类型更新	mes:qc-defect:update	3	3	1092					0	t	t	t	1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
1096	缺陷类型删除	mes:qc-defect:delete	3	4	1092					0	t	t	t	1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
1097	缺陷类型导出	mes:qc-defect:export	3	5	1092					0	t	t	t	1	2026-02-17 02:18:18	1	2026-08-14 01:49:42	0
1099	工单查询	mes:pro-work-order:query	3	1	1098					0	t	t	t	1	2026-02-17 11:51:44	1	2026-08-14 01:49:42	0
1100	工单创建	mes:pro-work-order:create	3	2	1098					0	t	t	t	1	2026-02-17 11:51:44	1	2026-08-14 01:49:42	0
1101	工单更新	mes:pro-work-order:update	3	3	1098					0	t	t	t	1	2026-02-17 11:51:44	1	2026-08-14 01:49:42	0
1102	工单删除	mes:pro-work-order:delete	3	4	1098					0	t	t	t	1	2026-02-17 11:51:44	1	2026-08-14 01:49:42	0
1103	工单导出	mes:pro-work-order:export	3	5	1098					0	t	t	t	1	2026-02-17 11:51:44	1	2026-08-14 01:49:42	0
1105	排产查询	mes:pro-task:query	3	1	1104					0	t	t	t	1	2026-02-19 15:25:27	1	2026-08-14 01:49:42	0
1106	排产创建	mes:pro-task:create	3	2	1104					0	t	t	t	1	2026-02-19 15:25:27	1	2026-08-14 01:49:42	0
1107	排产更新	mes:pro-task:update	3	3	1104					0	t	t	t	1	2026-02-19 15:25:27	1	2026-08-14 01:49:42	0
1108	排产删除	mes:pro-task:delete	3	4	1104					0	t	t	t	1	2026-02-19 15:25:27	1	2026-08-14 01:49:42	0
1109	排产导出	mes:pro-task:export	3	5	1104					0	t	t	t	1	2026-02-19 15:25:27	1	2026-08-14 01:49:42	0
1111	报工查询	mes:pro-feedback:query	3	1	1110					0	t	t	t	1	2026-02-21 00:50:22	1	2026-08-14 01:49:42	0
1112	报工创建	mes:pro-feedback:create	3	2	1110					0	t	t	t	1	2026-02-21 00:50:22	1	2026-08-14 01:49:42	0
1113	报工更新	mes:pro-feedback:update	3	3	1110					0	t	t	t	1	2026-02-21 00:50:22	1	2026-08-14 01:49:42	0
1114	报工删除	mes:pro-feedback:delete	3	4	1110					0	t	t	t	1	2026-02-21 00:50:22	1	2026-08-14 01:49:42	0
1115	报工导出	mes:pro-feedback:export	3	5	1110					0	t	t	t	1	2026-02-21 00:50:22	1	2026-08-14 01:49:42	0
1117	流转卡查询	mes:pro-card:query	3	1	1116					0	t	t	t	1	2026-02-21 03:16:35	1	2026-08-14 01:49:42	0
1118	流转卡创建	mes:pro-card:create	3	2	1116					0	t	t	t	1	2026-02-21 03:16:35	1	2026-08-14 01:49:42	0
1119	流转卡更新	mes:pro-card:update	3	3	1116					0	t	t	t	1	2026-02-21 03:16:35	1	2026-08-14 01:49:42	0
1120	流转卡删除	mes:pro-card:delete	3	4	1116					0	t	t	t	1	2026-02-21 03:16:35	1	2026-08-14 01:49:42	0
1121	流转卡导出	mes:pro-card:export	3	5	1116					0	t	t	t	1	2026-02-21 03:16:35	1	2026-08-14 01:49:42	0
1122	流转卡完成	mes:pro-card:finish	3	6	1116					0	t	t	t	1	2026-04-04 12:18:15	1	2026-08-14 01:49:42	0
1125	质检指标查询	mes:qc-indicator:query	3	1	1124					0	t	t	t	1	2026-02-17 08:11:31	1	2026-08-14 01:49:42	0
1126	质检指标创建	mes:qc-indicator:create	3	2	1124					0	t	t	t	1	2026-02-17 08:11:31	1	2026-08-14 01:49:42	0
1127	质检指标更新	mes:qc-indicator:update	3	3	1124					0	t	t	t	1	2026-02-17 08:11:31	1	2026-08-14 01:49:42	0
1128	质检指标删除	mes:qc-indicator:delete	3	4	1124					0	t	t	t	1	2026-02-17 08:11:31	1	2026-08-14 01:49:42	0
1129	质检指标导出	mes:qc-indicator:export	3	5	1124					0	t	t	t	1	2026-02-17 08:11:31	1	2026-08-14 01:49:42	0
1131	质检方案查询	mes:qc-template:query	3	1	1130					0	t	t	t	1	2026-02-17 08:34:40	1	2026-08-14 01:49:42	0
1132	质检方案创建	mes:qc-template:create	3	2	1130					0	t	t	t	1	2026-02-17 08:34:40	1	2026-08-14 01:49:42	0
1133	质检方案更新	mes:qc-template:update	3	3	1130					0	t	t	t	1	2026-02-17 08:34:40	1	2026-08-14 01:49:42	0
1134	质检方案删除	mes:qc-template:delete	3	4	1130					0	t	t	t	1	2026-02-17 08:34:40	1	2026-08-14 01:49:42	0
1135	质检方案导出	mes:qc-template:export	3	5	1130					0	t	t	t	1	2026-02-17 08:34:40	1	2026-08-14 01:49:42	0
1137	来料检验查询	mes:qc-iqc:query	3	1	1136					0	t	t	t	1	2026-02-20 11:23:45	1	2026-08-14 01:49:42	0
1138	来料检验创建	mes:qc-iqc:create	3	2	1136					0	t	t	t	1	2026-02-20 11:23:45	1	2026-08-14 01:49:42	0
1139	来料检验更新	mes:qc-iqc:update	3	3	1136					0	t	t	t	1	2026-02-20 11:23:45	1	2026-08-14 01:49:42	0
1140	来料检验删除	mes:qc-iqc:delete	3	4	1136					0	t	t	t	1	2026-02-20 11:23:45	1	2026-08-14 01:49:42	0
1141	来料检验导出	mes:qc-iqc:export	3	5	1136					0	t	t	t	1	2026-02-20 11:23:45	1	2026-08-14 01:49:42	0
1143	过程检验查询	mes:qc-ipqc:query	3	1	1142					0	t	t	t	1	2026-02-22 07:01:08	1	2026-08-14 01:49:42	0
1144	过程检验创建	mes:qc-ipqc:create	3	2	1142					0	t	t	t	1	2026-02-22 07:01:08	1	2026-08-14 01:49:42	0
1145	过程检验更新	mes:qc-ipqc:update	3	3	1142					0	t	t	t	1	2026-02-22 07:01:08	1	2026-08-14 01:49:42	0
1740	投票更新	cms:vote:update	3	3	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1146	过程检验删除	mes:qc-ipqc:delete	3	4	1142					0	t	t	t	1	2026-02-22 07:01:08	1	2026-08-14 01:49:42	0
1147	过程检验导出	mes:qc-ipqc:export	3	5	1142					0	t	t	t	1	2026-02-22 07:01:08	1	2026-08-14 01:49:42	0
1149	出货检验查询	mes:qc-oqc:query	3	1	1148					0	t	t	t	1	2026-02-22 06:55:53	1	2026-08-14 01:49:42	0
1150	出货检验创建	mes:qc-oqc:create	3	2	1148					0	t	t	t	1	2026-02-22 06:55:53	1	2026-08-14 01:49:42	0
1151	出货检验更新	mes:qc-oqc:update	3	3	1148					0	t	t	t	1	2026-02-22 06:55:53	1	2026-08-14 01:49:42	0
1152	出货检验删除	mes:qc-oqc:delete	3	4	1148					0	t	t	t	1	2026-02-22 06:55:53	1	2026-08-14 01:49:42	0
1153	出货检验导出	mes:qc-oqc:export	3	5	1148					0	t	t	t	1	2026-02-22 06:55:53	1	2026-08-14 01:49:42	0
1155	退货检验查询	mes:qc-rqc:query	3	1	1154					0	t	t	t	1	2026-02-22 06:43:25	1	2026-08-14 01:49:42	0
1156	退货检验创建	mes:qc-rqc:create	3	2	1154					0	t	t	t	1	2026-02-22 06:43:25	1	2026-08-14 01:49:42	0
1157	退货检验更新	mes:qc-rqc:update	3	3	1154					0	t	t	t	1	2026-02-22 06:43:25	1	2026-08-14 01:49:42	0
1158	退货检验删除	mes:qc-rqc:delete	3	4	1154					0	t	t	t	1	2026-02-22 06:43:25	1	2026-08-14 01:49:42	0
1159	退货检验导出	mes:qc-rqc:export	3	5	1154					0	t	t	t	1	2026-02-22 06:43:25	1	2026-08-14 01:49:42	0
1161	待检任务查询	mes:qc-pending-inspect:query	3	1	1160					0	t	t	t	1	2026-02-23 07:15:41	1	2026-08-14 01:49:42	0
1162	生产管理		1	50	959	pro	ep:management			0	t	t	t	1	2026-02-17 11:39:58	1	2026-08-14 01:49:42	0
1164	工序查询	mes:pro-process:query	3	1	1163					0	t	t	t	1	2026-02-17 11:39:58	1	2026-08-14 01:49:42	0
1165	工序创建	mes:pro-process:create	3	2	1163					0	t	t	t	1	2026-02-17 11:39:58	1	2026-08-14 01:49:42	0
1166	工序更新	mes:pro-process:update	3	3	1163					0	t	t	t	1	2026-02-17 11:39:58	1	2026-08-14 01:49:42	0
1167	工序删除	mes:pro-process:delete	3	4	1163					0	t	t	t	1	2026-02-17 11:39:58	1	2026-08-14 01:49:42	0
1168	工序导出	mes:pro-process:export	3	5	1163					0	t	t	t	1	2026-02-17 11:39:58	1	2026-08-14 01:49:42	0
1170	工艺路线查询	mes:pro-route:query	3	1	1169					0	t	t	t	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
1171	工艺路线创建	mes:pro-route:create	3	2	1169					0	t	t	t	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
1172	工艺路线更新	mes:pro-route:update	3	3	1169					0	t	t	t	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
1173	工艺路线删除	mes:pro-route:delete	3	4	1169					0	t	t	t	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
1174	工艺路线导出	mes:pro-route:export	3	5	1169					0	t	t	t	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0
1176	安灯记录查询	mes:pro-andon-record:query	3	1	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1177	安灯记录创建	mes:pro-andon-record:create	3	2	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1178	安灯记录更新	mes:pro-andon-record:update	3	3	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1179	安灯记录删除	mes:pro-andon-record:delete	3	4	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1180	安灯记录导出	mes:pro-andon-record:export	3	5	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1181	安灯配置查询	mes:pro-andon-config:query	3	6	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1182	安灯配置创建	mes:pro-andon-config:create	3	7	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1183	安灯配置更新	mes:pro-andon-config:update	3	8	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1184	安灯配置删除	mes:pro-andon-config:delete	3	9	1175					0	t	t	t	1	2026-02-21 00:24:18	1	2026-08-14 01:49:42	0
1185	仓库管理		1	20	959	wm	ep:box			0	t	t	t	1	2026-02-17 15:37:58	1	2026-08-14 01:49:42	0
1187	仓库查询	mes:wm-warehouse:query	3	1	1186					0	t	t	t	1	2026-02-17 15:37:58	1	2026-08-14 01:49:42	0
1188	仓库创建	mes:wm-warehouse:create	3	2	1186					0	t	t	t	1	2026-02-17 15:37:58	1	2026-08-14 01:49:42	0
1189	仓库更新	mes:wm-warehouse:update	3	3	1186					0	t	t	t	1	2026-02-17 15:37:58	1	2026-08-14 01:49:42	0
1190	仓库删除	mes:wm-warehouse:delete	3	4	1186					0	t	t	t	1	2026-02-17 15:37:58	1	2026-08-14 01:49:42	0
1192	库存台账查询	mes:wm-material-stock:query	3	1	1191					0	t	t	t	1	2026-02-20 01:02:36	1	2026-08-14 01:49:42	0
1193	库存台账创建	mes:wm-material-stock:create	3	2	1191					0	t	t	t	1	2026-02-20 01:02:37	1	2026-08-14 01:49:42	0
1194	库存台账更新	mes:wm-material-stock:update	3	3	1191					0	t	t	t	1	2026-02-20 01:02:37	1	2026-08-14 01:49:42	0
1195	库存台账删除	mes:wm-material-stock:delete	3	4	1191					0	t	t	t	1	2026-02-20 01:02:37	1	2026-08-14 01:49:42	0
1196	库存台账导出	mes:wm-material-stock:export	3	5	1191					0	t	t	t	1	2026-02-20 01:02:37	1	2026-08-14 01:49:42	0
1198	到货通知单查询	mes:wm-arrival-notice:query	3	1	1197					0	t	t	t	1	2026-02-22 09:11:05	1	2026-08-14 01:49:42	0
1199	到货通知单创建	mes:wm-arrival-notice:create	3	2	1197					0	t	t	t	1	2026-02-22 09:11:05	1	2026-08-14 01:49:42	0
1200	到货通知单更新	mes:wm-arrival-notice:update	3	3	1197					0	t	t	t	1	2026-02-22 09:11:05	1	2026-08-14 01:49:42	0
1201	到货通知单删除	mes:wm-arrival-notice:delete	3	4	1197					0	t	t	t	1	2026-02-22 09:11:05	1	2026-08-14 01:49:42	0
1202	到货通知单导出	mes:wm-arrival-notice:export	3	5	1197					0	t	t	t	1	2026-02-22 09:11:05	1	2026-08-14 01:49:42	0
1204	采购入库单查询	mes:wm-item-receipt:query	3	1	1203					0	t	t	t	1	2026-02-22 10:23:22	1	2026-08-14 01:49:42	0
1205	采购入库单创建	mes:wm-item-receipt:create	3	2	1203					0	t	t	t	1	2026-02-22 10:23:22	1	2026-08-14 01:49:42	0
1206	采购入库单更新	mes:wm-item-receipt:update	3	3	1203					0	t	t	t	1	2026-02-22 10:23:22	1	2026-08-14 01:49:42	0
1207	采购入库单删除	mes:wm-item-receipt:delete	3	4	1203					0	t	t	t	1	2026-02-22 10:23:22	1	2026-08-14 01:49:42	0
1208	采购入库单导出	mes:wm-item-receipt:export	3	5	1203					0	t	t	t	1	2026-02-22 10:23:22	1	2026-08-14 01:49:42	0
1209	采购入库单完成	mes:wm-item-receipt:finish	3	6	1203					0	t	t	t	1	2026-02-22 10:23:22	1	2026-08-14 01:49:42	0
1211	领料出库单查询	mes:wm-product-issue:query	3	1	1210				\N	0	t	t	t	1	2026-02-26 15:53:24	1	2026-08-14 01:49:42	0
1212	领料出库单新增	mes:wm-product-issue:create	3	2	1210				\N	0	t	t	t	1	2026-02-26 15:53:24	1	2026-08-14 01:49:42	0
1213	领料出库单修改	mes:wm-product-issue:update	3	3	1210				\N	0	t	t	t	1	2026-02-26 15:53:24	1	2026-08-14 01:49:42	0
1214	领料出库单删除	mes:wm-product-issue:delete	3	4	1210				\N	0	t	t	t	1	2026-02-26 15:53:24	1	2026-08-14 01:49:42	0
1215	领料出库单导出	mes:wm-product-issue:export	3	5	1210				\N	0	t	t	t	1	2026-02-26 15:53:24	1	2026-08-14 01:49:42	0
1216	领料出库单完成	mes:wm-product-issue:finish	3	6	1210				\N	0	t	t	t	1	2026-02-26 15:53:24	1	2026-08-14 01:49:42	0
1218	产品入库单查询	mes:wm-product-receipt:query	3	1	1217				\N	0	t	t	t	1	2026-03-01 04:03:25	1	2026-08-14 01:49:42	0
1219	产品入库单新增	mes:wm-product-receipt:create	3	2	1217				\N	0	t	t	t	1	2026-03-01 04:03:25	1	2026-08-14 01:49:42	0
1220	产品入库单修改	mes:wm-product-receipt:update	3	3	1217				\N	0	t	t	t	1	2026-03-01 04:03:25	1	2026-08-14 01:49:42	0
1221	产品入库单删除	mes:wm-product-receipt:delete	3	4	1217				\N	0	t	t	t	1	2026-03-01 04:03:25	1	2026-08-14 01:49:42	0
1222	产品入库单导出	mes:wm-product-receipt:export	3	5	1217				\N	0	t	t	t	1	2026-03-01 04:03:25	1	2026-08-14 01:49:42	0
1223	产品入库单完成	mes:wm-product-receipt:finish	3	6	1217				\N	0	t	t	t	1	2026-03-01 04:03:25	1	2026-08-14 01:49:42	0
1225	供应商退货单查询	mes:wm-return-vendor:query	3	1	1224				\N	0	t	t	t	1	2026-02-28 09:47:48	1	2026-08-14 01:49:42	0
1226	供应商退货单新增	mes:wm-return-vendor:create	3	2	1224				\N	0	t	t	t	1	2026-02-28 09:47:48	1	2026-08-14 01:49:42	0
1227	供应商退货单修改	mes:wm-return-vendor:update	3	3	1224				\N	0	t	t	t	1	2026-02-28 09:47:48	1	2026-08-14 01:49:42	0
1228	供应商退货单删除	mes:wm-return-vendor:delete	3	4	1224				\N	0	t	t	t	1	2026-02-28 09:47:48	1	2026-08-14 01:49:42	0
1229	供应商退货单导出	mes:wm-return-vendor:export	3	5	1224				\N	0	t	t	t	1	2026-02-28 09:47:48	1	2026-08-14 01:49:42	0
1230	供应商退货单状态变更	mes:wm-return-vendor:update-status	3	6	1224				\N	0	t	t	t	1	2026-02-28 09:47:48	1	2026-08-14 01:49:42	0
1232	生产退料单查询	mes:wm-return-issue:query	3	1	1231				\N	0	t	t	t	1	2026-02-28 14:11:04	1	2026-08-14 01:49:42	0
1233	生产退料单新增	mes:wm-return-issue:create	3	2	1231				\N	0	t	t	t	1	2026-02-28 14:11:04	1	2026-08-14 01:49:42	0
1234	生产退料单修改	mes:wm-return-issue:update	3	3	1231				\N	0	t	t	t	1	2026-02-28 14:11:04	1	2026-08-14 01:49:42	0
1235	生产退料单删除	mes:wm-return-issue:delete	3	4	1231				\N	0	t	t	t	1	2026-02-28 14:11:04	1	2026-08-14 01:49:42	0
1236	生产退料单导出	mes:wm-return-issue:export	3	5	1231				\N	0	t	t	t	1	2026-02-28 14:11:04	1	2026-08-14 01:49:42	0
1237	生产退料单执行	mes:wm-return-issue:finish	3	6	1231					0	t	t	t	1	2026-02-28 14:11:04	1	2026-08-14 01:49:42	0
1239	销售退货单查询	mes:wm-return-sales:query	3	1	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1240	销售退货单新增	mes:wm-return-sales:create	3	2	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1241	销售退货单修改	mes:wm-return-sales:update	3	3	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1242	销售退货单删除	mes:wm-return-sales:delete	3	4	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1243	销售退货单导出	mes:wm-return-sales:export	3	5	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1244	销售退货单提交	mes:wm-return-sales:submit	3	6	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1245	销售退货单完成退货	mes:wm-return-sales:finish	3	7	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1246	销售退货单执行上架	mes:wm-return-sales:stock	3	8	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1247	销售退货单取消	mes:wm-return-sales:cancel	3	9	1238				\N	0	t	t	t	1	2026-03-01 10:31:35	1	2026-08-14 01:49:42	0
1249	杂项出库查询	mes:wm-misc-issue:query	3	1	1248				\N	0	t	t	t	1	2026-03-02 14:33:34	1	2026-08-14 01:49:42	0
1250	杂项出库新增	mes:wm-misc-issue:create	3	2	1248				\N	0	t	t	t	1	2026-03-02 14:33:34	1	2026-08-14 01:49:42	0
1251	杂项出库修改	mes:wm-misc-issue:update	3	3	1248				\N	0	t	t	t	1	2026-03-02 14:33:34	1	2026-08-14 01:49:42	0
1252	杂项出库删除	mes:wm-misc-issue:delete	3	4	1248				\N	0	t	t	t	1	2026-03-02 14:33:34	1	2026-08-14 01:49:42	0
1253	杂项出库导出	mes:wm-misc-issue:export	3	5	1248				\N	0	t	t	t	1	2026-03-02 14:33:34	1	2026-08-14 01:49:42	0
1254	杂项出库执行	mes:wm-misc-issue:finish	3	6	1248				\N	0	t	t	t	1	2026-03-02 14:33:34	1	2026-08-14 01:49:42	0
1256	查询发货通知	mes:wm-sales-notice:query	3	1	1255					0	t	t	t	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0
1257	创建发货通知	mes:wm-sales-notice:create	3	2	1255					0	t	t	t	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0
1258	更新发货通知	mes:wm-sales-notice:update	3	3	1255					0	t	t	t	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0
1259	删除发货通知	mes:wm-sales-notice:delete	3	4	1255					0	t	t	t	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0
1260	导出发货通知	mes:wm-sales-notice:export	3	5	1255					0	t	t	t	1	2026-03-30 08:54:30	1	2026-08-14 01:49:42	0
1262	外协入库单查询	mes:wm-outsource-receipt:query	3	1	1261				\N	0	t	t	t	1	2026-03-31 15:36:37	1	2026-08-14 01:49:42	0
1263	外协入库单新增	mes:wm-outsource-receipt:create	3	2	1261				\N	0	t	t	t	1	2026-03-31 15:36:37	1	2026-08-14 01:49:42	0
1264	外协入库单修改	mes:wm-outsource-receipt:update	3	3	1261				\N	0	t	t	t	1	2026-03-31 15:36:37	1	2026-08-14 01:49:42	0
1265	外协入库单删除	mes:wm-outsource-receipt:delete	3	4	1261				\N	0	t	t	t	1	2026-03-31 15:36:37	1	2026-08-14 01:49:42	0
1266	外协入库单导出	mes:wm-outsource-receipt:export	3	5	1261				\N	0	t	t	t	1	2026-03-31 15:36:37	1	2026-08-14 01:49:42	0
1267	外协入库单完成	mes:wm-outsource-receipt:finish	3	6	1261				\N	0	t	t	t	1	2026-03-31 15:36:37	1	2026-08-14 01:49:42	0
1269	外协发料单查询	mes:wm-outsource-issue:query	3	1	1268				\N	0	t	t	t	1	2026-03-02 14:36:04	1	2026-08-14 01:49:42	0
1270	外协发料单新增	mes:wm-outsource-issue:create	3	2	1268				\N	0	t	t	t	1	2026-03-02 14:36:04	1	2026-08-14 01:49:42	0
1271	外协发料单修改	mes:wm-outsource-issue:update	3	3	1268				\N	0	t	t	t	1	2026-03-02 14:36:04	1	2026-08-14 01:49:42	0
1272	外协发料单删除	mes:wm-outsource-issue:delete	3	4	1268				\N	0	t	t	t	1	2026-03-02 14:36:04	1	2026-08-14 01:49:42	0
1273	外协发料单导出	mes:wm-outsource-issue:export	3	5	1268				\N	0	t	t	t	1	2026-03-02 14:36:04	1	2026-08-14 01:49:42	0
1274	外协发料单执行出库	mes:wm-outsource-issue:execute	3	6	1268				\N	0	t	t	t	1	2026-03-02 14:36:04	1	2026-08-14 01:49:42	0
1276	杂项入库查询	mes:wm:misc-receipt:query	3	1	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1277	杂项入库创建	mes:wm:misc-receipt:create	3	2	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1278	杂项入库更新	mes:wm:misc-receipt:update	3	3	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1279	杂项入库删除	mes:wm:misc-receipt:delete	3	4	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1280	杂项入库提交	mes:wm:misc-receipt:submit	3	5	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1281	杂项入库执行	mes:wm:misc-receipt:finish	3	6	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1282	杂项入库取消	mes:wm:misc-receipt:cancel	3	7	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1283	杂项入库导出	mes:wm:misc-receipt:export	3	8	1275				\N	0	t	t	t	1	2026-03-03 07:17:50	1	2026-08-14 01:49:42	0
1285	SN 码查询	mes:wm-sn:query	3	1	1284				\N	0	t	t	t	1	2026-03-05 01:30:21	1	2026-08-14 01:49:42	0
1286	SN 码生成	mes:wm-sn:create	3	2	1284				\N	0	t	t	t	1	2026-03-05 01:30:21	1	2026-08-14 01:49:42	0
1287	SN 码删除	mes:wm-sn:delete	3	4	1284				\N	0	t	t	t	1	2026-03-05 01:30:21	1	2026-08-14 01:49:42	0
1288	SN 码导出	mes:wm-sn:export	3	5	1284				\N	0	t	t	t	1	2026-03-05 01:30:21	1	2026-08-14 01:49:42	0
1290	条码配置查询	mes:wm-barcode-config:query	3	1	1289					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1291	条码配置创建	mes:wm-barcode-config:create	3	2	1289					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1292	条码配置更新	mes:wm-barcode-config:update	3	3	1289					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1293	条码配置删除	mes:wm-barcode-config:delete	3	4	1289					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1295	条码清单查询	mes:wm-barcode:query	3	1	1294					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1296	条码清单创建	mes:wm-barcode:create	3	2	1294					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1297	条码清单更新	mes:wm-barcode:update	3	3	1294					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1298	条码清单删除	mes:wm-barcode:delete	3	4	1294					0	t	t	t	1	2026-03-05 14:37:20	1	2026-08-14 01:49:42	0
1299	条码清单导出	mes:wm-barcode:export	3	5	1294					0	t	t	t	1	2026-03-07 02:08:17	1	2026-08-14 01:49:42	0
1301	装箱管理查询	mes:wm-package:query	3	1	1300				\N	0	t	t	t	1	2026-03-08 02:05:46	1	2026-08-14 01:49:42	0
1302	装箱管理新增	mes:wm-package:create	3	2	1300				\N	0	t	t	t	1	2026-03-08 02:05:46	1	2026-08-14 01:49:42	0
1303	装箱管理修改	mes:wm-package:update	3	3	1300				\N	0	t	t	t	1	2026-03-08 02:05:46	1	2026-08-14 01:49:42	0
1304	装箱管理删除	mes:wm-package:delete	3	4	1300				\N	0	t	t	t	1	2026-03-08 02:05:46	1	2026-08-14 01:49:42	0
1306	调拨单查询	mes:wm-transfer:query	3	1	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1307	调拨单新增	mes:wm-transfer:create	3	2	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1308	调拨单修改	mes:wm-transfer:update	3	3	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1309	调拨单删除	mes:wm-transfer:delete	3	4	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1310	调拨单导出	mes:wm-transfer:export	3	5	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1311	调拨单提交	mes:wm-transfer:submit	3	6	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1312	调拨单确认	mes:wm-transfer:confirm	3	7	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1313	调拨单完成	mes:wm-transfer:finish	3	8	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1314	调拨单取消	mes:wm-transfer:cancel	3	9	1305					0	t	t	t	1	2026-03-08 11:55:25	1	2026-08-14 01:49:42	0
1315	库存盘点		1	13	1185	stock-taking	ep:circle-check-filled			0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1317	盘点方案查询	mes:wm-stock-taking-plan:query	3	1	1316					0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1318	盘点方案创建	mes:wm-stock-taking-plan:create	3	2	1316					0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1319	盘点方案更新	mes:wm-stock-taking-plan:update	3	3	1316					0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1320	盘点方案删除	mes:wm-stock-taking-plan:delete	3	4	1316					0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1321	盘点方案导出	mes:wm-stock-taking-plan:export	3	5	1316					0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1323	盘点任务查询	mes:wm-stock-taking-task:query	3	1	1322				\N	0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1324	盘点任务创建	mes:wm-stock-taking-task:create	3	2	1322				\N	0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1325	盘点任务更新	mes:wm-stock-taking-task:update	3	3	1322				\N	0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1326	盘点任务删除	mes:wm-stock-taking-task:delete	3	4	1322				\N	0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1327	盘点任务导出	mes:wm-stock-taking-task:export	3	5	1322				\N	0	t	t	t	1	2026-03-09 00:00:00	1	2026-08-14 01:49:42	0
1329	批次追溯查询	mes:wm-batch:query	3	1	1328				\N	0	t	t	t	1	2026-03-14 06:59:25	1	2026-08-14 01:49:42	0
1331	报告审批	mes:pro-feedback:approve	3	6	1110					0	t	t	t	1	2026-03-19 08:51:16	1	2026-08-14 01:49:42	0
1333	查询销售出库	mes:wm-product-sales:query	3	1	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1334	创建销售出库	mes:wm-product-sales:create	3	2	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1335	更新销售出库	mes:wm-product-sales:update	3	3	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1336	删除销售出库	mes:wm-product-sales:delete	3	4	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1337	导出销售出库	mes:wm-product-sales:export	3	5	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1338	提交销售出库	mes:wm-product-sales:submit	3	6	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1339	执行拣货	mes:wm-product-sales:stock	3	7	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1340	填写运单	mes:wm-product-sales:shipping	3	8	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1341	执行出库	mes:wm-product-sales:finish	3	9	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1342	取消销售出库	mes:wm-product-sales:cancel	3	10	1332					0	t	t	t		2026-03-30 10:37:08		2026-08-14 01:49:42	0
1344	工作记录查询	mes:pro-workrecord:query	3	1	1343					0	t	t	t	1	2026-04-05 14:08:44	1	2026-08-14 01:49:42	0
1345	工作记录导出	mes:pro-workrecord:export	3	2	1343					0	t	t	t	1	2026-04-05 14:08:44	1	2026-08-14 01:49:42	0
1346	上工下工	mes:pro-workrecord:clock	3	3	1343					0	t	t	t	1	2026-04-05 14:08:44	1	2026-08-14 01:49:42	0
1349	基础数据		1	6	1348	md	ep:files			0	t	t	t	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0
1351	仓库查询	wms:warehouse:query	3	1	1350					0	t	t	t	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0
1352	仓库创建	wms:warehouse:create	3	2	1350					0	t	t	t	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0
1353	仓库更新	wms:warehouse:update	3	3	1350					0	t	t	t	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0
1354	仓库删除	wms:warehouse:delete	3	4	1350					0	t	t	t	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0
1356	品牌查询	wms:item-brand:query	3	1	1355					0	t	t	t	1	2026-05-10 01:43:12	1	2026-08-14 01:49:42	0
1357	品牌创建	wms:item-brand:create	3	2	1355					0	t	t	t	1	2026-05-10 01:43:12	1	2026-08-14 01:49:42	0
1358	品牌更新	wms:item-brand:update	3	3	1355					0	t	t	t	1	2026-05-10 01:43:12	1	2026-08-14 01:49:42	0
1359	品牌删除	wms:item-brand:delete	3	4	1355					0	t	t	t	1	2026-05-10 01:43:12	1	2026-08-14 01:49:42	0
1360	品牌导出	wms:item-brand:export	3	5	1355					0	t	t	t	1	2026-05-10 01:43:12	1	2026-08-14 01:49:42	0
1361	仓库导出	wms:warehouse:export	3	5	1350					0	t	t	t	1	2026-05-10 02:42:47	1	2026-08-14 01:49:42	0
1363	分类查询	wms:item-category:query	3	1	1362				\N	0	t	t	t	1	2026-05-10 07:14:18	1	2026-08-14 01:49:42	0
1364	分类创建	wms:item-category:create	3	2	1362				\N	0	t	t	t	1	2026-05-10 07:14:18	1	2026-08-14 01:49:42	0
1365	分类更新	wms:item-category:update	3	3	1362				\N	0	t	t	t	1	2026-05-10 07:14:18	1	2026-08-14 01:49:42	0
1366	分类删除	wms:item-category:delete	3	4	1362				\N	0	t	t	t	1	2026-05-10 07:14:18	1	2026-08-14 01:49:42	0
1368	商品查询	wms:item:query	3	1	1367				\N	0	t	t	t	1	2026-05-10 09:15:34	1	2026-08-14 01:49:42	0
1369	商品创建	wms:item:create	3	2	1367				\N	0	t	t	t	1	2026-05-10 09:15:34	1	2026-08-14 01:49:42	0
1370	商品更新	wms:item:update	3	3	1367				\N	0	t	t	t	1	2026-05-10 09:15:34	1	2026-08-14 01:49:42	0
1371	商品删除	wms:item:delete	3	4	1367				\N	0	t	t	t	1	2026-05-10 09:15:34	1	2026-08-14 01:49:42	0
1372	商品导出	wms:item:export	3	5	1367				\N	0	t	t	t	1	2026-05-10 09:15:34	1	2026-08-14 01:49:42	0
1374	往来企业查询	wms:merchant:query	3	1	1373				\N	0	t	t	t	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
1375	往来企业创建	wms:merchant:create	3	2	1373				\N	0	t	t	t	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
1376	往来企业更新	wms:merchant:update	3	3	1373				\N	0	t	t	t	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
1377	往来企业删除	wms:merchant:delete	3	4	1373				\N	0	t	t	t	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
1378	往来企业导出	wms:merchant:export	3	5	1373				\N	0	t	t	t	1	2026-05-10 15:26:09	1	2026-08-14 01:49:42	0
1379	库存管理		1	5	1348	inventory	ep:box			0	t	t	t	1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0
1381	库存统计查询	wms:inventory:query	3	1	1380				\N	0	t	t	t	1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0
1383	库存流水查询	wms:inventory-history:query	3	1	1382				\N	0	t	t	t	1	2026-05-10 17:51:46	1	2026-08-14 01:49:42	0
1385	入库单查询	wms:receipt-order:query	3	1	1384				\N	0	t	t	t	1	2026-05-11 11:58:58	1	2026-08-14 01:49:42	0
1386	入库单创建	wms:receipt-order:create	3	2	1384				\N	0	t	t	t	1	2026-05-11 11:58:58	1	2026-08-14 01:49:42	0
1387	入库单更新	wms:receipt-order:update	3	3	1384				\N	0	t	t	t	1	2026-05-11 11:58:58	1	2026-08-14 01:49:42	0
1388	入库单删除	wms:receipt-order:delete	3	4	1384				\N	0	t	t	t	1	2026-05-11 11:58:58	1	2026-08-14 01:49:42	0
1389	入库单完成入库	wms:receipt-order:complete	3	5	1384				\N	0	t	t	t	1	2026-05-11 11:58:58	1	2026-08-14 01:49:42	0
1390	入库单作废	wms:receipt-order:cancel	3	6	1384				\N	0	t	t	t	1	2026-05-11 11:58:58	1	2026-08-14 01:49:42	0
1391	入库单导出	wms:receipt-order:export	3	7	1384				\N	0	t	t	t	1	2026-05-11 16:58:02	1	2026-08-14 01:49:42	0
1394	出库单查询	wms:shipment-order:query	3	1	1393				\N	0	t	t	t	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
1395	出库单创建	wms:shipment-order:create	3	2	1393				\N	0	t	t	t	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
1396	出库单更新	wms:shipment-order:update	3	3	1393				\N	0	t	t	t	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
1397	出库单删除	wms:shipment-order:delete	3	4	1393				\N	0	t	t	t	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
1398	出库单完成出库	wms:shipment-order:complete	3	5	1393				\N	0	t	t	t	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
1399	出库单作废	wms:shipment-order:cancel	3	6	1393				\N	0	t	t	t	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
1400	出库单导出	wms:shipment-order:export	3	7	1393				\N	0	t	t	t	1	2026-05-12 17:48:35	1	2026-08-14 01:49:42	0
1402	移库单查询	wms:movement-order:query	3	1	1401		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1403	移库单创建	wms:movement-order:create	3	2	1401		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1404	移库单更新	wms:movement-order:update	3	3	1401		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1405	移库单删除	wms:movement-order:delete	3	4	1401		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1406	移库单完成移库	wms:movement-order:complete	3	5	1401		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1407	移库单作废	wms:movement-order:cancel	3	6	1401		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1408	移库单导出	wms:movement-order:export	3	7	1401		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1410	盘库单查询	wms:check-order:query	3	1	1409		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1411	盘库单创建	wms:check-order:create	3	2	1409		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1412	盘库单更新	wms:check-order:update	3	3	1409		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1413	盘库单删除	wms:check-order:delete	3	4	1409		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1414	盘库单完成盘库	wms:check-order:complete	3	5	1409		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1415	盘库单作废	wms:check-order:cancel	3	6	1409		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1416	盘库单导出	wms:check-order:export	3	7	1409		#	\N	\N	0	t	t	t	1	2026-05-13 01:23:11	1	2026-08-14 01:49:42	0
1418	IM 即时通讯		1	501	0	/im	ep:chat-dot-round	\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	1	2026-09-02 18:42:01	0
1419	数据统计	im:manager:statistics:query	2	10	1418	statistics	ep:trend-charts	im/manager/statistics/index	ImStatistics	0	t	t	t	admin	2026-04-30 09:11:20	1	2026-08-14 01:49:42	0
1420	好友申请	im:manager:friend-request:query	2	20	1456	friend-request	ep:document	im/manager/friend/request/index	ImFriendRequest	0	t	t	t	1	2026-05-05 11:15:48	1	2026-08-14 01:49:42	0
1421	好友列表	im:manager:friend:list	2	10	1456	friend	ep:user	im/manager/friend/index	ImFriend	0	t	t	t	admin	2026-04-30 09:11:20	1	2026-08-14 01:49:42	0
1422	好友查询	im:manager:friend:query	3	10	1421			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1423	好友消息	im:manager:message:private:list	2	30	1456	message	ep:chat-dot-square	im/manager/message/private/index	ImPrivateMessage	0	t	t	t	admin	2026-04-30 09:11:20	1	2026-08-14 01:49:42	0
1424	私聊消息查询	im:manager:message:query	3	10	1423			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1425	群聊列表	im:manager:group:list	2	10	1457	list	ep:user-filled	im/manager/group/index	ImGroup	0	t	t	t	admin	2026-04-30 09:11:20	1	2026-08-14 01:49:42	0
1426	群组查询	im:manager:group:query	3	10	1425			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1427	群组封禁/解封	im:manager:group:ban	3	20	1425			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1428	群聊申请	im:manager:group-request:query	2	20	1457	request	ep:document	im/manager/group/request/index	ImGroupRequest	0	t	t	t	1	2026-05-07 00:31:35	1	2026-08-14 01:49:42	0
1429	群聊消息	im:manager:message:group:list	2	30	1457	message	ep:chat-line-round	im/manager/message/group/index	ImGroupMessage	0	t	t	t	admin	2026-04-30 09:11:20	1	2026-08-14 01:49:42	0
1430	群聊消息查询	im:manager:message:query	3	10	1429			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1431	敏感词管理	im:manager:sensitive-word:list	2	60	1418	sensitive-word	ep:warning	im/manager/sensitiveword/index	ImSensitiveWord	0	t	t	t	admin	2026-04-30 09:11:20	1	2026-08-14 01:49:42	0
1432	敏感词查询	im:manager:sensitive-word:query	3	10	1431			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1433	敏感词新增	im:manager:sensitive-word:create	3	20	1431			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1434	敏感词修改	im:manager:sensitive-word:update	3	30	1431			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1435	敏感词删除	im:manager:sensitive-word:delete	3	40	1431			\N	\N	0	t	t	t	admin	2026-04-30 09:11:20	admin	2026-08-14 01:49:42	0
1436	表情管理		1	70	1418	face	ep:magic-stick	\N	\N	0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1437	系统表情	im:manager:face-pack:list	2	10	1436	pack	ep:picture	im/manager/face/pack/index	ImManagerFacePack	0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1438	表情包查询	im:manager:face-pack:query	3	10	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1439	表情包创建	im:manager:face-pack:create	3	20	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1440	表情包修改	im:manager:face-pack:update	3	30	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1441	表情包删除	im:manager:face-pack:delete	3	40	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1442	表情图查询	im:manager:face-pack-item:query	3	50	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1443	表情图创建	im:manager:face-pack-item:create	3	60	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1444	表情图修改	im:manager:face-pack-item:update	3	70	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1445	表情图删除	im:manager:face-pack-item:delete	3	80	1437					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1446	用户表情	im:manager:face-user-item:list	2	20	1436	user-item	ep:user	im/manager/face/userItem/index	ImManagerFaceUserItem	0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1447	用户表情查询	im:manager:face-user-item:query	3	10	1446					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1448	用户表情删除	im:manager:face-user-item:delete	3	20	1446					0	t	t	t		2026-05-06 13:56:08		2026-08-14 01:49:42	0
1452	业绩目标查询	crm:performance-config:query	3	1	1451					0	t	t	t	1	2026-07-05 00:00:00	1	2026-08-14 01:49:42	0
1453	业绩目标创建	crm:performance-config:create	3	2	1451					0	t	t	t	1	2026-07-05 00:00:00	1	2026-08-14 01:49:42	0
1454	业绩目标更新	crm:performance-config:update	3	3	1451					0	t	t	t	1	2026-07-05 00:00:00	1	2026-08-14 01:49:42	0
1455	业绩目标删除	crm:performance-config:delete	3	4	1451					0	t	t	t	1	2026-07-05 00:00:00	1	2026-08-14 01:49:42	0
1456	私聊管理		1	20	1418	private	ep:chat-round	\N	\N	0	t	t	t	1	2026-05-07 00:40:35	1	2026-08-14 01:49:42	0
1457	群聊管理		1	30	1418	group	ep:chat-line-round	\N	\N	0	t	t	t	1	2026-05-07 00:40:35	1	2026-08-14 01:49:42	0
1458	通话记录		2	40	1418	rtc	ep:phone	im/manager/rtc/index	ImRtcCall	0	t	t	t	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1459	通话记录查询	im:manager:rtc:query	3	1	1458			\N	\N	0	t	t	t	admin	2026-05-18 03:36:12	admin	2026-08-14 01:49:42	0
1460	频道管理		1	90	1418	channel	ep:promotion	\N	\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1461	频道列表		2	1	1460	list	ep:promotion	im/manager/channel/list/index	ImChannel	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1741	投票删除	cms:vote:delete	3	4	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1462	频道查询	im:manager:channel:query	3	1	1461				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1463	频道创建	im:manager:channel:create	3	2	1461				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1464	频道修改	im:manager:channel:update	3	3	1461				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1465	频道删除	im:manager:channel:delete	3	4	1461				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1466	频道素材		2	2	1460	material	ep:document	im/manager/channel/material/index	ImChannelMaterial	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1467	素材查询	im:manager:channel-material:query	3	1	1466				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1468	素材创建	im:manager:channel-material:create	3	2	1466				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1469	素材修改	im:manager:channel-material:update	3	3	1466				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1470	素材删除	im:manager:channel-material:delete	3	4	1466				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1471	频道消息		2	3	1460	message	ep:message	im/manager/channel/message/index	ImChannelMessage	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1472	消息查询	im:manager:channel-message:query	3	1	1471				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1473	立即推送	im:manager:channel-message:send	3	2	1471				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1474	消息删除	im:manager:channel-message:delete	3	3	1471				\N	0	t	t	t	1	2026-05-18 13:14:34	1	2026-08-14 01:49:42	0
1475	解散群	im:manager:group:dissolve	3	21	1425				\N	0	t	t	t	1	2026-05-24 12:02:38	1	2026-08-14 01:49:42	0
1477	员工管理		1	20	1476	employee	ep:user-filled	\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1479	员工查询	hrm:employee:query	3	1	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1480	员工新增	hrm:employee:create	3	2	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1481	员工修改	hrm:employee:update	3	3	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1482	员工删除	hrm:employee:delete	3	4	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1483	员工导入	hrm:employee:import	3	5	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1484	员工导出	hrm:employee:export	3	6	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1486	招聘管理		1	10	1476	recruit	ep:suitcase	\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1488	职位查询	hrm:recruit:post:query	3	1	1487			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1489	职位新增	hrm:recruit:post:create	3	2	1487			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1490	职位修改	hrm:recruit:post:update	3	3	1487			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1492	候选人查询	hrm:recruit:candidate:query	3	1	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1493	候选人新增	hrm:recruit:candidate:create	3	2	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1494	候选人修改	hrm:recruit:candidate:update	3	3	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1495	候选人删除	hrm:recruit:candidate:delete	3	4	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1497	渠道查询	hrm:recruit:channel:query	3	1	1496			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1498	渠道新增	hrm:recruit:channel:create	3	2	1496			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1499	渠道修改	hrm:recruit:channel:update	3	3	1496			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1500	渠道删除	hrm:recruit:channel:delete	3	4	1496			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1501	面试查询	hrm:recruit:interview:query	3	5	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1502	面试新增	hrm:recruit:interview:create	3	6	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1503	面试修改	hrm:recruit:interview:update	3	7	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1504	面试删除	hrm:recruit:interview:delete	3	8	1491			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1505	招聘设置		1	30	1486	settings	ep:setting	\N	HrmRecruitSettings	0	t	t	t	admin	2026-07-18 10:11:55	admin	2026-08-14 01:49:42	0
1507	淘汰原因查询	hrm:recruit:config:query	3	1	1506			\N	\N	0	t	t	t	admin	2026-07-18 10:11:55	admin	2026-08-14 01:49:42	0
1508	淘汰原因修改	hrm:recruit:config:update	3	2	1506			\N	\N	0	t	t	t	admin	2026-07-18 10:11:55	admin	2026-08-14 01:49:42	0
1509	考勤管理		1	30	1476	attendance	ep:calendar	\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1511	打卡查询	hrm:attendance:clock:query	3	1	1510			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1512	打卡新增	hrm:attendance:clock:create	3	2	1510			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1513	打卡修改	hrm:attendance:clock:update	3	3	1510			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1514	打卡删除	hrm:attendance:clock:delete	3	4	1510			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1516	考勤组查询	hrm:attendance:group:query	3	1	1515			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1517	考勤组新增	hrm:attendance:group:create	3	2	1515			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1518	考勤组修改	hrm:attendance:group:update	3	3	1515			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1519	考勤组删除	hrm:attendance:group:delete	3	4	1515			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1520	考勤设置		1	40	1509	config	ep:setting	\N	HrmAttendanceConfig	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1522	请假记录查询	hrm:attendance:leave:query	3	1	1521			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1523	请假记录导出	hrm:attendance:leave:export	3	5	1521			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1525	月度汇总查询	hrm:attendance:statistics:query	3	1	1524			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1526	月度汇总导出	hrm:attendance:statistics:export	3	2	1524			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1528	节假日查询	hrm:attendance:holiday:query	3	1	1527			\N	\N	0	t	t	t	admin	2026-07-23 09:40:13	admin	2026-08-14 01:49:42	0
1529	节假日新增	hrm:attendance:holiday:create	3	2	1527			\N	\N	0	t	t	t	admin	2026-07-23 09:40:13	admin	2026-08-14 01:49:42	0
1530	节假日修改	hrm:attendance:holiday:update	3	3	1527			\N	\N	0	t	t	t	admin	2026-07-23 09:40:13	admin	2026-08-14 01:49:42	0
1531	节假日删除	hrm:attendance:holiday:delete	3	4	1527			\N	\N	0	t	t	t	admin	2026-07-23 09:40:13	admin	2026-08-14 01:49:42	0
1532	打卡导出	hrm:attendance:clock:export	3	5	1510			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1533	薪资管理		1	50	1476	salary	ep:money	\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1535	月度工资表查询	hrm:salary:month-record:query	3	1	1534			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1536	月度工资表新增	hrm:salary:month-record:create	3	2	1534			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1537	月度工资表修改	hrm:salary:month-record:update	3	3	1534			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1538	月度工资表删除	hrm:salary:month-record:delete	3	4	1534			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1539	月度工资表核算	hrm:salary:month-record:compute	3	5	1534			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1541	薪资档案查询	hrm:salary:employee-info:query	3	1	1540			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1542	定薪调薪	hrm:salary:employee-info:update	3	2	1540			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1543	调薪记录删除	hrm:salary:change-record:delete	3	3	1540			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1545	工资条查询	hrm:salary:slip:query	3	1	1544			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1546	工资条发放	hrm:salary:slip:create	3	2	1544			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1547	工资条修改	hrm:salary:slip:update	3	3	1544			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1548	工资条删除	hrm:salary:slip:delete	3	4	1544			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1550	薪资组查询	hrm:salary:group:query	3	1	1549			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1551	薪资组新增	hrm:salary:group:create	3	2	1549			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1552	薪资组修改	hrm:salary:group:update	3	3	1549			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1553	薪资组删除	hrm:salary:group:delete	3	4	1549			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1555	薪资项查询	hrm:salary:option:query	3	1	1554			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1556	薪资项新增	hrm:salary:option:create	3	2	1554			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1557	薪资项修改	hrm:salary:option:update	3	3	1554			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1558	薪资项删除	hrm:salary:option:delete	3	4	1554			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1560	计税规则查询	hrm:salary:tax-rule:query	3	1	1559			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1742	投票导出	cms:vote:export	3	5	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1561	计税规则新增	hrm:salary:tax-rule:create	3	2	1559			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1562	计税规则修改	hrm:salary:tax-rule:update	3	3	1559			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1563	计税规则删除	hrm:salary:tax-rule:delete	3	4	1559			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1564	薪资设置		1	50	1533	config	ep:setting	\N	HrmSalaryConfig	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1565	薪资设置查询	hrm:salary:config:query	3	1	1570			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1566	薪资设置修改	hrm:salary:config:update	3	2	1570			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1568	历史工资表查询	hrm:salary:month-record:query	3	1	1567			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1569	定薪调薪导入	hrm:salary:employee-info:import	3	5	1540			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1571	社保管理		1	40	1476	insurance	ep:umbrella	\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1573	社保表查询	hrm:insurance:month-record:query	3	1	1572			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1574	社保表新增	hrm:insurance:month-record:create	3	2	1572			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1575	社保表修改	hrm:insurance:month-record:update	3	3	1572			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1576	社保表删除	hrm:insurance:month-record:delete	3	4	1572			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1577	员工社保资料查询	hrm:insurance:employee-info:query	3	7	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1578	员工社保资料保存	hrm:insurance:employee-info:update	3	8	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1580	社保方案查询	hrm:insurance:scheme:query	3	1	1579			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1581	社保方案新增	hrm:insurance:scheme:create	3	2	1579			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1582	社保方案修改	hrm:insurance:scheme:update	3	3	1579			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1583	社保方案删除	hrm:insurance:scheme:delete	3	4	1579			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1584	社保配置		1	20	1571	config	ep:setting	\N	HrmInsuranceConfig	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1585	绩效管理		1	60	1476	performance	ep:histogram	\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1587	绩效计划查询	hrm:performance:plan:query	3	1	1586			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1588	绩效计划新增	hrm:performance:plan:create	3	2	1586			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1589	绩效计划修改	hrm:performance:plan:update	3	3	1586			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1590	绩效计划删除	hrm:performance:plan:delete	3	4	1586			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1591	KPI考核设置		1	30	1585	config	ep:setting	\N	HrmPerformanceConfig	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1593	考核模板查询	hrm:performance:assessment-template:query	3	1	1592			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1594	考核模板新增	hrm:performance:assessment-template:create	3	2	1592			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1595	考核模板修改	hrm:performance:assessment-template:update	3	3	1592			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1596	考核模板删除	hrm:performance:assessment-template:delete	3	4	1592			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1598	结果模板查询	hrm:performance:result-template:query	3	1	1597			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1599	结果模板新增	hrm:performance:result-template:create	3	2	1597			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1600	结果模板修改	hrm:performance:result-template:update	3	3	1597			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1601	结果模板删除	hrm:performance:result-template:delete	3	4	1597			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1603	绩效档案查询	hrm:performance:archive:query	3	1	1602			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1604	绩效档案删除	hrm:performance:archive:delete	3	2	1602			\N	\N	0	t	t	t	admin	2026-07-18 09:20:55	admin	2026-08-14 01:49:42	0
1605	档案附属资料查询	hrm:employee-lifecycle:query	3	7	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1606	档案附属资料修改	hrm:employee-lifecycle:update	3	8	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1607	档案附属资料删除	hrm:employee-lifecycle:delete	3	9	1478			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1608	员工设置查询	hrm:employee:config:query	3	1	1485			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1609	员工设置修改	hrm:employee:config:update	3	2	1485			\N	\N	0	t	t	t	admin	2026-07-18 09:22:43	admin	2026-08-14 01:49:42	0
1611	HR 工作台查询	hrm:home:hr-query	3	1	1610			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1613	团队工作台查询	hrm:home:team-query	3	1	1612			\N	\N	0	t	t	t	admin	2026-08-01 03:04:29	admin	2026-08-14 01:49:42	0
1619	绩效管理		1	60	1614	performance	ep:histogram	\N	HrmPortalPerformance	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1620	员工档案修改	hrm:portal:employee:update	3	1	1615			\N	\N	0	t	t	t	admin	2026-07-18 09:10:26	admin	2026-08-14 01:49:42	0
1621	员工请假申请	hrm:portal:attendance:leave	3	1	1618			\N	\N	0	t	t	t	admin	2026-07-18 09:10:26	admin	2026-08-14 01:49:42	0
1623	员工绩效操作	hrm:portal:performance:action	3	1	1622			\N	\N	0	t	t	t	admin	2026-07-18 09:10:26	admin	2026-08-14 01:49:42	0
1625	个人工作台查询	hrm:portal:query	3	1	1624			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1626	备忘新增	hrm:employee:personal-note:create	3	2	1624			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1627	备忘删除	hrm:employee:personal-note:delete	3	3	1624			\N	\N	0	t	t	t	admin	2026-07-11 16:03:58	admin	2026-08-14 01:49:42	0
1628	我的流程查询	bpm:process-instance:query	3	3	1618			\N	\N	0	t	t	t	admin	2026-07-18 09:10:26	admin	2026-08-14 01:49:42	0
1631	调薪模板查询	hrm:salary:change-template:query	3	1	1630			\N	\N	0	t	t	t	admin	2026-07-18 11:02:20	admin	2026-08-14 01:49:42	0
1632	调薪模板新增	hrm:salary:change-template:create	3	2	1630			\N	\N	0	t	t	t	admin	2026-07-18 11:02:20	admin	2026-08-14 01:49:42	0
1633	调薪模板修改	hrm:salary:change-template:update	3	3	1630			\N	\N	0	t	t	t	admin	2026-07-18 11:02:20	admin	2026-08-14 01:49:42	0
1634	调薪模板删除	hrm:salary:change-template:delete	3	4	1630			\N	\N	0	t	t	t	admin	2026-07-18 11:02:20	admin	2026-08-14 01:49:42	0
1636	组织员工查询	hrm:employee:query	3	1	1635			\N	\N	0	t	t	t	admin	2026-07-30 14:45:41	admin	2026-08-14 01:49:42	0
1637	CMS 内容管理		1	600	0	/cms	ep:document	\N	\N	0	t	t	t	admin	2026-07-04 13:06:36	1	2026-08-22 20:11:50	0
1638	站点设置		2	2	1804	site	ep:guide	cms/config/site/index	CmsSite	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1639	站点查询	cms:site:query	3	1	1638					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1640	站点创建	cms:site:create	3	2	1638					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1641	站点更新	cms:site:update	3	3	1638					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1642	站点删除	cms:site:delete	3	4	1638					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1643	站点导出	cms:site:export	3	5	1638					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1644	栏目管理		2	3	1801	channel	ep:folder-opened	cms/content/channel/index	CmsChannel	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1645	栏目查询	cms:channel:query	3	1	1644					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1646	栏目创建	cms:channel:create	3	2	1644					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1647	栏目更新	cms:channel:update	3	3	1644					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1648	栏目删除	cms:channel:delete	3	4	1644					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1649	栏目导出	cms:channel:export	3	5	1644					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1650	栏目整理树	cms:channel:tidy	3	6	1644					0	t	t	t	admin	2026-07-06 17:51:09	admin	2026-08-14 01:49:42	0
1651	模型设置		2	3	1804	model	ep:operation	cms/config/model/index	CmsModel	0	t	t	t	admin	2026-07-04 13:06:36	1	2026-08-17 15:23:38	0
1652	模型查询	cms:model:query	3	1	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1653	模型创建	cms:model:create	3	2	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1654	模型更新	cms:model:update	3	3	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1655	模型删除	cms:model:delete	3	4	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1656	模型导出	cms:model:export	3	5	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1657	模型字段查询	cms:model-field:query	3	6	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1658	模型字段创建	cms:model-field:create	3	7	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1659	模型字段更新	cms:model-field:update	3	8	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1660	模型字段删除	cms:model-field:delete	3	9	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1661	模型字段导出	cms:model-field:export	3	10	1651					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1662	文章管理		2	1	1801	article	ep:document-copy	cms/content/article/index	CmsArticle	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1663	文章查询	cms:article:query	3	1	1662					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1664	文章创建	cms:article:create	3	2	1662					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1665	文章更新	cms:article:update	3	3	1662					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1666	文章删除	cms:article:delete	3	4	1662					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1667	文章导出	cms:article:export	3	5	1662					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1668	标签管理		2	6	1801	tag	ep:collection-tag	cms/content/tag/index	CmsTag	0	t	t	t	admin	2026-07-04 13:06:36	1	2026-08-17 17:16:35	0
1669	标签查询	cms:tag:query	3	1	1668					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1670	标签创建	cms:tag:create	3	2	1668					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1671	标签更新	cms:tag:update	3	3	1668					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1672	标签删除	cms:tag:delete	3	4	1668					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1673	标签导出	cms:tag:export	3	5	1668					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1674	区块管理		2	4	1801	block-item	ep:grid	cms/content/block/item/index	CmsBlockItem	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-17 15:40:54	0
1675	内容块查询	cms:block:query	3	1	1831					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1676	内容块创建	cms:block:create	3	2	1831					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1677	内容块更新	cms:block:update	3	3	1831					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1678	内容块删除	cms:block:delete	3	4	1831					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1680	内容块项查询	cms:block-item:query	3	1	1674					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1681	内容块项创建	cms:block-item:create	3	2	1674					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1682	内容块项更新	cms:block-item:update	3	3	1674					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1683	内容块项删除	cms:block-item:delete	3	4	1674					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1685	内容块项排序	cms:block-item:update-order	3	6	1674					0	t	t	t	admin	2026-07-07 08:02:38	admin	2026-08-14 01:49:42	0
1695	生成管理		2	11	1801	statictask	ep:operation	cms/content/statictask/index	CmsStaticTask	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-25 09:56:19	0
1696	静态化任务查询	cms:static-task:query	3	1	1695					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1699	静态化任务删除	cms:static-task:delete	3	4	1695					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1701	静态化任务触发	cms:static-task:trigger	3	6	1695					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1702	静态化任务停止	cms:static-task:stop	3	7	1695					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1703	全文搜索		2	10	1801	search-index	ep:search	cms/content/search/index	CmsSearchIndex	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-25 09:56:19	0
1704	搜索索引查询	cms:search-index:query	3	1	1703					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1705	搜索索引重建	cms:search-index:rebuild	3	2	1703					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1706	搜索索引删除	cms:search-index:delete	3	3	1703					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1707	搜索索引导出	cms:search-index:export	3	4	1703					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1708	表单管理		2	7	1801	form	ep:tickets	cms/interaction/form/index	CmsFormSubmission	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-27 21:28:58	0
1709	表单查询	cms:form:query	3	1	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1710	表单创建	cms:form:create	3	2	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1711	表单更新	cms:form:update	3	3	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1712	表单删除	cms:form:delete	3	4	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1713	表单导出	cms:form:export	3	5	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1714	表单提交查询	cms:form-submission:query	3	6	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1715	表单提交创建	cms:form-submission:create	3	7	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1716	表单提交更新	cms:form-submission:update	3	8	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1717	表单提交删除	cms:form-submission:delete	3	9	1708					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1719	调查问卷		2	4	1802	survey	ep:document-checked	cms/interaction/survey/index	CmsSurvey	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-28 17:48:16	0
1720	问卷查询	cms:survey:query	3	1	1719					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1721	问卷创建	cms:survey:create	3	2	1719					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1722	问卷更新	cms:survey:update	3	3	1719					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1723	问卷删除	cms:survey:delete	3	4	1719					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1733	问卷记录查询	cms:survey-record:query	3	1	12153					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-09-05 21:15:08	0
1735	问卷记录删除	cms:survey-record:delete	3	3	12153					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-09-05 21:15:08	0
1736	问卷反馈导出	cms:survey-feedback:export	3	17	1719					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1737	投票管理		2	3	1802	vote	ep:checked	cms/interaction/vote/index	CmsVote	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-28 17:48:16	0
1738	投票查询	cms:vote:query	3	1	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1739	投票创建	cms:vote:create	3	2	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1743	投票记录查询	cms:vote-record:query	3	6	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1744	投票记录创建	cms:vote-record:create	3	7	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1745	投票记录删除	cms:vote-record:delete	3	8	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1746	投票记录导出	cms:vote-record:export	3	9	1737					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1747	留言管理		2	1	1802	message-board	ep:chat-line-square	cms/interaction/message-board/index	CmsMessageBoard	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-28 17:48:16	0
1748	留言查询	cms:message-board:query	3	1	1747					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1749	留言创建	cms:message-board:create	3	2	1747					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1750	留言更新	cms:message-board:update	3	3	1747					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1751	留言状态更新	cms:message-board:update-status	3	4	1747					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1752	留言删除	cms:message-board:delete	3	5	1747					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1754	留言类型查询	cms:message-board-type:query	3	1	1855					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1755	留言类型创建	cms:message-board-type:create	3	2	1855					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1756	留言类型更新	cms:message-board-type:update	3	3	1855					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1757	留言类型删除	cms:message-board-type:delete	3	4	1855					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1758	留言类型导出	cms:message-board-type:export	3	5	1855					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1759	访问分析		2	1	1808	visit	ep:data-line	cms/statistics/visit/index	CmsVisitAnalysis	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-09-12 22:36:57	0
1760	访问统计查询	cms:visit:query	3	1	1759					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1761	访问统计导出	cms:visit:export	3	2	1759					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1762	访问日志查询	cms:visit-log:query	3	3	1759					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1763	访问日志创建	cms:visit-log:create	3	4	1759					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1764	访问日志删除	cms:visit-log:delete	3	5	1759					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1765	访问日志导出	cms:visit-log:export	3	6	1759					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1766	采集管理		2	5	1802	collection	ep:connection	cms/content/collection/index	CmsCollection	0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-28 17:48:16	0
1767	采集查询	cms:collection:query	3	1	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1768	采集创建	cms:collection:create	3	2	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1769	采集更新	cms:collection:update	3	3	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1770	采集删除	cms:collection:delete	3	4	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1771	采集启动	cms:collection:start	3	5	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1772	采集暂停	cms:collection:pause	3	6	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1773	采集停止	cms:collection:stop	3	7	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1774	采集导出	cms:collection:export	3	8	1766					0	t	t	t	admin	2026-07-04 13:06:36	admin	2026-08-14 01:49:42	0
1779	采集预览	cms:collection:preview	3	9	1766					0	t	t	t	admin	2026-07-08 13:39:37	admin	2026-08-14 01:49:42	0
1781	安全词库		2	11	1804	word	ep:lock	cms/config/word/index	CmsWord	0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-26 16:27:34	0
1782	敏感词查询	cms:sensitive-word:query	3	1	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1783	敏感词创建	cms:sensitive-word:create	3	2	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1784	敏感词更新	cms:sensitive-word:update	3	3	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1785	敏感词删除	cms:sensitive-word:delete	3	4	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1787	易错词查询	cms:error-word:query	3	6	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1788	易错词创建	cms:error-word:create	3	7	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1789	易错词更新	cms:error-word:update	3	8	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1790	易错词删除	cms:error-word:delete	3	9	1781					0	t	t	t	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0
1798	首页		2	1	1800	index	ep:trend-charts	cms/statistics/workspace/index	CmsWorkspace	0	f	t	t	admin	2026-07-04 18:47:25	admin	2026-09-18 16:58:18	0
1799	首页查询	cms:workspace:query	3	1	1798					0	t	t	t	admin	2026-07-04 18:47:25	admin	2026-09-18 16:58:18	0
1800	工作台		1	0	1637	workspace	ep:monitor	\N	CmsWorkspaceGroup	0	f	t	f	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1801	内容管理		1	1	1637	content	ep:document	\N	CmsContentGroup	0	t	t	t	admin	2026-07-08 21:12:44	1	2026-08-17 15:23:05	0
1802	互动管理		1	2	1637	interaction	ep:chat-line-square	\N	CmsInteractionGroup	0	t	t	t	admin	2026-07-08 21:12:44	1	2026-08-17 15:23:10	0
1803	文件管理		1	3	1637	file	ep:files	\N	CmsFileGroup	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-22 19:03:21	0
1804	配置管理		1	4	1637	config	ep:setting	\N	CmsConfigGroup	0	t	t	t	admin	2026-07-08 21:12:44	1	2026-08-17 15:23:21	0
1805	全局设置		2	1	1804	global	ep:setting	cms/config/global/index	CmsGlobalConfig	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1806	全局设置查询	cms:config:query	3	1	1805					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1807	全局设置更新	cms:config:update	3	2	1805					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1808	统计报表		1	5	1637	stat	ep:data-analysis	\N	CmsStatGroup	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-09-18 16:26:21	0
1810	文章统计		2	3	1808	article	ep:histogram	cms/statistics/article/index	CmsArticleStatistics	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-09-12 22:30:28	0
1811	文章统计查询	cms:article-stat:query	3	1	1810					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1812	文章统计导出	cms:article-stat:export	3	2	1810					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1813	绩效统计		2	4	1808	performance	ep:trophy	cms/statistics/performance/index	CmsPerformanceStatistics	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-09-12 22:30:28	0
1814	绩效统计查询	cms:performance-stat:query	3	1	1813					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1815	绩效统计导出	cms:performance-stat:export	3	2	1813					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0
1816	HTML 文件		2	2	1803	html	ep:document	cms/file/html/index	CmsHtmlFile	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-25 09:56:19	0
1817	HTML 文件查询	cms:html-file:query	3	1	1816					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-22 20:12:52	0
1818	HTML 文件下载	cms:html-file:download	3	2	1816					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-22 20:12:52	0
1819	HTML 文件删除	cms:html-file:delete	3	3	1816					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-22 20:12:52	0
1820	HTML 文件更新	cms:html-file:update	3	4	1816					0	t	t	t	admin	2026-07-09 10:01:01	admin	2026-08-22 20:12:52	0
1821	上传文件		2	3	1803	upload-file	ep:upload	cms/file/upload/index	CmsUploadFile	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-25 09:56:19	0
1822	上传文件查询	cms:upload-file:query	3	1	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1823	上传文件创建	cms:upload-file:create	3	2	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1824	上传文件上传	cms:upload-file:upload	3	3	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1825	上传文件下载	cms:upload-file:download	3	4	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1826	上传文件删除	cms:upload-file:delete	3	5	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1827	上传文件重命名	cms:upload-file:update	3	6	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1828	上传文件复制	cms:upload-file:copy	3	7	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1829	上传文件移动	cms:upload-file:move	3	8	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1830	上传文件 ZIP	cms:upload-file:zip	3	9	1821					0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-23 16:38:58	0
1831	区块设置		2	4	1804	block	ep:grid	cms/content/block/index	CmsBlockConfig	0	t	t	t	admin	2026-07-08 21:12:44	admin	2026-08-17 15:40:54	0
1832	文章提交	cms:article:submit	3	6	1662					0	t	t	t	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0
1833	文章归档	cms:article:archive	3	7	1662					0	t	t	t	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0
1834	文章下线	cms:article:offline	3	8	1662					0	t	t	t	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0
1835	文章彻底删除	cms:article:purge	3	9	1662					0	t	t	t	admin	2026-07-07 07:13:54	admin	2026-08-25 09:56:18	0
1836	文章置顶	cms:article:sticky	3	10	1662					0	t	t	t	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0
1837	文章排序	cms:article:update-order	3	11	1662					0	t	t	t	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0
1838	文章审核		2	2	1801	article-audit	ep:stamp	cms/content/article/audit/index	CmsArticleAudit	0	t	t	t	admin	2026-08-01 12:19:19	admin	2026-08-14 01:49:42	0
1839	文章审核查询	cms:article:audit	3	1	1838					0	t	t	t	admin	2026-08-01 12:19:19	admin	2026-08-14 01:49:42	0
1840	文章审批详情	bpm:process-instance:query	3	2	1838					0	t	t	t	admin	2026-08-01 12:19:19	admin	2026-08-14 01:49:42	0
1841	文章审批操作	bpm:task:update	3	3	1838					0	t	t	t	admin	2026-08-01 12:19:19	admin	2026-08-14 01:49:42	0
1848	文章审批任务查询	bpm:task:query	3	4	1838					0	t	t	t	admin	2026-08-01 12:19:19	admin	2026-08-14 01:49:42	0
1855	留言类型		2	8	1804	message-board-type	ep:chat-dot-square	cms/config/message-board-type/index	CmsMessageBoardType	0	t	t	t	admin	2026-07-08 06:45:51	admin	2026-08-14 01:49:42	0
1856	留言类型排序	cms:message-board-type:update-order	3	6	1855					0	t	t	t	admin	2026-07-08 06:45:51	admin	2026-08-14 01:49:42	0
1858	绩效类型		2	7	1804	performance-type	ep:medal	cms/config/performance-type/index	CmsPerformanceType	0	t	t	t	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0
1859	绩效类型查询	cms:performance-type:query	3	1	1858					0	t	t	t	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0
1860	绩效类型创建	cms:performance-type:create	3	2	1858					0	t	t	t	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0
1861	绩效类型更新	cms:performance-type:update	3	3	1858					0	t	t	t	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0
1862	绩效类型删除	cms:performance-type:delete	3	4	1858					0	t	t	t	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0
1863	绩效类型导出	cms:performance-type:export	3	5	1858					0	t	t	t	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0
1895	账簿管理		1	20	1894	ledger	ep:notebook	\N	\N	0	t	t	t	1	2026-08-02 01:30:15	1	2026-08-14 01:49:42	0
1897	账套查询	fms:config:account-set:query	3	1	1896				\N	0	t	t	t	1	2026-08-02 01:30:15	1	2026-08-14 01:49:42	0
1898	账套创建	fms:config:account-set:create	3	2	1896				\N	0	t	t	t	1	2026-08-02 01:30:15	1	2026-08-14 01:49:42	0
1899	账套修改	fms:config:account-set:update	3	3	1896				\N	0	t	t	t	1	2026-08-02 01:30:16	1	2026-08-14 01:49:42	0
1900	账套初始化	fms:config:account-set:initialize	3	4	1896				\N	0	t	t	t	1	2026-08-02 01:30:16	1	2026-08-14 01:49:42	0
1901	账套授权	fms:config:account-set:authorize	3	5	1896				\N	0	t	t	t	1	2026-08-02 23:48:47	1	2026-08-14 01:49:42	0
1903	科目查询	fms:config:subject:query	3	1	1902				\N	0	t	t	t	1	2026-08-02 01:55:35	1	2026-08-14 01:49:42	0
1904	科目创建	fms:config:subject:create	3	2	1902				\N	0	t	t	t	1	2026-08-02 01:55:35	1	2026-08-14 01:49:42	0
1905	科目修改	fms:config:subject:update	3	3	1902				\N	0	t	t	t	1	2026-08-02 01:55:35	1	2026-08-14 01:49:42	0
1906	科目删除	fms:config:subject:delete	3	4	1902				\N	0	t	t	t	1	2026-08-02 01:55:35	1	2026-08-14 01:49:42	0
1907	辅助核算查询	fms:config:auxiliary:query	3	1	1910				\N	0	t	t	t	1	2026-08-02 01:55:35	1	2026-08-14 01:49:42	0
1908	科目导入	fms:config:subject:import	3	5	1902				\N	0	t	t	t	1	2026-08-02 12:29:47	1	2026-08-14 01:49:42	0
1909	科目导出	fms:config:subject:export	3	6	1902				\N	0	t	t	t	1	2026-08-02 12:29:47	1	2026-08-14 01:49:42	0
1911	辅助核算创建	fms:config:auxiliary:create	3	2	1910				\N	0	t	t	t	1	2026-08-02 02:47:51	1	2026-08-14 01:49:42	0
1912	辅助核算修改	fms:config:auxiliary:update	3	3	1910				\N	0	t	t	t	1	2026-08-02 02:47:51	1	2026-08-14 01:49:42	0
1913	辅助核算删除	fms:config:auxiliary:delete	3	4	1910				\N	0	t	t	t	1	2026-08-02 02:47:51	1	2026-08-14 01:49:42	0
1914	辅助核算导出	fms:config:auxiliary:export	3	5	1910				\N	0	t	t	t	1	2026-08-02 02:47:51	1	2026-08-14 01:49:42	0
1915	辅助核算导入	fms:config:auxiliary:import	3	6	1910				\N	0	t	t	t	1	2026-08-02 21:15:43	1	2026-08-14 01:49:42	0
1917	总账查询	fms:ledger:general:query	3	1	1916				\N	0	t	t	t	1	2026-08-02 04:03:08	1	2026-08-14 01:49:42	0
1919	明细账查询	fms:ledger:detail:query	3	1	1918				\N	0	t	t	t	1	2026-08-02 04:03:08	1	2026-08-14 01:49:42	0
1921	科目余额查询	fms:ledger:subject-balance:query	3	1	1920				\N	0	t	t	t	1	2026-08-02 04:03:08	1	2026-08-14 01:49:42	0
1923	数量金额明细账查询	fms:ledger:detail:query	3	1	1922				\N	0	t	t	t	1	2026-08-02 04:18:03	1	2026-08-14 01:49:42	0
1925	数量金额总账查询	fms:ledger:general:query	3	1	1924				\N	0	t	t	t	1	2026-08-02 04:18:03	1	2026-08-14 01:49:42	0
1927	多栏账查询	fms:ledger:multi-column:query	3	1	1926				\N	0	t	t	t	1	2026-08-02 04:28:53	1	2026-08-14 01:49:42	0
1929	核算项目明细账查询	fms:ledger:detail:query	3	1	1928				\N	0	t	t	t	1	2026-08-02 04:47:46	1	2026-08-14 01:49:42	0
1931	核算项目余额表查询	fms:ledger:subject-balance:query	3	1	1930				\N	0	t	t	t	1	2026-08-02 04:47:46	1	2026-08-14 01:49:42	0
1933	初始余额查询	fms:config:initial-balance:query	3	1	1932				\N	0	t	t	t	1	2026-08-02 07:12:10	1	2026-08-14 01:49:42	0
1934	初始余额保存	fms:config:initial-balance:update	3	2	1932				\N	0	t	t	t	1	2026-08-02 07:12:10	1	2026-08-14 01:49:42	0
1935	初始余额导入	fms:config:initial-balance:import	3	3	1932				\N	0	t	t	t	1	2026-08-02 12:53:37	1	2026-08-14 01:49:42	0
1937	币别查询	fms:config:currency:query	3	1	1936				\N	0	t	t	t	1	2026-08-02 07:35:25	1	2026-08-14 01:49:42	0
1938	币别创建	fms:config:currency:create	3	2	1936				\N	0	t	t	t	1	2026-08-02 07:35:25	1	2026-08-14 01:49:42	0
1939	币别修改	fms:config:currency:update	3	3	1936				\N	0	t	t	t	1	2026-08-02 07:35:25	1	2026-08-14 01:49:42	0
1940	币别删除	fms:config:currency:delete	3	4	1936				\N	0	t	t	t	1	2026-08-02 07:35:25	1	2026-08-14 01:49:42	0
1942	财务参数查询	fms:config:finance-parameter:query	3	1	1941				\N	0	t	t	t	1	2026-08-02 10:08:43	1	2026-08-14 01:49:42	0
1943	财务参数修改	fms:config:finance-parameter:update	3	2	1941				\N	0	t	t	t	1	2026-08-02 10:08:43	1	2026-08-14 01:49:42	0
1945	首页查询	fms:home:query	3	1	1944				\N	0	t	t	t	1	2026-08-02 10:33:28	1	2026-08-14 01:49:42	0
1947	财务指标查询	fms:config:finance-indicator:query	3	1	1946				\N	0	t	t	t	1	2026-08-12 20:52:04	1	2026-08-14 01:49:42	0
1948	财务指标创建	fms:config:finance-indicator:create	3	2	1946				\N	0	t	t	t	1	2026-08-12 20:52:04	1	2026-08-14 01:49:42	0
1949	财务指标修改	fms:config:finance-indicator:update	3	3	1946				\N	0	t	t	t	1	2026-08-12 20:52:04	1	2026-08-14 01:49:42	0
1950	财务指标删除	fms:config:finance-indicator:delete	3	4	1946				\N	0	t	t	t	1	2026-08-12 20:52:04	1	2026-08-14 01:49:42	0
1951	设置管理		1	50	1894	config	ep:setting	\N	\N	0	t	t	t	1	2026-08-03 10:51:34	1	2026-08-14 01:49:42	0
1952	凭证管理		1	10	1894	voucher	ep:tickets	\N	\N	0	t	t	t	1	2026-08-02 03:20:47	1	2026-08-14 01:49:42	0
1954	凭证创建	fms:voucher:create	3	1	1953				\N	0	t	t	t	1	2026-08-02 03:20:47	1	2026-08-14 01:49:42	0
1956	凭证查询	fms:voucher:query	3	1	1955				\N	0	t	t	t	1	2026-08-02 03:20:47	1	2026-08-14 01:49:42	0
1957	凭证修改	fms:voucher:update	3	2	1955				\N	0	t	t	t	1	2026-08-02 03:20:47	1	2026-08-14 01:49:42	0
1958	凭证删除	fms:voucher:delete	3	3	1955				\N	0	t	t	t	1	2026-08-02 03:20:48	1	2026-08-14 01:49:42	0
1959	凭证审核	fms:voucher:review	3	4	1955				\N	0	t	t	t	1	2026-08-02 03:20:48	1	2026-08-14 01:49:42	0
1960	凭证整理	fms:voucher:tidy	3	5	1955				\N	0	t	t	t	1	2026-08-02 08:20:50	1	2026-08-14 01:49:42	0
1961	凭证移动	fms:voucher:move	3	6	1955				\N	0	t	t	t	1	2026-08-02 08:33:03	1	2026-08-14 01:49:42	0
1962	凭证打印	fms:voucher:print	3	7	1955				\N	0	t	t	t	1	2026-08-02 08:50:47	1	2026-08-14 01:49:42	0
1963	凭证导出	fms:voucher:export	3	8	1955				\N	0	t	t	t	1	2026-08-02 08:50:47	1	2026-08-14 01:49:42	0
1964	凭证导入	fms:voucher:import	3	9	1955				\N	0	t	t	t	1	2026-08-02 09:29:44	1	2026-08-14 01:49:42	0
1966	凭证字查询	fms:config:voucher-word:query	3	1	1965				\N	0	t	t	t	1	2026-08-02 06:20:18	1	2026-08-14 01:49:42	0
1967	凭证字创建	fms:config:voucher-word:create	3	2	1965				\N	0	t	t	t	1	2026-08-02 06:20:18	1	2026-08-14 01:49:42	0
1968	凭证字修改	fms:config:voucher-word:update	3	3	1965				\N	0	t	t	t	1	2026-08-02 06:20:18	1	2026-08-14 01:49:42	0
1969	凭证字删除	fms:config:voucher-word:delete	3	4	1965				\N	0	t	t	t	1	2026-08-02 06:20:18	1	2026-08-14 01:49:42	0
1971	凭证模板查询	fms:config:voucher-template:query	3	1	1970				\N	0	t	t	t	1	2026-08-02 06:37:58	1	2026-08-14 01:49:42	0
1972	凭证模板创建	fms:config:voucher-template:create	3	2	1970				\N	0	t	t	t	1	2026-08-02 06:37:58	1	2026-08-14 01:49:42	0
1973	凭证模板修改	fms:config:voucher-template:update	3	3	1970				\N	0	t	t	t	1	2026-08-02 06:37:58	1	2026-08-14 01:49:42	0
1974	凭证模板删除	fms:config:voucher-template:delete	3	4	1970				\N	0	t	t	t	1	2026-08-02 06:37:58	1	2026-08-14 01:49:42	0
1975	凭证模板分类查询	fms:config:voucher-template-category:query	3	5	1970				\N	0	t	t	t	1	2026-08-08 19:49:50	1	2026-08-14 01:49:42	0
1976	凭证模板分类创建	fms:config:voucher-template-category:create	3	6	1970				\N	0	t	t	t	1	2026-08-08 19:49:50	1	2026-08-14 01:49:42	0
1977	凭证模板分类修改	fms:config:voucher-template-category:update	3	7	1970				\N	0	t	t	t	1	2026-08-08 19:49:50	1	2026-08-14 01:49:42	0
1978	凭证模板分类删除	fms:config:voucher-template-category:delete	3	8	1970				\N	0	t	t	t	1	2026-08-08 19:49:50	1	2026-08-14 01:49:42	0
1980	常用摘要查询	fms:config:digest:query	3	1	1979				\N	0	t	t	t	1	2026-08-02 06:52:12	1	2026-08-14 01:49:42	0
1981	常用摘要创建	fms:config:digest:create	3	2	1979				\N	0	t	t	t	1	2026-08-02 06:52:12	1	2026-08-14 01:49:42	0
1982	常用摘要修改	fms:config:digest:update	3	3	1979				\N	0	t	t	t	1	2026-08-02 06:52:12	1	2026-08-14 01:49:42	0
1983	常用摘要删除	fms:config:digest:delete	3	4	1979				\N	0	t	t	t	1	2026-08-02 06:52:12	1	2026-08-14 01:49:42	0
1985	凭证汇总查询	fms:voucher:statistics:query	3	1	1984				\N	0	t	t	t	1	2026-08-02 08:05:40	1	2026-08-14 01:49:42	0
1986	凭证汇总导出	fms:voucher:statistics:export	3	2	1984				\N	0	t	t	t	1	2026-08-02 08:05:40	1	2026-08-14 01:49:42	0
1987	报表管理		1	30	1894	report	ep:data-analysis	\N	\N	0	t	t	t	1	2026-08-02 05:05:18	1	2026-08-14 01:49:42	0
1989	资产负债表查询	fms:report:balance-sheet:query	3	1	1988				\N	0	t	t	t	1	2026-08-02 05:05:18	1	2026-08-14 01:49:42	0
1990	资产负债表公式修改	fms:report:balance-sheet:update	3	2	1988				\N	0	t	t	t	1	2026-08-02 06:02:54	1	2026-08-14 01:49:42	0
1991	资产负债表导出	fms:report:balance-sheet:export	3	3	1988				\N	0	t	t	t	1	2026-08-02 11:49:00	1	2026-08-14 01:49:42	0
1992	资产负债表打印	fms:report:balance-sheet:print	3	4	1988				\N	0	t	t	t	1	2026-08-03 00:22:30	1	2026-08-14 01:49:42	0
1994	利润表查询	fms:report:income-statement:query	3	1	1993				\N	0	t	t	t	1	2026-08-02 05:05:18	1	2026-08-14 01:49:42	0
1995	利润表公式修改	fms:report:income-statement:update	3	2	1993				\N	0	t	t	t	1	2026-08-02 06:02:54	1	2026-08-14 01:49:42	0
1996	利润表导出	fms:report:income-statement:export	3	3	1993				\N	0	t	t	t	1	2026-08-02 11:49:00	1	2026-08-14 01:49:42	0
1997	利润表打印	fms:report:income-statement:print	3	4	1993				\N	0	t	t	t	1	2026-08-03 00:22:30	1	2026-08-14 01:49:42	0
1999	现金流量表查询	fms:report:cash-flow-statement:query	3	1	1998				\N	0	t	t	t	1	2026-08-02 05:21:39	1	2026-08-14 01:49:42	0
2000	现金流量表调整	fms:report:cash-flow-statement:update	3	2	1998				\N	0	t	t	t	1	2026-08-02 11:31:16	1	2026-08-14 01:49:42	0
2001	现金流量表导出	fms:report:cash-flow-statement:export	3	3	1998				\N	0	t	t	t	1	2026-08-02 11:49:00	1	2026-08-14 01:49:42	0
2002	现金流量表打印	fms:report:cash-flow-statement:print	3	4	1998				\N	0	t	t	t	1	2026-08-03 00:22:30	1	2026-08-14 01:49:42	0
2003	结账管理		1	40	1894	closing	ep:circle-check	\N	\N	0	t	t	t	1	2026-08-02 05:33:38	1	2026-08-14 01:49:42	0
2005	结账查询	fms:closing:query	3	1	2004				\N	0	t	t	t	1	2026-08-02 05:33:38	1	2026-08-14 01:49:42	0
2006	结转损益	fms:closing:profit-loss	3	2	2004				\N	0	t	t	t	1	2026-08-02 05:33:38	1	2026-08-14 01:49:42	0
2007	结账	fms:closing:close	3	3	2004				\N	0	t	t	t	1	2026-08-02 05:33:38	1	2026-08-14 01:49:42	0
2008	反结账	fms:closing:cancel	3	4	2004				\N	0	t	t	t	1	2026-08-02 05:33:38	1	2026-08-14 01:49:42	0
2009	结账方案管理	fms:closing:update	3	5	2004				\N	0	t	t	t	1	2026-08-02 11:00:11	1	2026-08-14 01:49:42	0
2010	总账导出	fms:ledger:general:export	3	2	1916				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2011	总账打印	fms:ledger:general:print	3	3	1916				\N	0	t	t	t	1	2026-08-03 00:47:45	1	2026-08-14 01:49:42	0
2012	明细账导出	fms:ledger:detail:export	3	2	1918				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2013	明细账打印	fms:ledger:detail:print	3	3	1918				\N	0	t	t	t	1	2026-08-03 00:47:45	1	2026-08-14 01:49:42	0
2014	科目余额表导出	fms:ledger:subject-balance:export	3	2	1920				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2015	科目余额表打印	fms:ledger:subject-balance:print	3	3	1920				\N	0	t	t	t	1	2026-08-03 00:47:45	1	2026-08-14 01:49:42	0
2016	数量金额明细账导出	fms:ledger:detail:export	3	2	1922				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2017	数量金额明细账打印	fms:ledger:detail:print	3	3	1922				\N	0	t	t	t	1	2026-08-03 00:47:45	1	2026-08-14 01:49:42	0
2018	数量金额总账导出	fms:ledger:general:export	3	2	1924				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2019	数量金额总账打印	fms:ledger:general:print	3	3	1924				\N	0	t	t	t	1	2026-08-03 00:47:45	1	2026-08-14 01:49:42	0
2020	多栏账导出	fms:ledger:multi-column:export	3	2	1926				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2021	多栏账打印	fms:ledger:multi-column:print	3	3	1926				\N	0	t	t	t	1	2026-08-03 00:47:45	1	2026-08-14 01:49:42	0
2022	核算项目明细账导出	fms:ledger:detail:export	3	2	1928				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2023	核算项目明细账打印	fms:ledger:detail:print	3	3	1928				\N	0	t	t	t	1	2026-08-11 19:23:23	1	2026-08-14 01:49:42	0
2024	核算项目余额表导出	fms:ledger:subject-balance:export	3	2	1930				\N	0	t	t	t	1	2026-08-02 12:12:03	1	2026-08-14 01:49:42	0
2025	核算项目余额表打印	fms:ledger:subject-balance:print	3	3	1930				\N	0	t	t	t	1	2026-08-11 19:23:23	1	2026-08-14 01:49:42	0
2026	初始余额导出	fms:config:initial-balance:export	3	4	1932				\N	0	t	t	t	1	2026-08-02 12:53:37	1	2026-08-14 01:49:42	0
8011	项目分组查询	pms:pm:project-group:query	3	1	8010					0	t	t	t	1	2026-08-18 21:42:32	1	2026-08-20 09:05:58	0
8012	项目分组创建	pms:pm:project-group:create	3	2	8010					0	t	t	t	1	2026-08-18 21:42:32	1	2026-08-20 09:05:58	0
8013	项目分组修改	pms:pm:project-group:update	3	3	8010					0	t	t	t	1	2026-08-18 21:42:32	1	2026-08-20 09:05:58	0
8014	项目分组删除	pms:pm:project-group:delete	3	4	8010					0	t	t	t	1	2026-08-18 21:42:32	1	2026-08-20 09:05:58	0
8021	项目查询	pms:pm:project:query	3	1	8020					0	t	t	t	1	2026-08-18 22:18:14	1	2026-08-20 09:05:58	0
8022	项目创建	pms:pm:project:create	3	2	8020					0	t	t	t	1	2026-08-18 22:18:14	1	2026-08-20 09:05:58	0
8023	项目修改	pms:pm:project:update	3	3	8020					0	t	t	t	1	2026-08-18 22:18:14	1	2026-08-20 09:05:58	0
8024	项目删除	pms:pm:project:delete	3	4	8020					0	t	t	t	1	2026-08-18 22:18:14	1	2026-08-20 09:05:58	0
8025	项目成员查询	pms:pm:project-member:query	3	5	8020					0	t	t	t	1	2026-08-18 22:18:14	1	2026-08-20 09:05:58	0
8026	项目成员修改	pms:pm:project-member:update	3	6	8020					0	t	t	t	1	2026-08-18 22:18:14	1	2026-08-20 09:05:58	0
8027	项目迭代查询	pms:pm:iteration:query	3	7	8020					0	t	t	t	1	2026-08-18 22:56:20	1	2026-08-20 09:05:58	0
8028	项目迭代创建	pms:pm:iteration:create	3	8	8020					0	t	t	t	1	2026-08-18 22:56:20	1	2026-08-20 09:05:58	0
8029	项目迭代修改	pms:pm:iteration:update	3	9	8020					0	t	t	t	1	2026-08-18 22:56:20	1	2026-08-20 09:05:58	0
8030	项目迭代删除	pms:pm:iteration:delete	3	10	8020					0	t	t	t	1	2026-08-18 22:56:20	1	2026-08-20 09:05:58	0
8031	工作项查询	pms:pm:work-item:query	3	11	8020					0	t	t	t	1	2026-08-18 23:29:11	1	2026-08-20 09:05:58	0
8032	工作项创建	pms:pm:work-item:create	3	12	8020					0	t	t	t	1	2026-08-18 23:29:11	1	2026-08-20 09:05:58	0
8033	工作项修改	pms:pm:work-item:update	3	13	8020					0	t	t	t	1	2026-08-18 23:29:11	1	2026-08-20 09:05:58	0
8034	工作项删除	pms:pm:work-item:delete	3	14	8020					0	t	t	t	1	2026-08-18 23:29:11	1	2026-08-20 09:05:58	0
8035	工作项导入	pms:pm:work-item:import	3	15	8020					0	t	t	t	1	2026-08-19 04:37:59	1	2026-08-20 09:05:58	0
8036	工作项导出	pms:pm:work-item:export	3	16	8020					0	t	t	t	1	2026-08-19 04:37:59	1	2026-08-20 09:05:58	0
8051	知识库查询	pms:kb:library:query	3	1	8050					0	t	t	t	1	2026-08-19 00:28:42	1	2026-09-02 13:03:24	0
8052	知识库创建	pms:kb:library:create	3	2	8050					0	t	t	t	1	2026-08-19 00:28:42	1	2026-08-23 16:21:39	0
8053	知识库修改	pms:kb:library:update	3	3	8050					0	t	t	t	1	2026-08-19 00:28:42	1	2026-08-23 16:21:39	0
8054	知识库删除	pms:kb:library:delete	3	4	8050					0	t	t	t	1	2026-08-19 00:28:42	1	2026-08-23 16:21:39	0
8080	项目中心		1	10	8000	pm	ep:grid	\N	\N	0	t	t	t	1	2026-08-19 11:42:30	1	2026-09-02 13:02:58	0
8090	知识中心		1	20	8000	kb	ep:notebook	\N	\N	0	t	t	t	1	2026-08-19 11:42:30	1	2026-09-02 13:02:27	0
8095	知识库模板查询	pms:kb:library-template:query	3	1	8094					0	t	t	t	1	2026-09-01 13:53:37	1	2026-09-01 13:53:37	0
8096	知识库模板创建	pms:kb:library-template:create	3	2	8094					0	t	t	t	1	2026-09-01 13:53:37	1	2026-09-01 13:53:37	0
8097	知识库模板修改	pms:kb:library-template:update	3	3	8094					0	t	t	t	1	2026-09-01 13:53:37	1	2026-09-01 13:53:37	0
8098	知识库模板删除	pms:kb:library-template:delete	3	4	8094					0	t	t	t	1	2026-09-01 13:53:37	1	2026-09-01 13:53:37	0
8101	项目模板查询	pms:pm:project-template:query	3	1	8100					0	t	t	t	1	2026-08-31 21:38:15	1	2026-08-31 21:38:15	0
8102	项目模板创建	pms:pm:project-template:create	3	2	8100					0	t	t	t	1	2026-08-31 21:38:15	1	2026-08-31 21:38:15	0
8103	项目模板修改	pms:pm:project-template:update	3	3	8100					0	t	t	t	1	2026-08-31 21:38:15	1	2026-08-31 21:38:15	0
8104	项目模板删除	pms:pm:project-template:delete	3	4	8100					0	t	t	t	1	2026-08-31 21:38:15	1	2026-08-31 21:38:15	0
8201	工作台	oa:home:query	2	0	8200	home	ep:home-filled	oa/home/index	OaHome	0	t	t	f	1	2026-09-05 07:34:38	1	2026-09-08 13:16:57	0
8210	日程管理		1	9	8200	schedule	ep:calendar	\N	\N	0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:16:57	0
8211	日程新增	oa:schedule:create	3	1	8215					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:10:33	0
8212	日程修改	oa:schedule:update	3	2	8215					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:10:33	0
8213	日程删除	oa:schedule:delete	3	3	8215					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:10:33	0
8215	日程管理	oa:schedule:query	2	1	8210	list	ep:list	oa/schedule/list/index	OaScheduleList	0	t	t	f	1	2026-09-08 13:10:33	1	2026-09-08 13:10:33	0
8216	我的日历	oa:schedule:query	2	2	8210	calendar	ep:calendar	oa/schedule/calendar/index	OaScheduleCalendar	0	t	t	f	1	2026-09-08 13:10:33	1	2026-09-08 13:10:33	0
8220	计划管理		1	10	8200	plan	ep:calendar	\N	\N	0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-19 10:55:00	0
8221	计划新增	oa:plan:create	3	1	8225					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-07 18:44:46	0
8222	计划修改	oa:plan:update	3	2	8225					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-07 18:44:46	0
8223	计划删除	oa:plan:delete	3	3	8225					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-07 18:44:46	0
8224	计划点评	oa:plan:comment	3	4	8226					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-07 18:44:46	0
8225	计划管理	oa:plan:query	2	10	8220	list	ep:list	oa/plan/list/index	OaPlanList	0	t	t	f	1	2026-09-07 18:44:46	1	2026-09-07 18:44:46	0
8226	计划报表	oa:plan:query	2	20	8220	report	ep:data-analysis	oa/plan/report/index	OaPlanReport	0	t	t	f	1	2026-09-07 18:44:46	1	2026-09-07 18:44:46	0
8230	笔记管理	oa:note:query	2	12	8200	note	ep:notebook	oa/note/index	OaNote	0	t	t	f	1	2026-08-24 00:23:36	1	2026-09-08 13:16:57	0
8231	笔记新增	oa:note:create	3	1	8230					0	t	t	t	1	2026-08-24 00:23:36	1	2026-08-24 00:23:36	0
8232	笔记修改	oa:note:update	3	2	8230					0	t	t	t	1	2026-08-24 00:23:36	1	2026-08-24 00:23:36	0
8233	笔记删除	oa:note:delete	3	3	8230					0	t	t	t	1	2026-08-24 00:23:36	1	2026-08-24 00:23:36	0
8240	通讯录	oa:contact:query	2	13	8200	contact	ep:phone	oa/contact/index	OaContact	0	t	t	f	1	2026-08-24 00:23:36	1	2026-09-08 13:16:57	0
8241	联系人新增	oa:contact:create	3	1	8240					0	t	t	t	1	2026-08-24 00:23:36	1	2026-08-24 00:23:36	0
8242	联系人修改	oa:contact:update	3	2	8240					0	t	t	t	1	2026-08-24 00:23:36	1	2026-08-24 00:23:36	0
8243	联系人删除	oa:contact:delete	3	3	8240					0	t	t	t	1	2026-08-24 00:23:36	1	2026-08-24 00:23:36	0
8260	讨论区		1	14	8200	discussion	ep:chat-dot-round	\N	\N	0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:16:57	0
8261	讨论新增	oa:discussion:create	3	1	8266					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:10:33	0
8262	讨论修改	oa:discussion:update	3	2	8266					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:10:33	0
8263	讨论删除	oa:discussion:delete	3	3	8266					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:10:33	0
8264	讨论互动	oa:discussion:interact	3	4	8267					0	t	t	t	1	2026-08-24 00:23:36	1	2026-09-08 13:10:33	0
8266	讨论管理	oa:discussion:query	2	1	8260	manage	ep:management	oa/discussion/manage/index	OaDiscussionManage	0	t	t	f	1	2026-09-08 13:10:33	1	2026-09-08 20:02:11	0
8267	讨论区列表	oa:discussion:query	2	2	8260	list	ep:chat-dot-round	oa/discussion/list/index	OaDiscussionList	0	t	t	f	1	2026-09-08 13:10:33	1	2026-09-08 13:10:33	0
8270	我的考勤	oa:attendance:query	2	10	8295	my	ep:clock	oa/attendance/my/index	OaAttendanceMy	0	t	t	f	1	2026-09-04 18:25:24	1	2026-09-05 16:26:03	0
8271	考勤打卡	oa:attendance:clock	3	1	8270					0	t	t	t	1	2026-09-04 18:25:24	1	2026-09-04 18:25:24	0
8272	考勤修改	oa:attendance:update	3	2	8280					0	t	t	t	1	2026-09-04 18:25:24	1	2026-09-05 00:51:35	0
8273	考勤删除	oa:attendance:delete	3	3	8280					0	t	t	t	1	2026-09-04 18:25:24	1	2026-09-05 00:51:35	0
8280	考勤记录	oa:attendance:query	2	20	8295	list	ep:document	oa/attendance/list/index	OaAttendanceList	0	t	t	f	1	2026-09-04 18:25:24	1	2026-09-17 23:46:32	0
8290	考勤报表	oa:attendance:query	2	30	8295	report	ep:data-analysis	oa/attendance/report/index	OaAttendanceReport	0	t	t	f	1	2026-09-04 18:25:24	1	2026-09-05 16:26:03	0
8295	考勤管理		1	4	8200	attendance	ep:calendar	\N	\N	0	t	t	t	1	2026-09-04 21:12:45	1	2026-09-08 13:16:57	0
8300	任务管理		1	8	8200	task	ep:checked	\N	\N	0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-08 13:16:57	0
8301	任务新增	oa:task:create	3	1	8304					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 19:33:49	0
8302	任务修改	oa:task:update	3	2	8304					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 19:33:49	0
8303	任务删除	oa:task:delete	3	3	8304					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 19:33:49	0
8304	我发布的	oa:task:query	2	10	8300	list	ep:promotion	oa/task/list/index	OaTaskList	0	t	t	f	1	2026-09-05 19:33:49	1	2026-09-05 19:33:49	0
8305	我的任务	oa:task:query	2	20	8300	my	ep:document-checked	oa/task/my/index	OaTaskMy	0	t	t	f	1	2026-09-05 19:33:49	1	2026-09-05 19:33:49	0
8310	我发布的	oa:announcement:query	2	10	8330	list	ep:promotion	oa/announcement/list/index	OaAnnouncementList	0	t	t	f	1	2026-09-05 00:51:35	1	2026-09-05 17:39:37	0
8311	公告新增	oa:announcement:create	3	1	8310					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 00:51:35	0
8312	公告修改	oa:announcement:update	3	2	8310					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 00:51:35	0
8313	公告删除	oa:announcement:delete	3	3	8310					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 00:51:35	0
8320	我收到的	oa:announcement:query	2	20	8330	my	ep:message	oa/announcement/my/index	OaAnnouncementMy	0	t	t	f	1	2026-09-05 00:51:35	1	2026-09-05 17:39:37	0
8321	公告转发	oa:announcement:create	3	1	8320					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 00:51:35	0
8322	公告已读	oa:announcement:update	3	2	8320					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 00:51:35	0
8323	公告移除	oa:announcement:delete	3	3	8320					0	t	t	t	1	2026-09-05 00:51:35	1	2026-09-05 00:51:35	0
8330	公告管理		1	6	8200	announcement	ep:bell	\N	\N	0	t	t	t	1	2026-09-05 16:05:49	1	2026-09-08 13:16:57	0
8340	企业邮箱		1	90	8200	mail	ep:message	\N	\N	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-10 19:05:58	0
8341	我的邮箱账号	oa:mail-account:query	2	2	8340	account	ep:user	oa/mail/account/index	OaMailAccount	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8342	邮箱服务配置	oa:mail-provider:query	2	3	8340	provider	ep:setting	oa/mail/provider/index	OaMailProvider	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8343	账号绑定	oa:mail-account:create	3	1	8341			\N	\N	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8344	账号修改	oa:mail-account:update	3	2	8341			\N	\N	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8345	账号移除	oa:mail-account:delete	3	3	8341			\N	\N	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8346	服务新增	oa:mail-provider:create	3	1	8342			\N	\N	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8347	服务修改	oa:mail-provider:update	3	2	8342			\N	\N	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8348	服务删除	oa:mail-provider:delete	3	3	8342			\N	\N	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8349	收件箱	oa:mail-account:query	2	1	8340	inbox	ep:message-box	oa/mail/inbox/index	OaMailInbox	0	t	t	t	1	2026-09-08 16:20:46	1	2026-09-08 16:20:46	0
8350	工作汇报		1	11	8200	work-report	ep:document-copy	\N	\N	0	t	t	t	1	2026-09-10 22:41:56	1	2026-09-19 10:55:00	0
8351	我的汇报	oa:work-report:query	2	10	8350	my	ep:document	oa/workreport/index	OaWorkReport	0	t	t	f	1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
8352	汇报统计	oa:work-report:statistics	2	20	8350	statistics	ep:data-analysis	oa/workreport/statistics/index	OaWorkReportStatistics	0	t	t	f	1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
8353	汇报新增	oa:work-report:create	3	1	8351					0	t	t	t	1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
8354	汇报修改	oa:work-report:update	3	2	8351					0	t	t	t	1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
8355	汇报删除	oa:work-report:delete	3	3	8351					0	t	t	t	1	2026-09-10 22:41:56	1	2026-09-10 22:41:56	0
8360	印章管理		1	120	8200	seal	ep:stamp	\N	\N	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
8361	印章新增	oa:seal:create	3	1	8363			\N	\N	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
8362	印章修改	oa:seal:update	3	2	8363			\N	\N	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-11 17:16:38	0
8363	印章信息	oa:seal:query	2	1	8360	list	ep:stamp	oa/seal/index	OaSeal	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-12 14:15:49	0
8364	用印申请	oa:seal-apply:query	2	2	8360	apply	ep:document	oa/seal/apply/index	OaSealApply	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
8365	用印新增及提交	oa:seal-apply:create	3	1	8364			\N	\N	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
8366	用印修改及撤销	oa:seal-apply:update	3	2	8364			\N	\N	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
8367	用印草稿删除	oa:seal-apply:delete	3	3	8364			\N	\N	0	t	t	t	1	2026-09-10 19:44:43	1	2026-09-10 19:44:43	0
8368	用印及归还登记	oa:seal-apply:register	3	4	8364			\N	\N	1	f	t	t	1	2026-09-10 19:44:43	1	2026-09-12 09:23:02	0
8369	印章删除	oa:seal:delete	3	3	8363			\N	\N	0	t	t	t	1	2026-09-12 09:23:02	1	2026-09-12 09:23:02	0
8370	车辆管理		1	130	8200	vehicle	ep:van	\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8371	车辆新增	oa:vehicle:create	3	1	8373			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8372	车辆修改	oa:vehicle:update	3	2	8373			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8373	车辆信息	oa:vehicle:query	2	1	8370	list	ep:van	oa/vehicle/index	OaVehicle	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-12 14:15:49	0
8374	用车申请	oa:vehicle-apply:query	2	2	8370	apply	ep:document	oa/vehicle/apply/index	OaVehicleApply	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-12 14:15:49	0
8375	用车新增及提交	oa:vehicle-apply:create	3	1	8374			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8376	用车修改及撤销	oa:vehicle-apply:update	3	2	8374			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8377	用车草稿删除	oa:vehicle-apply:delete	3	3	8374			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8378	车辆删除	oa:vehicle:delete	3	3	8373			\N	\N	0	t	t	t	1	2026-09-12 14:33:43	1	2026-09-12 14:33:43	0
8382	还车申请	oa:vehicle-return:query	2	3	8370	return	ep:finished	oa/vehicle/return/index	OaVehicleReturn	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-12 14:15:49	0
8383	还车新增及提交	oa:vehicle-return:create	3	1	8382			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8384	还车修改及撤销	oa:vehicle-return:update	3	2	8382			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8385	还车草稿删除	oa:vehicle-return:delete	3	3	8382			\N	\N	0	t	t	t	1	2026-09-10 19:19:48	1	2026-09-10 19:19:48	0
8390	企业云盘	oa:file:query	2	100	8200	file	ep:folder-opened	oa/file/index	OaFile	0	t	t	t	1	2026-09-09 23:34:00	1	2026-09-09 23:34:00	0
8391	文件新增	oa:file:create	3	1	8390			\N	\N	0	t	t	t	1	2026-09-09 23:34:00	1	2026-09-09 23:34:00	0
8392	文件修改	oa:file:update	3	2	8390			\N	\N	0	t	t	t	1	2026-09-09 23:34:00	1	2026-09-09 23:34:00	0
8393	文件删除及恢复	oa:file:delete	3	3	8390			\N	\N	0	t	t	t	1	2026-09-09 23:34:00	1	2026-09-09 23:34:00	0
8394	文件共享	oa:file:share	3	4	8390			\N	\N	0	t	t	t	1	2026-09-09 23:34:00	1	2026-09-09 23:34:00	0
8450	出差管理		1	140	8200	travel	ep:suitcase	\N	\N	0	t	f	t	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
8451	出差申请	oa:travel-apply:query	2	1	8450	apply	ep:position	oa/travel/apply/index	OaTravelApply	0	t	f	t	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
8452	申请保存及提交	oa:travel-apply:save	3	1	8451			\N	\N	0	t	f	t	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
8453	申请删除	oa:travel-apply:delete	3	2	8451			\N	\N	0	t	f	t	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
8454	差旅报销	oa:travel-reimbursement:query	2	2	8450	reimbursement	ep:tickets	oa/travel/reimbursement/index	OaTravelReimbursement	0	t	f	t	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
8455	报销保存及提交	oa:travel-reimbursement:save	3	1	8454			\N	\N	0	t	f	t	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
8456	报销删除	oa:travel-reimbursement:delete	3	2	8454			\N	\N	0	t	f	t	1	2026-09-13 21:21:18	1	2026-09-13 21:21:18	0
12083	内容块排序	cms:block:update-order	3	5	1831					0	t	t	t	admin	2026-08-17 15:25:49	admin	2026-08-17 15:25:49	0
12090	模板文件		2	1	1803	template	ep:document	cms/file/template/index	CmsTemplateFile	0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-31 21:39:16	0
12091	模板文件查询	cms:template-file:query	3	1	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12092	模板文件创建	cms:template-file:create	3	2	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12093	模板文件更新	cms:template-file:update	3	3	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12094	模板文件删除	cms:template-file:delete	3	4	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12095	模板文件下载	cms:template-file:download	3	5	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12096	模板文件复制	cms:template-file:copy	3	6	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12097	模板文件移动	cms:template-file:move	3	7	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12098	模板文件 ZIP	cms:template-file:zip	3	8	12090					0	t	t	t	admin	2026-08-22 16:29:52	admin	2026-08-27 22:01:14	0
12099	模板文件上传	cms:template-file:upload	3	9	12090					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-27 22:01:14	0
12121	表单审核		2	8	1801	form-audit	ep:stamp	cms/interaction/form/audit/index	CmsFormSubmissionAudit	0	t	t	t	admin	2026-08-26 20:03:34	admin	2026-08-27 22:06:54	0
12131	表单提交审核	cms:form-submission:audit	3	1	12121					0	t	t	t	admin	2026-08-23 19:05:44	admin	2026-08-27 21:28:58	0
12132	表单提交	cms:form-submission:submit	3	10	1708					0	t	t	t	admin	2026-08-26 20:03:34	admin	2026-08-27 21:28:58	0
12153	问卷记录		2	5	1802	survey-record	ep:list	cms/interaction/survey/record/index	CmsSurveyRecord	0	t	t	t	admin	2026-09-05 21:07:19	admin	2026-09-05 21:15:08	0
12155	问卷记录更新	cms:survey-record:update	3	2	12153					0	t	t	t	admin	2026-08-19 00:44:22	admin	2026-09-05 21:15:08	0
12235	采集清空记录	cms:collection:clear-records	3	11	1766					0	t	t	t	admin	2026-08-19 00:44:19	admin	2026-08-31 21:39:16	0
12475	HTML 文件创建	cms:html-file:create	3	5	1816					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-31 21:39:16	0
12476	HTML 文件上传	cms:html-file:upload	3	6	1816					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-31 21:39:16	0
12477	HTML 文件 ZIP	cms:html-file:zip	3	7	1816					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-31 21:39:16	0
12478	HTML 文件复制	cms:html-file:copy	3	8	1816					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-31 21:39:16	0
12479	HTML 文件移动	cms:html-file:move	3	9	1816					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-31 21:39:16	0
12550	评论管理		2	2	1802	comment	ep:comment	cms/interaction/comment/index	CmsComment	0	t	t	t	admin	2026-08-27 22:01:14	admin	2026-08-28 17:48:16	0
12551	评论查询	cms:comment:query	3	1	12550					0	t	t	t	admin	2026-08-27 22:01:14	admin	2026-08-27 22:01:14	0
12552	评论更新	cms:comment:update	3	2	12550					0	t	t	t	admin	2026-08-27 22:01:14	admin	2026-08-27 22:01:14	0
12553	评论状态更新	cms:comment:update-status	3	3	12550					0	t	t	t	admin	2026-08-27 22:01:14	admin	2026-08-27 22:01:14	0
12554	评论删除	cms:comment:delete	3	4	12550					0	t	t	t	admin	2026-08-27 22:01:14	admin	2026-08-27 22:01:14	0
12570	表单类型		2	9	1804	form-type	ep:tickets	cms/interaction/form/type/index	CmsFormType	0	t	t	t	admin	2026-08-23 19:05:44	admin	2026-08-25 09:50:35	0
12571	表单类型查询	cms:form-type:query	3	1	12570					0	t	t	t	admin	2026-08-23 19:05:44	admin	2026-08-23 19:06:11	0
12572	表单类型创建	cms:form-type:create	3	2	12570					0	t	t	t	admin	2026-08-23 19:05:44	admin	2026-08-23 19:06:11	0
12573	表单类型更新	cms:form-type:update	3	3	12570					0	t	t	t	admin	2026-08-23 19:05:44	admin	2026-08-23 19:06:11	0
12574	表单类型删除	cms:form-type:delete	3	4	12570					0	t	t	t	admin	2026-08-23 19:05:44	admin	2026-08-23 19:06:11	0
12580	附件管理		2	8	1801	attachment	ep:paperclip	cms/content/attachment/index	CmsAttachment	0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-31 21:39:16	0
12581	附件查询	cms:attachment:query	3	1	12580					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-27 22:01:14	0
12582	附件删除	cms:attachment:delete	3	2	12580					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-27 22:01:14	0
12600	友情链接		2	9	1801	friend-link	ep:link	cms/content/friend-link/index	CmsFriendLink	0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-25 09:56:19	0
12601	友情链接查询	cms:friend-link:query	3	1	12600					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12602	友情链接创建	cms:friend-link:create	3	2	12600					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12603	友情链接更新	cms:friend-link:update	3	3	12600					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12604	友情链接删除	cms:friend-link:delete	3	4	12600					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12610	友情链接类型		2	10	1804	friend-link-type	ep:collection-tag	cms/content/friend-link/type/index	CmsFriendLinkType	0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-25 09:56:18	0
12611	友情链接类型查询	cms:friend-link-type:query	3	1	12610					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12612	友情链接类型创建	cms:friend-link-type:create	3	2	12610					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12613	友情链接类型更新	cms:friend-link-type:update	3	3	12610					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12614	友情链接类型删除	cms:friend-link-type:delete	3	4	12610					0	t	t	t	admin	2026-08-24 01:35:41	admin	2026-08-24 01:35:41	0
12690	全局文件管理	cms:file:global	3	1	1803					0	t	t	t	admin	2026-08-22 19:03:22	admin	2026-08-31 21:39:16	0
12710	访客分析		2	2	1808	visitor	ep:user	cms/statistics/visitor/index	CmsVisitorAnalysis	0	t	t	t	admin	2026-08-27 16:13:58	admin	2026-09-18 17:31:53	0
12800	会议室管理		1	140	8200	meetingroom	ep:office-building	\N	\N	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12801	会议室信息	oa:meeting-room:query	2	1	12800	room	ep:office-building	oa/meetingroom/room/index	OaMeetingRoom	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12802	会议室预定	oa:meeting-room-booking:query	2	2	12800	booking	ep:calendar	oa/meetingroom/booking/index	OaMeetingRoomBooking	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12803	新增	oa:meeting-room:create	3	1	12801			\N	\N	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12804	修改	oa:meeting-room:update	3	2	12801			\N	\N	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12805	删除	oa:meeting-room:delete	3	3	12801			\N	\N	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12806	新增	oa:meeting-room-booking:create	3	1	12802			\N	\N	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12807	修改	oa:meeting-room-booking:update	3	2	12802			\N	\N	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12808	删除	oa:meeting-room-booking:delete	3	3	12802			\N	\N	0	t	t	t	1	2026-09-12 22:35:18	1	2026-09-12 22:35:18	0
12900	办公用品管理		1	110	8200	supply	ep:box	\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12901	办公用品信息	oa:supply-item:query	2	1	12900	item	ep:goods	oa/supply/item/index	OaSupplyItem	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12902	物品新增	oa:supply-item:create	3	1	12901			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12903	物品修改	oa:supply-item:update	3	2	12901			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12904	物品删除	oa:supply-item:delete	3	3	12901			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12905	物品入库	oa:supply-item:stock-in	3	4	12901			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12906	领用申请	oa:supply-apply:query	2	2	12900	apply	ep:document	oa/supply/apply/index	OaSupplyApply	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12907	申请新增及提交	oa:supply-apply:create	3	1	12906			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12908	申请修改及取消	oa:supply-apply:update	3	2	12906			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12909	申请删除	oa:supply-apply:delete	3	3	12906			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0
12910	领用发放	oa:supply-issue:query	2	3	12900	issue	ep:takeaway-box	oa/supply/issue/index	OaSupplyIssue	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-16 11:21:54	0
12911	物品发放	oa:supply-issue:issue	3	1	12910			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-15 20:28:48	0
12912	物品归还	oa:supply-issue:return	3	2	12910			\N	\N	0	t	t	t	1	2026-09-13 21:44:49	1	2026-09-15 20:28:48	0
12916	模板新增	oa:officialdoc-template:create	3	1	12914			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
12917	模板修改	oa:officialdoc-template:update	3	1	12914			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-15 09:26:27	0
12918	模板删除	oa:officialdoc-template:delete	3	1	12914			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-13 21:57:29	0
12920	发文新增	oa:officialdoc-send:create	3	1	12919			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-15 09:13:57	0
12921	发文修改及审批	oa:officialdoc-send:update	3	1	12919			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-15 09:13:57	0
12922	发文删除	oa:officialdoc-send:delete	3	1	12919			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-15 09:13:57	0
12924	收文修改及审批	oa:officialdoc-receive:update	3	1	12923			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-15 09:13:57	0
12925	收文删除	oa:officialdoc-receive:delete	3	1	12923			\N	\N	0	t	t	t	1	2026-09-13 21:57:29	1	2026-09-15 09:13:57	0
12926	收文新增	oa:officialdoc-receive:create	3	0	12923			\N	\N	0	t	t	t	1	2026-09-15 14:03:44	1	2026-09-15 14:03:44	0
12927	流程管理		1	105	8200	process	ep:connection	\N	\N	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 15:26:57	0
12928	加班申请	oa:overtime-apply:query	2	2	12927	overtime	ep:timer	oa/overtime/index	OaOvertimeApply	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
12929	加班申请新增	oa:overtime-apply:create	3	1	12928			\N	\N	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
12930	请假申请	oa:leave-apply:query	2	3	12927	leave	ep:calendar	../views/oa/leave/index.vue	OaLeaveApply	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 14:06:20	0
12931	请假申请新增	oa:leave-apply:create	3	1	12930			\N	\N	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
12932	转正申请	oa:regular-apply:query	2	4	12927	regular	ep:user	oa/regular/index	OaRegularApply	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
12933	转正申请新增	oa:regular-apply:create	3	1	12932			\N	\N	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
12934	离职申请	oa:resign-apply:query	2	5	12927	resign	ep:switch-button	oa/resign/index	OaResignApply	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
12935	离职申请新增	oa:resign-apply:create	3	1	12934			\N	\N	0	t	f	t	1	2026-09-16 11:55:45	1	2026-09-16 11:55:45	0
12936	费用报销	oa:reimbursement:query	2	50	12927	reimbursement	ep:money	oa/reimbursement/index	OaReimbursement	0	t	t	f	1	2026-09-17 23:46:32	1	2026-09-17 23:46:32	0
12937	报销保存及提交	oa:reimbursement:create	3	1	12936					0	t	t	f	1	2026-09-18 00:00:46	1	2026-09-18 00:00:46	0
12938	报销修改	oa:reimbursement:update	3	1	12936					0	t	t	f	1	2026-09-18 00:00:46	1	2026-09-18 00:00:46	0
12939	报销删除	oa:reimbursement:delete	3	1	12936					0	t	t	f	1	2026-09-18 00:00:46	1	2026-09-18 00:00:46	0
\.


--
-- Data for Name: system_notice; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_notice (id, title, content, type, status, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	燊霖数智的公众	<p>新版本内容133222</p>	1	0	admin	2021-01-05 17:03:48	"1"	2025-08-31 09:38:22	0	1
2	维护通知：2018-07-01 系统凌晨维护	<p><img src="http://test.sunlin.example.com/b7cb3cf49b4b3258bf7309a09dd2f4e5.jpg" alt="" data-href="">11112222<img src="http://test.sunlin.example.com/fe44fc7bdb82ca421184b2eebbaee9e2148d4a1827479a4eb4521e11d2a062ba.png" alt="image" data-href="http://test.sunlin.example.com/fe44fc7bdb82ca421184b2eebbaee9e2148d4a1827479a4eb4521e11d2a062ba.png">3333</p>\\n<p><img src="http://test.sunlin.example.com/20260503/备份.jpg" alt="" width="258" height="258"><img src="http://test.sunlin.example.com/20260503/萌萌的皮卡丘.png"></p>	2	1	admin	2021-01-05 17:03:48	1	2026-05-03 23:07:48	0	1
\.


--
-- Data for Name: system_notify_message; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
2	1	2	1	test	123	我是 1，我开始 2 了	1	{"name":"1","what":"2"}	t	2025-12-15 21:24:36	1	2023-01-28 11:44:08	1	2025-12-15 21:24:36	0	1
3	1	2	1	test	123	我是 1，我开始 2 了	1	{"name":"1","what":"2"}	t	2025-12-15 21:24:36	1	2023-01-28 11:45:04	1	2025-12-15 21:24:36	0	1
4	103	2	2	register	系统消息	你好，欢迎 哈哈 加入大家庭！	2	{"name":"哈哈"}	f	\N	1	2023-01-28 21:02:20	1	2023-01-28 21:02:20	0	1
5	1	2	1	test	123	我是 管理员，我开始 写代码 了	1	{"name":"管理员","what":"写代码"}	t	2025-12-08 17:25:28	1	2023-01-28 22:21:42	1	2025-12-08 17:25:28	0	1
6	1	2	1	test	123	我是 管理员，我开始 写代码 了	1	{"name":"管理员","what":"写代码"}	t	2025-12-08 17:25:30	1	2023-01-28 22:22:07	1	2025-12-08 17:25:30	0	1
7	1	2	1	test	123	我是 2，我开始 3 了	1	{"name":"2","what":"3"}	t	2025-12-08 17:25:22	1	2023-01-28 23:45:21	1	2025-12-08 17:25:22	0	1
8	1	2	2	register	系统消息	你好，欢迎 123 加入大家庭！	2	{"name":"123"}	t	2025-12-08 16:46:01	1	2023-01-28 23:50:21	1	2025-12-08 16:46:01	0	1
9	247	1	4	brokerage_withdraw_audit_approve	system	您在2023-09-28 08:35:46提现￥0.09元的申请已通过审核	2	{"reason":null,"createTime":"2023-09-28 08:35:46","price":"0.09"}	f	\N	1	2023-09-28 16:36:22	1	2023-09-28 16:36:22	0	1
10	247	1	4	brokerage_withdraw_audit_approve	system	您在2023-09-30 20:59:40提现￥1.00元的申请已通过审核	2	{"reason":null,"createTime":"2023-09-30 20:59:40","price":"1.00"}	f	\N	1	2023-10-03 12:11:34	1	2023-10-03 12:11:34	0	1
11	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340024314】有一项【员工填写】任务待处理，请及时处理。	2	{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340024314","assessmentId":82}	f	\N	1	2026-07-29 23:47:05	1	2026-07-29 23:47:05	0	1
12	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340024314】有一项【目标确认】任务待处理，请及时处理。	2	{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340024314","assessmentId":82}	f	\N	1	2026-07-29 23:47:05	1	2026-07-29 23:47:05	0	1
13	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340024314】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340024314","assessmentId":82}	f	\N	1	2026-07-29 23:47:05	1	2026-07-29 23:47:05	0	1
14	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340074418】有一项【员工填写】任务待处理，请及时处理。	2	{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}	f	\N	1	2026-07-29 23:47:55	1	2026-07-29 23:47:55	0	1
15	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340074418】有一项【目标确认】任务待处理，请及时处理。	2	{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}	f	\N	1	2026-07-29 23:47:55	1	2026-07-29 23:47:55	0	1
16	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340074418】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}	f	\N	1	2026-07-29 23:47:55	1	2026-07-29 23:47:55	0	1
17	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340074418】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}	f	\N	1	2026-07-29 23:47:55	1	2026-07-29 23:47:55	0	1
18	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【DEBUG-1785340117237】有一项【自评】任务待处理，请及时处理。	2	{"stageName":"自评","route":"/hrm/portal/performance","planName":"DEBUG-1785340117237","assessmentId":84}	f	\N	1	2026-07-29 23:48:37	1	2026-07-29 23:48:37	0	1
19	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【DEBUG-1785340117237】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"DEBUG-1785340117237","assessmentId":84}	f	\N	1	2026-07-29 23:48:38	1	2026-07-29 23:48:38	0	1
20	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340320525】有一项【员工填写】任务待处理，请及时处理。	2	{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}	f	\N	1	2026-07-29 23:52:01	1	2026-07-29 23:52:01	0	1
21	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340320525】有一项【目标确认】任务待处理，请及时处理。	2	{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}	f	\N	1	2026-07-29 23:52:01	1	2026-07-29 23:52:01	0	1
22	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340320525】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}	f	\N	1	2026-07-29 23:52:01	1	2026-07-29 23:52:01	0	1
23	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340320525】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}	f	\N	1	2026-07-29 23:52:02	1	2026-07-29 23:52:02	0	1
24	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【员工填写】任务待处理，请及时处理。	2	{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	1	2026-07-29 23:53:06	1	2026-07-29 23:53:06	0	1
25	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【目标确认】任务待处理，请及时处理。	2	{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	1	2026-07-29 23:53:06	1	2026-07-29 23:53:06	0	1
84	100	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
26	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	1	2026-07-29 23:53:07	1	2026-07-29 23:53:07	0	1
27	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	1	2026-07-29 23:53:07	1	2026-07-29 23:53:07	0	1
28	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	100	2026-07-29 23:53:07	100	2026-07-29 23:53:07	0	1
29	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【API自测-申诉-1785340385940】的【考核评分】处理结果：已被驳回，请重新评分。	2	{"result":"已被驳回，请重新评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86,"actionName":"考核评分"}	f	\N	100	2026-07-29 23:53:07	100	2026-07-29 23:53:07	0	1
30	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	1	2026-07-29 23:53:07	1	2026-07-29 23:53:07	0	1
31	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	100	2026-07-29 23:53:07	100	2026-07-29 23:53:07	0	1
32	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【结果确认】任务待处理，请及时处理。	2	{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	1	2026-07-29 23:53:07	1	2026-07-29 23:53:07	0	1
33	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-申诉-1785340385940】有一项【申诉确认】任务待处理，请及时处理。	2	{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}	f	\N	1	2026-07-29 23:53:08	1	2026-07-29 23:53:08	0	1
34	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【API自测-申诉-1785340385940】的【绩效申诉】处理结果：已驳回，考核流程已结束。	2	{"result":"已驳回，考核流程已结束","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86,"actionName":"绩效申诉"}	f	\N	100	2026-07-29 23:53:08	100	2026-07-29 23:53:08	0	1
35	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-收尾-1785340445057-正常确认】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-正常确认","assessmentId":87}	f	\N	1	2026-07-29 23:54:05	1	2026-07-29 23:54:05	0	1
36	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-收尾-1785340445057-正常确认】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-正常确认","assessmentId":87}	f	\N	1	2026-07-29 23:54:05	1	2026-07-29 23:54:05	0	1
37	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-收尾-1785340445057-正常确认】有一项【结果确认】任务待处理，请及时处理。	2	{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-正常确认","assessmentId":87}	f	\N	1	2026-07-29 23:54:06	1	2026-07-29 23:54:06	0	1
38	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-收尾-1785340445057-员工归档删除】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-员工归档删除","assessmentId":88}	f	\N	1	2026-07-29 23:54:06	1	2026-07-29 23:54:06	0	1
39	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【API自测-收尾-1785340445057-员工归档删除】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-员工归档删除","assessmentId":88}	f	\N	1	2026-07-29 23:54:06	1	2026-07-29 23:54:06	0	1
40	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【员工填写】任务待处理，请及时处理。	2	{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	1	2026-07-30 00:27:26	1	2026-07-30 00:27:26	0	1
41	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【目标确认】任务待处理，请及时处理。	2	{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	1	2026-07-30 00:27:26	1	2026-07-30 00:27:26	0	1
42	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	1	2026-07-30 00:27:26	1	2026-07-30 00:27:26	0	1
43	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	1	2026-07-30 00:27:27	1	2026-07-30 00:27:27	0	1
44	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	100	2026-07-30 00:27:27	100	2026-07-30 00:27:27	0	1
45	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】的【考核评分】处理结果：已被驳回，请重新评分。	2	{"result":"已被驳回，请重新评分","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92,"actionName":"考核评分"}	f	\N	100	2026-07-30 00:27:27	100	2026-07-30 00:27:27	0	1
46	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	1	2026-07-30 00:27:27	1	2026-07-30 00:27:27	0	1
47	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	100	2026-07-30 00:27:27	100	2026-07-30 00:27:27	0	1
48	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【结果确认】任务待处理，请及时处理。	2	{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	1	2026-07-30 00:27:27	1	2026-07-30 00:27:27	0	1
49	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【申诉确认】任务待处理，请及时处理。	2	{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}	f	\N	1	2026-07-30 00:27:27	1	2026-07-30 00:27:27	0	1
50	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【VERIFIER-1785342445099-申诉全流程】的【绩效申诉】处理结果：已驳回，考核流程已结束。	2	{"result":"已驳回，考核流程已结束","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92,"actionName":"绩效申诉"}	f	\N	100	2026-07-30 00:27:27	100	2026-07-30 00:27:27	0	1
51	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-正常确认】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-正常确认","assessmentId":94}	f	\N	1	2026-07-30 00:27:28	1	2026-07-30 00:27:28	0	1
52	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-正常确认】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-正常确认","assessmentId":94}	f	\N	100	2026-07-30 00:27:28	100	2026-07-30 00:27:28	0	1
53	100	2	1062141	hrm_performance_task_pending	HRM	绩效计划【VERIFIER-1785342445099-正常确认】有一项【结果确认】任务待处理，请及时处理。	2	{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-正常确认","assessmentId":94}	f	\N	1	2026-07-30 00:27:28	1	2026-07-30 00:27:28	0	1
54	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【浏览器KPI计划-1785391365814】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"浏览器KPI计划-1785391365814","assessmentId":96}	f	\N	1	2026-07-30 14:16:27	1	2026-07-30 14:16:27	0	1
55	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【申诉确认】任务待处理，请及时处理。	2	{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 14:20:05	1	2026-07-30 14:20:05	0	1
56	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 14:21:01	1	2026-07-30 14:21:01	0	1
57	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【2026年7月绩效结果待确认】的【绩效申诉】处理结果：已通过，相关评分将重新处理。	2	{"result":"已通过，相关评分将重新处理","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2,"actionName":"绩效申诉"}	f	\N	1	2026-07-30 14:21:01	1	2026-07-30 14:21:01	0	1
60	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【浏览器全量回归 KPI 20260730（已修改）】有一项【员工自评】任务待处理，请及时处理。	2	{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"浏览器全量回归 KPI 20260730（已修改）","assessmentId":101}	f	\N	1	2026-07-30 19:50:28	1	2026-07-30 19:50:28	0	1
61	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效评分待处理】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7}	f	\N	1	2026-07-30 19:56:56	1	2026-07-30 19:56:56	0	1
62	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效评分待处理】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7}	f	\N	1	2026-07-30 19:58:28	1	2026-07-30 19:58:28	0	1
63	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【2026年7月绩效评分待处理】的【结果审核】处理结果：已驳回，请重新评分。	2	{"result":"已驳回，请重新评分","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7,"actionName":"结果审核"}	f	\N	1	2026-07-30 19:58:28	1	2026-07-30 19:58:28	0	1
85	103	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
64	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效评分待处理】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7}	f	\N	1	2026-07-30 19:59:13	1	2026-07-30 19:59:13	0	1
65	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 20:00:33	1	2026-07-30 20:00:33	0	1
66	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【结果确认】任务待处理，请及时处理。	2	{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 20:01:03	1	2026-07-30 20:01:03	0	1
67	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【申诉确认】任务待处理，请及时处理。	2	{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 20:03:17	1	2026-07-30 20:03:17	0	1
68	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【2026年7月绩效申诉待处理】的【绩效申诉】处理结果：已驳回，考核流程已结束。	2	{"result":"已驳回，考核流程已结束","route":"/hrm/portal/performance","planName":"2026年7月绩效申诉待处理","assessmentId":4,"actionName":"绩效申诉"}	f	\N	1	2026-07-30 20:04:31	1	2026-07-30 20:04:31	0	1
69	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 20:04:52	1	2026-07-30 20:04:52	0	1
70	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【2026年7月绩效结果待确认】的【绩效申诉】处理结果：已通过，相关评分将重新处理。	2	{"result":"已通过，相关评分将重新处理","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2,"actionName":"绩效申诉"}	f	\N	1	2026-07-30 20:04:52	1	2026-07-30 20:04:52	0	1
71	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 20:05:29	1	2026-07-30 20:05:29	0	1
72	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年7月绩效结果待确认】有一项【结果确认】任务待处理，请及时处理。	2	{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}	f	\N	1	2026-07-30 20:05:54	1	2026-07-30 20:05:54	0	1
73	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【浏览器目标确认回归 20260730】有一项【员工填写】任务待处理，请及时处理。	2	{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}	f	\N	1	2026-07-30 20:42:15	1	2026-07-30 20:42:15	0	1
74	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【浏览器目标确认回归 20260730】有一项【目标确认】任务待处理，请及时处理。	2	{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}	f	\N	1	2026-07-30 20:43:24	1	2026-07-30 20:43:24	0	1
75	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【浏览器目标确认回归 20260730】有一项【员工填写】任务待处理，请及时处理。	2	{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}	f	\N	1	2026-07-30 20:45:55	1	2026-07-30 20:45:55	0	1
76	1	2	1062142	hrm_performance_process_result	HRM	绩效计划【浏览器目标确认回归 20260730】的【目标确认】处理结果：已驳回，请重新填写指标。	2	{"result":"已驳回，请重新填写指标","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102,"actionName":"目标确认"}	f	\N	1	2026-07-30 20:45:55	1	2026-07-30 20:45:55	0	1
77	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【浏览器目标确认回归 20260730】有一项【目标确认】任务待处理，请及时处理。	2	{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}	f	\N	1	2026-07-30 20:47:14	1	2026-07-30 20:47:14	0	1
78	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年8月绩效指标待填写】有一项【指定员工评分】任务待处理，请及时处理。	2	{"stageName":"指定员工评分","route":"/hrm/portal/performance/assessment","planName":"2026年8月绩效指标待填写","assessmentId":108}	f	\N	1	2026-08-04 22:08:13	1	2026-08-04 22:08:13	0	1
79	1	2	1062141	hrm_performance_task_pending	HRM	绩效计划【2026年8月绩效指标待填写】有一项【结果审核】任务待处理，请及时处理。	2	{"stageName":"结果审核","route":"/hrm/portal/performance/assessment","planName":"2026年8月绩效指标待填写","assessmentId":108}	f	\N	1	2026-08-04 22:09:34	1	2026-08-04 22:09:34	0	1
80	104	2	1062144	pms_knowledge_document_shared	PMS 知识中心	知识文档“产品需求文档模板”已分享给您，查看地址：/pms/knowledge/detail/2?documentId=2	2	{"route":"/pms/knowledge/detail/2?documentId=2","documentTitle":"产品需求文档模板"}	f	\N	1	2026-08-19 17:47:02	1	2026-08-19 17:47:02	0	1
81	1	2	1062145	oa_schedule_reminder	OA 办公系统	日程“OA 迁移验收会议（已验证）”将于 2026-08-24 12:00 开始，查看地址：/oa/schedule	2	{"scheduleTitle":"OA 迁移验收会议（已验证）","startTime":"2026-08-24 12:00","route":"/oa/schedule"}	f	\N	1	2026-08-24 01:48:27	1	2026-08-24 01:48:27	0	1
82	142	2	1062144	pms_knowledge_document_shared	PMS 知识中心	知识文档“品牌视觉使用规范”已分享给您，查看地址：/pms/kb/detail/5?documentId=22	2	{"documentTitle":"品牌视觉使用规范","route":"/pms/kb/detail/5?documentId=22"}	f	\N	1	2026-08-25 16:15:49	1	2026-08-25 16:15:49	0	1
83	141	2	1062144	pms_knowledge_document_shared	PMS 知识中心	知识文档“品牌视觉使用规范”已分享给您，查看地址：/pms/kb/detail/5?documentId=22	2	{"documentTitle":"品牌视觉使用规范","route":"/pms/kb/detail/5?documentId=22"}	f	\N	1	2026-08-25 16:31:38	1	2026-08-25 16:31:38	0	1
86	104	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
87	112	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
88	115	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
89	117	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
90	118	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
91	139	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
92	143	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
93	144	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
94	240	2	1062146	oa_announcement_published	OA 办公系统	您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list	2	{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}	f	\N	1	2026-09-05 01:08:00	1	2026-09-05 01:08:00	0	1
95	1	2	1062145	oa_schedule_reminder	OA 办公系统	日程“OA验收-0916-定时提醒”将于 2026-09-17 00:12 开始，查看地址：/oa/schedule/calendar	2	{"scheduleTitle":"OA验收-0916-定时提醒","startTime":"2026-09-17 00:12","route":"/oa/schedule/calendar"}	f	\N	\N	2026-09-16 23:13:00	\N	2026-09-16 23:13:00	0	1
96	104	2	1062145	oa_schedule_reminder	OA 办公系统	日程“OA验收-0916-定时提醒”将于 2026-09-17 00:12 开始，查看地址：/oa/schedule/calendar	2	{"scheduleTitle":"OA验收-0916-定时提醒","startTime":"2026-09-17 00:12","route":"/oa/schedule/calendar"}	f	\N	\N	2026-09-16 23:13:00	\N	2026-09-16 23:13:00	0	1
\.


--
-- Data for Name: system_notify_template; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_notify_template (id, name, code, nickname, content, type, params, status, remark, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: system_oauth2_access_token; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_oauth2_access_token (id, user_id, user_type, user_info, access_token, refresh_token, client_id, scopes, expires_time, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
2	1	2	{"nickname":"燊霖数智","deptId":"103"}	0c400167f0584b24813570d20b88879f	91a35205d0044539bb51244547ecf7d9	default	\N	2026-11-16 17:02:19.740202	\N	2026-11-16 16:32:19.74464	\N	2026-11-16 16:32:19.74464	0	1
4	1	2	{"nickname":"燊霖数智","deptId":"103"}	93cf2b66b1814734b7233d862d9d9e02	0c5ef843a18a41a4ada3567f6035e371	default	\N	2026-11-16 17:07:06.080401	\N	2026-11-16 16:37:06.082364	\N	2026-11-16 16:37:06.082364	0	1
6	1	2	{"nickname":"燊霖数智","deptId":"103"}	01dccc1eda5f41e0b3190cb1dae2eeb7	8455487632d944a291965fb547f7b6c9	default	\N	2026-11-16 17:10:02.997634	\N	2026-11-16 16:40:03.002083	\N	2026-11-16 16:40:03.002083	0	1
8	1	2	{"nickname":"燊霖数智","deptId":"103"}	808a2a344b0c4dacb7006bd0c0adc70b	45b2b18f9cfc4aca9dd0011f80a4f022	default	\N	2026-11-16 18:04:27.613127	\N	2026-11-16 17:34:27.617252	\N	2026-11-16 17:34:27.617252	0	1
10	1	2	{"nickname":"燊霖数智","deptId":"103"}	9d4582223b44469f902c6a9d065d3e1d	b3c4f388575f42718a6b7612b08daec7	default	\N	2026-11-16 18:08:31.709165	\N	2026-11-16 17:38:31.713135	\N	2026-11-16 17:38:31.713135	0	1
12	1	2	{"nickname":"燊霖数智","deptId":"103"}	17c138c8146c4f4581c6fbf182795f05	4fff5abae6de4939958656bfa673a777	default	\N	2026-11-16 18:08:32.068159	\N	2026-11-16 17:38:32.069469	\N	2026-11-16 17:38:32.069469	0	1
14	1	2	{"nickname":"燊霖数智","deptId":"103"}	2b99f86655614c299c9c5d8912ad4a21	416eb7c34cfb4e4993bc7cedca6f3723	default	\N	2026-11-16 18:14:15.481942	\N	2026-11-16 17:44:15.486223	\N	2026-11-16 17:44:15.486223	0	1
16	1	2	{"nickname":"燊霖数智","deptId":"103"}	cfcaa660a2ed4652b4991785864b7a17	9887e19a8c294dbca196c7e00627c3aa	default	\N	2026-11-16 18:14:15.829634	\N	2026-11-16 17:44:15.830908	\N	2026-11-16 17:44:15.830908	0	1
18	1	2	{"nickname":"燊霖数智","deptId":"103"}	4b57c57555474c3ea58bab6fbc761578	db5d701b6f97477d8c1cb6200fc95ff5	default	\N	2026-11-16 18:14:15.932775	\N	2026-11-16 17:44:15.933893	\N	2026-11-16 17:44:15.933893	0	1
20	1	2	{"nickname":"燊霖数智","deptId":"103"}	30b95fa84322442ca5950bd9d35d81b7	cbb43d1bb1734fbe8b945af1f6962f72	default	\N	2026-11-16 18:16:04.87408	\N	2026-11-16 17:46:04.878434	\N	2026-11-16 17:46:04.878434	0	1
22	1	2	{"nickname":"燊霖数智","deptId":"103"}	38e51ce940a24b93a442482718fc2f99	b4c2e42d2189408f9c38003b7f5373e6	default	\N	2026-11-16 18:16:05.214798	\N	2026-11-16 17:46:05.216078	\N	2026-11-16 17:46:05.216078	0	1
24	1	2	{"nickname":"燊霖数智","deptId":"103"}	55462e509f4042c5b3802668840aead4	fedb8128a5c04f8caf84563231aaf6d4	default	\N	2026-11-16 18:16:05.301208	\N	2026-11-16 17:46:05.302792	\N	2026-11-16 17:46:05.302792	0	1
26	1	2	{"nickname":"燊霖数智","deptId":"103"}	625d8d2b8b3449d489ea1f004bb18eb0	21fc60f704eb4f0e8a44594b209f29c6	default	\N	2026-11-16 18:16:05.384197	\N	2026-11-16 17:46:05.385209	\N	2026-11-16 17:46:05.385209	0	1
28	1	2	{"nickname":"燊霖数智","deptId":"103"}	e69e74c955bc42cf97b13090866c1d1a	bd1dbfe78e834986ba05941e004784a5	default	\N	2026-11-16 18:16:05.468033	\N	2026-11-16 17:46:05.469517	\N	2026-11-16 17:46:05.469517	0	1
30	1	2	{"nickname":"燊霖数智","deptId":"103"}	73c150236f9341bc9d5e341890d95a7b	42bcc014295b4e00805e2a985ef0ceea	default	\N	2026-11-16 19:11:07.831811	\N	2026-11-16 18:41:07.833777	1	2026-11-16 18:44:50.107783	1	1
32	1	2	{"nickname":"燊霖数智","deptId":"103"}	45109cfe1d0441ca9880dccf8e72af62	45676fefc98a42a7b688d64efa34a46b	default	\N	2026-11-16 19:17:03.808271	\N	2026-11-16 18:47:03.809176	1	2026-11-16 19:12:04.227658	1	1
36	1	2	{"nickname":"燊霖数智","deptId":"103"}	3b8bb17e071b446f9e0b7012fd29bdb9	f434849d053d4c0587edf9cffa75f2d2	default	\N	2026-11-16 19:50:04.426111	\N	2026-11-16 19:20:04.426879	\N	2026-11-16 19:20:04.426879	0	1
34	1	2	{"nickname":"燊霖数智","deptId":"103"}	3733327a07a2432e965074fa41400f8f	8d069046d5eb49358fc04a47830a3b01	default	\N	2026-11-16 19:47:07.427643	\N	2026-11-16 19:17:07.428594	\N	2026-11-16 19:48:11.134476	1	1
37	1	2	{"nickname":"燊霖数智","deptId":"103"}	7fa77ca955dc494aa969e19db2ad9cab	8d069046d5eb49358fc04a47830a3b01	default	\N	2026-11-16 20:18:11.148291	\N	2026-11-16 19:48:11.153777	\N	2026-11-16 19:48:12.748039	1	1
38	1	2	{"nickname":"燊霖数智","deptId":"103"}	6fc5b472a9154cf2abc852065b0ad57e	8d069046d5eb49358fc04a47830a3b01	default	\N	2026-11-16 20:18:12.750784	\N	2026-11-16 19:48:12.751479	\N	2026-11-16 19:48:12.751479	0	1
40	1	2	{"nickname":"燊霖数智","deptId":"103"}	c1568501b7dd4533a1c5d1fdffdb1631	3b43bfc4675549dc9608d5f714573ef6	default	\N	2026-11-16 20:38:35.295061	\N	2026-11-16 20:08:35.29679	1	2026-11-16 20:13:44.470536	1	1
42	1	2	{"nickname":"燊霖数智","deptId":"103"}	a14fb46726ec4ff7b22ec2d58f06f45a	ce2666be6c864ab4a364232d96e21b2c	default	\N	2026-11-16 20:43:51.669035	\N	2026-11-16 20:13:51.669808	1	2026-11-16 20:31:49.117687	1	1
44	1	2	{"nickname":"燊霖数智","deptId":"103"}	c7ab7580089047e68557a0a8d057b37c	bfe2487b348649a593ff28d40235ce0e	default	\N	2026-11-16 21:08:29.836535	\N	2026-11-16 20:38:29.838175	\N	2026-11-16 21:09:16.106752	1	1
45	1	2	{"nickname":"燊霖数智","deptId":"103"}	21867b1b649f4b37afb60cb95175e89a	bfe2487b348649a593ff28d40235ce0e	default	\N	2026-11-16 21:39:16.109526	\N	2026-11-16 21:09:16.110987	\N	2026-11-16 21:41:15.849695	1	1
46	1	2	{"nickname":"燊霖数智","deptId":"103"}	8caefa452ca34c7480f6fe904a6664c7	bfe2487b348649a593ff28d40235ce0e	default	\N	2026-11-16 22:11:15.853292	\N	2026-11-16 21:41:15.854774	\N	2026-11-16 22:12:34.538688	1	1
47	1	2	{"nickname":"燊霖数智","deptId":"103"}	6693dd4c30fd489c892fbf82b36d2088	bfe2487b348649a593ff28d40235ce0e	default	\N	2026-11-16 22:42:34.542394	\N	2026-11-16 22:12:34.543635	\N	2026-11-16 22:12:34.543635	0	1
49	1	2	{"nickname":"燊霖数智","deptId":"103"}	ed627963df8e4c9ab2c5468ede6e0861	092572786ee149488c32f6677da4228f	default	\N	2026-11-16 22:54:03.765162	\N	2026-11-16 22:24:03.765896	\N	2026-11-16 22:24:03.765896	0	1
51	1	2	{"nickname":"燊霖数智","deptId":"103"}	e1862212f7244e1e9f87103153c2661b	4511fb2c92a7492687a371176f9fdf42	default	\N	2026-11-16 22:54:29.721937	\N	2026-11-16 22:24:29.723105	\N	2026-11-16 22:24:29.723105	0	1
53	1	2	{"nickname":"燊霖数智","deptId":"103"}	3a1b8bcb0b604ea08ec36956442016dd	6f5af98d7e2c4671b9e2f6296d22849c	default	\N	2026-11-16 22:58:53.783478	\N	2026-11-16 22:28:53.784116	\N	2026-11-16 22:28:53.784116	0	1
55	1	2	{"nickname":"燊霖数智","deptId":"103"}	4865019c75134064b0f55ef2f1d4e68e	c3663758fdd64e5797130cc926de3038	default	\N	2026-11-16 23:25:33.284701	\N	2026-11-16 22:55:33.285291	\N	2026-11-16 22:55:33.285291	0	1
57	1	2	{"nickname":"燊霖数智","deptId":"103"}	4e31575412ee4ea0af03bec2c47b2f3f	7fa5d9f409384152898027b3e57c1cac	default	\N	2026-11-16 23:26:40.701096	\N	2026-11-16 22:56:40.701976	\N	2026-11-16 22:56:40.701976	0	1
59	1	2	{"nickname":"燊霖数智","deptId":"103"}	e5206788e95a431abf22aea9f34f6b15	df7d4ea1e0af4d04b35f6ced0fe2c6b7	default	\N	2026-11-16 23:57:36.288652	\N	2026-11-16 23:27:36.290723	\N	2026-11-16 23:59:14.538805	1	1
60	1	2	{"nickname":"燊霖数智","deptId":"103"}	7edecc2efbc949d5947316644af1d438	df7d4ea1e0af4d04b35f6ced0fe2c6b7	default	\N	2026-11-17 00:29:14.545006	\N	2026-11-16 23:59:14.547211	\N	2026-11-16 23:59:14.547211	0	1
\.


--
-- Data for Name: system_oauth2_approve; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_oauth2_approve (id, user_id, user_type, client_id, scope, approved, expires_time, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
\.


--
-- Data for Name: system_oauth2_client; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) FROM stdin;
1	default	admin123	燊霖数智	http://test.sunlin.example.com/20250502/sort2_1746189740718.png	我是描述	0	1800	2592000	["https://www.iocoder.cn","https://doc.iocoder.cn"]	["password","authorization_code","implicit","refresh_token","client_credentials"]	["user.read","user.write"]	[]	["user.read","user.write"]	[]	{}	1	2022-05-11 21:47:12	1	2025-12-07 20:07:09	0
40	test	test2	biubiu	http://test.sunlin.example.com/20251227/javayuanma_1766829882970.jpg	啦啦啦啦	0	1800	43200	["https://www.iocoder.cn"]	["password","authorization_code","implicit"]	["user_info","projects"]	["user_info"]	[]	[]	{}	1	2022-05-12 00:28:20	1	2025-12-27 18:04:44	0
41	sunlin-sso-demo-by-code	test	基于授权码模式，如何实现 SSO 单点登录？	http://test.sunlin.example.com/it/20250502/sign_1746181948685.png	\N	0	1800	43200	["http://127.0.0.1:18080/callback.html"]	["authorization_code","refresh_token"]	["user.read","user.write"]	[]	[]	[]	\N	1	2022-09-29 13:28:31	1	2025-05-02 18:32:30	0
42	sunlin-sso-demo-by-password	test	基于密码模式，如何实现 SSO 单点登录？	http://test.sunlin.example.com/oauth2/20260615/iShot_2026-05-31_23.18.10.png	\N	0	1800	43200	["http://127.0.0.1:18080"]	["password","refresh_token"]	["user.read","user.write"]	[]	[]	[]	\N	1	2022-10-04 17:40:16	1	2026-06-15 18:58:30	0
\.


--
-- Data for Name: system_oauth2_code; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_oauth2_code (id, user_id, user_type, code, client_id, scopes, expires_time, redirect_uri, state, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
\.


--
-- Data for Name: system_oauth2_refresh_token; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_oauth2_refresh_token (id, user_id, refresh_token, user_type, client_id, scopes, expires_time, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	1	91a35205d0044539bb51244547ecf7d9	2	default	\N	2026-12-16 16:32:19.727455	\N	2026-11-16 16:32:19.73202	\N	2026-11-16 16:32:19.73202	0	1
3	1	0c5ef843a18a41a4ada3567f6035e371	2	default	\N	2026-12-16 16:37:06.069653	\N	2026-11-16 16:37:06.072634	\N	2026-11-16 16:37:06.072634	0	1
5	1	8455487632d944a291965fb547f7b6c9	2	default	\N	2026-12-16 16:40:02.9845	\N	2026-11-16 16:40:02.989587	\N	2026-11-16 16:40:02.989587	0	1
7	1	45b2b18f9cfc4aca9dd0011f80a4f022	2	default	\N	2026-12-16 17:34:27.600511	\N	2026-11-16 17:34:27.604911	\N	2026-11-16 17:34:27.604911	0	1
9	1	b3c4f388575f42718a6b7612b08daec7	2	default	\N	2026-12-16 17:38:31.695778	\N	2026-11-16 17:38:31.700371	\N	2026-11-16 17:38:31.700371	0	1
11	1	4fff5abae6de4939958656bfa673a777	2	default	\N	2026-12-16 17:38:32.062301	\N	2026-11-16 17:38:32.064454	\N	2026-11-16 17:38:32.064454	0	1
13	1	416eb7c34cfb4e4993bc7cedca6f3723	2	default	\N	2026-12-16 17:44:15.469368	\N	2026-11-16 17:44:15.47422	\N	2026-11-16 17:44:15.47422	0	1
15	1	9887e19a8c294dbca196c7e00627c3aa	2	default	\N	2026-12-16 17:44:15.824591	\N	2026-11-16 17:44:15.826472	\N	2026-11-16 17:44:15.826472	0	1
17	1	db5d701b6f97477d8c1cb6200fc95ff5	2	default	\N	2026-12-16 17:44:15.928607	\N	2026-11-16 17:44:15.930057	\N	2026-11-16 17:44:15.930057	0	1
19	1	cbb43d1bb1734fbe8b945af1f6962f72	2	default	\N	2026-12-16 17:46:04.860213	\N	2026-11-16 17:46:04.864622	\N	2026-11-16 17:46:04.864622	0	1
21	1	b4c2e42d2189408f9c38003b7f5373e6	2	default	\N	2026-12-16 17:46:05.208975	\N	2026-11-16 17:46:05.211168	\N	2026-11-16 17:46:05.211168	0	1
23	1	fedb8128a5c04f8caf84563231aaf6d4	2	default	\N	2026-12-16 17:46:05.295878	\N	2026-11-16 17:46:05.297474	\N	2026-11-16 17:46:05.297474	0	1
25	1	21fc60f704eb4f0e8a44594b209f29c6	2	default	\N	2026-12-16 17:46:05.379343	\N	2026-11-16 17:46:05.381178	\N	2026-11-16 17:46:05.381178	0	1
27	1	bd1dbfe78e834986ba05941e004784a5	2	default	\N	2026-12-16 17:46:05.463342	\N	2026-11-16 17:46:05.464803	\N	2026-11-16 17:46:05.464803	0	1
29	1	42bcc014295b4e00805e2a985ef0ceea	2	default	\N	2026-12-16 18:41:07.821685	\N	2026-11-16 18:41:07.825593	\N	2026-11-16 18:41:07.825593	1	1
31	1	45676fefc98a42a7b688d64efa34a46b	2	default	\N	2026-12-16 18:47:03.801937	\N	2026-11-16 18:47:03.80435	\N	2026-11-16 18:47:03.80435	1	1
33	1	8d069046d5eb49358fc04a47830a3b01	2	default	\N	2026-12-16 19:17:07.423005	\N	2026-11-16 19:17:07.424708	\N	2026-11-16 19:17:07.424708	0	1
35	1	f434849d053d4c0587edf9cffa75f2d2	2	default	\N	2026-12-16 19:20:04.42081	\N	2026-11-16 19:20:04.422601	\N	2026-11-16 19:20:04.422601	0	1
39	1	3b43bfc4675549dc9608d5f714573ef6	2	default	\N	2026-12-16 20:08:35.289866	\N	2026-11-16 20:08:35.291617	\N	2026-11-16 20:08:35.291617	1	1
41	1	ce2666be6c864ab4a364232d96e21b2c	2	default	\N	2026-12-16 20:13:51.665465	\N	2026-11-16 20:13:51.666863	\N	2026-11-16 20:13:51.666863	1	1
43	1	bfe2487b348649a593ff28d40235ce0e	2	default	\N	2026-12-16 20:38:29.831509	\N	2026-11-16 20:38:29.833188	\N	2026-11-16 20:38:29.833188	0	1
48	1	092572786ee149488c32f6677da4228f	2	default	\N	2026-12-16 22:24:03.761575	\N	2026-11-16 22:24:03.763067	\N	2026-11-16 22:24:03.763067	0	1
50	1	4511fb2c92a7492687a371176f9fdf42	2	default	\N	2026-12-16 22:24:29.717639	\N	2026-11-16 22:24:29.718812	\N	2026-11-16 22:24:29.718812	0	1
52	1	6f5af98d7e2c4671b9e2f6296d22849c	2	default	\N	2026-12-16 22:28:53.780128	\N	2026-11-16 22:28:53.781275	\N	2026-11-16 22:28:53.781275	0	1
54	1	c3663758fdd64e5797130cc926de3038	2	default	\N	2026-12-16 22:55:33.280711	\N	2026-11-16 22:55:33.282227	\N	2026-11-16 22:55:33.282227	0	1
56	1	7fa5d9f409384152898027b3e57c1cac	2	default	\N	2026-12-16 22:56:40.697042	\N	2026-11-16 22:56:40.698391	\N	2026-11-16 22:56:40.698391	0	1
58	1	df7d4ea1e0af4d04b35f6ced0fe2c6b7	2	default	\N	2026-12-16 23:27:36.27729	\N	2026-11-16 23:27:36.281836	\N	2026-11-16 23:27:36.281836	0	1
\.


--
-- Data for Name: system_operate_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_operate_log (id, trace_id, user_id, user_type, type, sub_type, biz_id, action, success, extra, request_method, request_url, user_ip, user_agent, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
\.


--
-- Data for Name: system_post; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
2	se	项目经理	2	0		admin	2021-01-05 17:03:48	1	2025-12-15 22:38:43	0	1
4	user	普通员工	4	0	111222	admin	2021-01-05 17:03:48	1	2025-03-24 21:32:40	0	1
5	HR	人力资源	5	0	`	1	2024-03-24 20:45:40	1	2025-03-29 19:08:10	0	1
7	test	测试	10	0	\N	1	2025-09-02 08:45:57	1	2025-09-02 08:45:57	0	1
\.


--
-- Data for Name: system_role; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	超级管理员	super_admin	1	1		0	1	超级管理员	admin	2021-01-05 17:03:48		2022-02-22 05:08:21	0	1
2	普通角色	common	2	2		0	1	普通角色	admin	2021-01-05 17:03:48		2022-02-22 05:08:20	0	1
3	CRM 管理员	crm_admin	2	1		0	1	CRM 专属角色	1	2024-02-24 10:51:13	1	2024-02-24 02:51:32	0	1
155	测试数据权限12	test-dp	4	2	[112,100,102,103,104,105,107,108]	0	2	1111	1	2025-03-31 14:58:06	1	2026-06-26 10:42:44	0	1
162	HRM团队负责人	hrm_team_leader	50	2		0	2	本地团队工作台演示角色	admin	2026-08-01 03:52:53	admin	2026-08-01 03:52:53	0	1
\.


--
-- Data for Name: system_role_menu; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
434	2	1	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
454	2	98	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
455	2	99	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
460	2	104	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
467	2	111	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
476	2	114	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
477	2	4	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
478	2	5	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
479	2	6	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
480	2	118	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
481	2	7	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
483	2	8	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
485	2	9	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
488	2	11	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
490	2	12	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
492	2	13	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
498	2	129	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
523	2	181	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
524	2	182	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
541	2	21	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
543	2	22	1	2022-02-22 13:09:12	1	2026-08-14 01:49:42	0	1
675	2	2	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
689	2	85	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
690	2	86	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
692	2	88	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
693	2	89	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
699	2	95	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
703	2	10	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
704	2	14	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
705	2	15	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
706	2	16	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
707	2	17	1	2022-02-22 13:16:57	1	2026-08-14 01:49:42	0	1
1991	2	46	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1992	2	47	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1993	2	48	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1994	2	49	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1995	2	50	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1996	2	51	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1997	2	52	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1998	2	53	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
1999	2	54	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2000	2	55	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2001	2	56	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2002	2	57	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2003	2	58	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2004	2	59	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2005	2	60	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2006	2	61	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2007	2	62	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2008	2	63	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2009	2	64	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2010	2	65	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2011	2	66	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2012	2	67	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2013	2	68	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2014	2	69	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2015	2	70	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2016	2	71	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2017	2	72	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2018	2	73	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2019	2	74	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2020	2	75	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2021	2	271	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2022	2	76	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2023	2	77	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2024	2	78	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2025	2	79	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2026	2	80	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2027	2	81	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2028	2	82	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2029	2	83	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2034	2	84	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2036	2	87	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2037	2	90	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2038	2	91	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2039	2	92	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2040	2	93	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2041	2	94	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2042	2	96	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2043	2	97	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2044	2	100	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2045	2	101	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2046	2	102	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2047	2	103	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2048	2	105	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2049	2	106	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2050	2	107	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2051	2	108	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2052	2	109	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2053	2	110	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2054	2	112	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2055	2	113	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2061	2	119	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2062	2	120	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2063	2	121	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2064	2	122	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2066	2	123	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2067	2	124	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2068	2	125	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2069	2	126	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2070	2	127	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2071	2	128	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2072	2	18	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2073	2	130	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2074	2	19	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2075	2	131	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2076	2	20	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2077	2	132	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2078	2	133	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2079	2	134	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2080	2	135	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2081	2	136	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2082	2	137	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2086	2	141	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2087	2	142	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2088	2	143	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2092	2	147	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2099	2	183	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2100	2	184	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2101	2	185	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2102	2	186	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2103	2	187	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2104	2	188	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2105	2	189	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2106	2	190	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2107	2	191	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2108	2	192	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2109	2	193	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2117	2	195	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2118	2	196	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2119	2	197	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2120	2	198	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2121	2	199	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2122	2	200	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2123	2	201	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2124	2	202	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2125	2	203	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2126	2	204	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2127	2	205	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2128	2	206	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2129	2	23	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2130	2	24	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2131	2	25	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2132	2	26	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2133	2	27	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2134	2	28	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2135	2	29	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2136	2	30	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2137	2	31	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2138	2	32	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2139	2	33	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2140	2	34	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2141	2	35	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2143	2	37	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2145	2	39	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2146	2	40	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2147	2	41	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2148	2	42	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2149	2	43	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2150	2	44	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2151	2	45	1	2023-01-25 08:42:52	1	2026-08-14 01:49:42	0	1
2152	2	207	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2153	2	208	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2154	2	209	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2156	2	211	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2157	2	212	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2158	2	213	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2159	2	214	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2161	2	216	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2162	2	217	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2163	2	218	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2164	2	219	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2171	2	226	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2172	2	227	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2173	2	228	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2174	2	229	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2177	2	232	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2178	2	233	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2179	2	234	1	2023-01-25 08:42:58	1	2026-08-14 01:49:42	0	1
2181	2	221	1	2023-01-25 08:43:12	1	2026-08-14 01:49:42	0	1
2182	2	222	1	2023-01-25 08:43:12	1	2026-08-14 01:49:42	0	1
2183	2	223	1	2023-01-25 08:43:12	1	2026-08-14 01:49:42	0	1
2184	2	224	1	2023-01-25 08:43:12	1	2026-08-14 01:49:42	0	1
5779	2	772	1	2024-07-07 20:39:38	1	2026-08-14 01:49:42	0	1
5780	2	773	1	2024-07-07 20:39:38	1	2026-08-14 01:49:42	0	1
5781	2	791	1	2024-07-07 20:39:38	1	2026-08-14 01:49:42	0	1
5782	2	792	1	2024-07-07 20:39:38	1	2026-08-14 01:49:42	0	1
5784	2	470	1	2024-07-07 20:39:38	1	2026-08-14 01:49:42	0	1
5785	2	235	1	2024-07-07 20:39:38	1	2026-08-14 01:49:42	0	1
6104	155	886	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6105	155	887	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6106	155	888	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6107	155	889	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6108	155	890	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6110	155	892	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6111	155	893	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6112	155	894	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6113	155	895	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6114	155	896	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6115	155	897	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6116	155	898	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6117	155	899	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6119	155	861	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6121	155	863	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6122	155	864	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6123	155	865	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6124	155	866	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6125	155	867	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6127	155	869	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6128	155	870	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6129	155	871	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6130	155	872	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6131	155	873	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6133	155	875	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6134	155	876	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6135	155	877	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6136	155	878	1	2025-04-01 13:49:30	1	2026-08-14 01:49:42	0	1
6294	2	115	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6295	2	116	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6296	2	117	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6297	2	747	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6298	2	748	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6299	2	749	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6300	2	750	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6301	2	751	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6302	2	752	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6303	2	753	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6304	2	148	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6305	2	754	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6306	2	149	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6307	2	755	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6308	2	150	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6309	2	756	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6310	2	151	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6311	2	757	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6312	2	152	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6313	2	758	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6314	2	153	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6315	2	759	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6316	2	154	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6317	2	760	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6318	2	155	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6319	2	761	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6320	2	156	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6321	2	762	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6322	2	157	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6323	2	763	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6324	2	158	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6325	2	764	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6326	2	765	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6327	2	160	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6328	2	766	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6329	2	161	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6330	2	767	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6331	2	162	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6332	2	768	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6333	2	163	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6334	2	164	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6335	2	165	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6336	2	166	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6337	2	167	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6338	2	168	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6339	2	169	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6340	2	170	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6341	2	171	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6342	2	172	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6343	2	173	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6344	2	174	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6345	2	175	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6346	2	176	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6347	2	177	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6348	2	178	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6349	2	179	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6350	2	180	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6351	2	848	1	2026-01-04 18:09:41	1	2026-08-14 01:49:42	0	1
6353	1	1170	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0	1
6354	1	1171	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0	1
6355	1	1172	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0	1
6356	1	1173	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0	1
6357	1	1174	1	2026-02-19 04:24:53	1	2026-08-14 01:49:42	0	1
6358	1	1216		2026-03-30 03:11:59		2026-08-14 01:49:42	0	0
6359	1	1216		2026-03-30 03:13:05		2026-08-14 01:49:42	0	1
6360	2	1216		2026-03-30 03:13:05		2026-08-14 01:49:42	0	1
6361	3	1216		2026-03-30 03:13:05		2026-08-14 01:49:42	0	1
6364	155	1216		2026-03-30 03:13:05		2026-08-14 01:49:42	0	1
6366	2	1349	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0	1
6368	2	1351	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0	1
6369	2	1352	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0	1
6370	2	1353	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0	1
6371	2	1354	1	2026-05-09 16:11:01	1	2026-08-14 01:49:42	0	1
6638	155	1185	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6639	155	272	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6640	155	273	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6641	155	274	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6642	155	275	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6643	155	276	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6644	155	277	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6645	155	278	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6646	155	279	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6647	155	280	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6648	155	281	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6650	155	282	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6651	155	283	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6652	155	284	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6653	155	285	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6654	155	286	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6655	155	952	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6656	155	287	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6657	155	953	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6658	155	288	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6659	155	954	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6660	155	289	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6661	155	955	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6662	155	290	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6663	155	956	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6664	155	291	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6665	155	292	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6666	155	293	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6667	155	294	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6668	155	295	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6669	155	296	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6670	155	297	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6671	155	298	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6672	155	299	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6673	155	300	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6674	155	301	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6675	155	302	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6676	155	303	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6677	155	304	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6678	155	305	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6679	155	306	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6680	155	307	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6681	155	308	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6682	155	309	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6683	155	310	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6684	155	311	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6685	155	312	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6686	155	313	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6687	155	314	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6688	155	315	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6689	155	316	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6690	155	317	1	2026-06-10 09:04:18	1	2026-08-14 01:49:42	0	1
6692	2	1637	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6693	1	1637	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6694	2	1638	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6695	1	1638	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6696	2	1639	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6697	1	1639	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6698	2	1640	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6699	1	1640	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6700	2	1641	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6701	1	1641	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6702	2	1642	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6703	1	1642	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6704	2	1643	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6705	1	1643	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6706	2	1644	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6707	1	1644	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6708	2	1645	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6709	1	1645	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6710	2	1646	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6711	1	1646	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6712	2	1647	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6713	1	1647	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6714	2	1648	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6715	1	1648	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6716	2	1649	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6717	1	1649	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6718	2	1651	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6719	1	1651	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6720	2	1652	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6721	1	1652	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6722	2	1653	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6723	1	1653	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6724	2	1654	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6725	1	1654	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6726	2	1655	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6727	1	1655	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6728	2	1656	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6729	1	1656	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6730	2	1657	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6731	1	1657	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6732	2	1658	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6733	1	1658	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6734	2	1659	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6735	1	1659	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6736	2	1660	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6737	1	1660	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6738	2	1661	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6739	1	1661	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6740	2	1662	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6741	1	1662	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6742	2	1663	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6743	1	1663	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6744	2	1664	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6745	1	1664	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6746	2	1665	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6747	1	1665	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6748	2	1666	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6749	1	1666	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6750	2	1667	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6751	1	1667	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6752	2	1668	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6753	1	1668	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6754	2	1669	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6755	1	1669	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6756	2	1670	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6757	1	1670	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6758	2	1671	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6759	1	1671	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6760	2	1672	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6761	1	1672	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6762	2	1673	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6763	1	1673	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6776	2	1674	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6777	1	1674	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6778	2	1675	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6779	1	1675	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6780	2	1676	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6781	1	1676	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6782	2	1677	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6783	1	1677	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6784	2	1678	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6785	1	1678	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6788	2	1680	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6789	1	1680	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6790	2	1681	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6791	1	1681	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6792	2	1682	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6793	1	1682	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6794	2	1683	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6795	1	1683	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6810	2	1695	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6811	1	1695	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6812	2	1696	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6813	1	1696	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6818	2	1699	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6819	1	1699	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6822	2	1701	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6823	1	1701	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6824	2	1702	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6825	1	1702	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6826	2	1703	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6827	1	1703	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6828	2	1704	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6829	1	1704	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6830	2	1705	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6831	1	1705	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6832	2	1706	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6833	1	1706	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6834	2	1707	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6835	1	1707	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6836	2	1708	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6837	1	1708	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6838	2	1709	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6839	1	1709	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6840	2	1710	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6841	1	1710	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6842	2	1711	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6843	1	1711	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6844	2	1712	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6845	1	1712	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6846	2	1713	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6847	1	1713	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6848	2	1714	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6849	1	1714	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6850	2	1715	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6851	1	1715	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6852	2	1716	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6853	1	1716	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6854	2	1717	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6855	1	1717	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6858	2	1719	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6859	1	1719	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6860	2	1720	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6861	1	1720	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6862	2	1721	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6863	1	1721	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6864	2	1722	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6865	1	1722	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6866	2	1723	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6867	1	1723	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6886	2	1733	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6887	1	1733	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6890	2	1735	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6891	1	1735	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6892	2	1736	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6893	1	1736	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6894	2	1737	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6895	1	1737	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6896	2	1738	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6897	1	1738	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6898	2	1739	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6899	1	1739	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6900	2	1740	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6901	1	1740	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6902	2	1741	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6903	1	1741	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6904	2	1742	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6905	1	1742	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6906	2	1743	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6907	1	1743	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6908	2	1744	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6909	1	1744	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6910	2	1745	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6911	1	1745	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6912	2	1746	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6913	1	1746	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6914	2	1747	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6915	1	1747	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6916	2	1748	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6917	1	1748	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6918	2	1749	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6919	1	1749	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6920	2	1750	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6921	1	1750	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6922	2	1751	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6923	1	1751	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6924	2	1752	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6925	1	1752	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6928	2	1754	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6929	1	1754	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6930	2	1755	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6931	1	1755	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6932	2	1756	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6933	1	1756	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6934	2	1757	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6935	1	1757	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6936	2	1758	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6937	1	1758	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6938	2	1759	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6939	1	1759	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6940	2	1760	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6941	1	1760	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6942	2	1761	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6943	1	1761	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6944	2	1762	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6945	1	1762	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6946	2	1763	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6947	1	1763	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6948	2	1764	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6949	1	1764	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6950	2	1765	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6951	1	1765	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6952	2	1766	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6953	1	1766	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6954	2	1767	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6955	1	1767	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6956	2	1768	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6957	1	1768	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6958	2	1769	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6959	1	1769	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6960	2	1770	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6961	1	1770	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6962	2	1771	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6963	1	1771	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6964	2	1772	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6965	1	1772	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6966	2	1773	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6967	1	1773	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6968	2	1774	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
6969	1	1774	1	2026-07-04 13:08:34	1	2026-08-14 01:49:42	0	1
7203	2	1781	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7204	1	1781	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7205	2	1782	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7206	1	1782	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7207	2	1783	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7208	1	1783	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7209	2	1784	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7210	1	1784	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7211	2	1785	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7212	1	1785	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7215	2	1787	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7216	1	1787	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7217	2	1788	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7218	1	1788	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7219	2	1789	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7220	1	1789	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7221	2	1790	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7222	1	1790	admin	2026-07-04 14:38:03	admin	2026-08-14 01:49:42	0	1
7268	1	1799	admin	2026-07-04 18:47:25	admin	2026-08-14 01:49:42	0	1
7269	1	1798	admin	2026-07-04 18:47:25	admin	2026-08-14 01:49:42	0	1
7272	2	1799	admin	2026-07-04 18:47:25	admin	2026-08-14 01:49:42	0	1
7273	2	1798	admin	2026-07-04 18:47:25	admin	2026-08-14 01:49:42	0	1
7586	1	1650	admin	2026-07-06 17:51:09	admin	2026-08-14 01:49:42	0	1
7587	2	1650	admin	2026-07-06 17:51:09	admin	2026-08-14 01:49:42	0	1
7652	1	1837	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7653	1	1836	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7654	1	1835	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7655	1	1834	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7656	1	1833	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7657	1	1832	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7658	2	1837	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7659	2	1836	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7660	2	1835	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7661	2	1834	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7662	2	1833	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7663	2	1832	admin	2026-07-07 07:13:54	admin	2026-08-14 01:49:42	0	1
7730	2	1685	admin	2026-07-07 08:02:38	admin	2026-08-14 01:49:42	0	1
7731	1	1685	admin	2026-07-07 08:02:38	admin	2026-08-14 01:49:42	0	1
7897	2	1855	admin	2026-07-08 06:45:51	admin	2026-08-14 01:49:42	0	1
7898	1	1855	admin	2026-07-08 06:45:51	admin	2026-08-14 01:49:42	0	1
7899	2	1856	admin	2026-07-08 06:45:51	admin	2026-08-14 01:49:42	0	1
7900	1	1856	admin	2026-07-08 06:45:51	admin	2026-08-14 01:49:42	0	1
8097	1	1779	admin	2026-07-08 13:39:37	admin	2026-08-14 01:49:42	0	1
8099	2	1779	admin	2026-07-08 13:39:37	admin	2026-08-14 01:49:42	0	1
8292	1	1863	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8293	1	1862	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8294	1	1861	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8295	1	1860	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8296	1	1859	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8297	1	1858	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8298	2	1863	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8299	2	1862	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8300	2	1861	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8301	2	1860	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8302	2	1859	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8303	2	1858	admin	2026-07-08 17:33:49	admin	2026-08-14 01:49:42	0	1
8307	2	1800	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8308	1	1800	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8309	2	1801	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8310	1	1801	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8311	2	1802	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8312	1	1802	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8313	2	1803	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8314	1	1803	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8315	2	1804	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8316	1	1804	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8317	2	1805	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8318	1	1805	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8319	2	1806	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8320	1	1806	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8321	2	1807	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8322	1	1807	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8323	2	1808	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8324	1	1808	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8327	2	1810	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8328	1	1810	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8329	2	1811	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8330	1	1811	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8331	2	1812	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8332	1	1812	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8333	2	1813	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8334	1	1813	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8335	2	1814	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8336	1	1814	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8337	2	1815	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8338	1	1815	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8339	2	1816	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8340	1	1816	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8341	2	1817	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8342	1	1817	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8343	2	1818	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8344	1	1818	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8345	2	1819	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8346	1	1819	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8347	2	1821	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8348	1	1821	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8349	2	1822	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8350	1	1822	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8351	2	1823	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8352	1	1823	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8353	2	1824	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8354	1	1824	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8355	2	1825	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8356	1	1825	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8357	2	1826	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8358	1	1826	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8359	2	1827	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8360	1	1827	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8361	2	1828	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8362	1	1828	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8363	2	1829	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8364	1	1829	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8365	2	1830	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8366	1	1830	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8367	2	1831	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8368	1	1831	admin	2026-07-08 21:12:44	admin	2026-08-14 01:49:42	0	1
8377	1	1820	admin	2026-07-09 10:01:01	admin	2026-08-14 01:49:42	0	1
8378	2	1820	admin	2026-07-09 10:01:01	admin	2026-08-14 01:49:42	0	1
8498	2	1477	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8500	2	1479	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8501	2	1480	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8502	2	1185	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8503	2	1481	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8504	2	1482	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8505	2	1483	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8506	2	1484	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8508	2	1486	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8510	2	1488	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8511	2	1489	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8512	2	1490	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8514	2	1492	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8515	2	1493	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8516	2	1494	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8517	2	1495	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8519	2	1497	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8520	2	1498	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8521	2	1499	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8522	2	1500	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8523	2	1501	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8524	2	1502	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8525	2	1503	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8526	2	1504	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8528	2	1505	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8530	2	1507	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8531	2	1508	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8532	2	1509	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8534	2	1511	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8535	2	1512	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8536	2	1513	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8537	2	1514	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8539	2	1516	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8540	2	1517	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8541	2	1518	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8542	2	1519	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8543	2	1520	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8545	2	1522	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8546	2	1523	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8548	2	1525	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8549	2	1526	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8551	2	1528	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8552	2	1529	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8553	2	1530	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8554	2	1531	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8555	2	1532	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8556	2	1533	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8558	2	1535	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8559	2	1536	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8560	2	1537	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8561	2	1538	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8562	2	1539	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8564	2	1541	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8565	2	1542	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8566	2	1543	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8568	2	1545	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8569	2	1546	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8570	2	1547	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8571	2	1548	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8573	2	1550	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8574	2	1551	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8575	2	1552	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8576	2	1553	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8578	2	1555	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8579	2	1556	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8580	2	1557	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8581	2	1558	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8583	2	1560	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8584	2	1561	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8585	2	1562	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8586	2	1563	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8587	2	1564	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8588	2	1565	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8589	2	1566	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8591	2	1568	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8592	2	1569	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8594	2	1571	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8596	2	1573	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8597	2	1574	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8598	2	1575	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8599	2	1576	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8600	2	1577	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8601	2	1578	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8603	2	1580	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8604	2	1581	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8605	2	1582	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8606	2	1583	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8607	2	1584	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8608	2	1585	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8610	2	1587	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8611	2	1588	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8612	2	1589	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8613	2	1590	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8614	2	1591	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8616	2	1593	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8617	2	1594	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8618	2	1595	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8619	2	1596	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8621	2	1598	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8622	2	1599	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8623	2	1600	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8624	2	1601	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8626	2	1603	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8627	2	1604	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8628	2	1605	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8629	2	1606	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8630	2	1607	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8631	2	1608	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8632	2	1609	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8634	2	1611	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8640	2	1619	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8641	2	1620	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8642	2	1621	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8643	2	1623	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8645	2	1625	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8646	2	1626	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8647	2	1627	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8648	2	1628	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8650	2	1631	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8651	2	1632	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8652	2	1633	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8653	2	1634	1	2026-07-30 20:51:50	1	2026-08-14 01:49:42	0	1
8656	2	1636	admin	2026-07-30 14:45:41	admin	2026-08-14 01:49:42	0	1
8661	162	1613	admin	2026-08-01 03:52:53	admin	2026-08-14 01:49:42	0	1
8663	2	1848	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8664	2	1841	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8665	2	1840	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8666	2	1839	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8667	2	1838	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8668	1	1848	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8669	1	1841	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8670	1	1840	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8671	1	1839	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8672	1	1838	admin	2026-08-01 12:20:39	admin	2026-08-14 01:49:42	0	1
8679	1	1611	admin	2026-08-04 14:30:28	admin	2026-08-14 01:49:42	0	1
8681	1	1613	admin	2026-08-04 14:30:28	admin	2026-08-14 01:49:42	0	1
8686	2	1613	admin	2026-08-04 14:30:28	admin	2026-08-14 01:49:42	0	1
8697	2	1947	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8698	1	1947	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8699	2	1948	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8700	1	1948	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8701	2	1949	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8702	1	1949	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8703	2	1950	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8704	1	1950	1	2026-08-12 22:33:55	1	2026-08-14 01:49:42	0	1
8750	2	12475	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8751	1	12475	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8752	2	12476	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8753	1	12476	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8754	2	12477	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8755	1	12477	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8756	2	12478	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8757	1	12478	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8758	2	12479	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8759	1	12479	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8862	1	12572	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8863	1	12571	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8864	1	12570	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8865	2	12572	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8866	2	12571	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8867	2	12570	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8887	1	12098	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8888	1	12097	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8889	1	12096	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8890	1	12095	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8891	1	12094	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8892	1	12093	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8893	1	12092	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8894	1	12091	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8895	2	12098	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8896	2	12097	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8897	2	12096	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8898	2	12095	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8899	2	12094	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8900	2	12093	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8901	2	12092	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8902	2	12091	admin	2026-08-24 01:35:40	admin	2026-08-24 01:35:40	0	1
8925	2	12132	1	2026-08-26 20:03:34	1	2026-08-26 20:03:34	0	1
8926	1	12132	1	2026-08-26 20:03:34	1	2026-08-26 20:03:34	0	1
8932	2	12710	admin	2026-08-27 16:13:58	admin	2026-08-27 16:13:58	0	1
8940	1	12710	admin	2026-08-27 16:13:58	admin	2026-08-27 16:13:58	0	1
9072	1	12554	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9073	1	12553	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9074	1	12552	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9075	1	12551	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9076	1	12550	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9077	2	12554	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9078	2	12553	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9079	2	12552	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9080	2	12551	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9081	2	12550	admin	2026-08-27 22:06:45	admin	2026-08-27 22:06:45	0	1
9082	2	12153	1	2026-09-05 21:07:19	1	2026-09-05 21:07:19	0	1
9083	1	12153	1	2026-09-05 21:07:19	1	2026-09-05 21:07:19	0	1
9086	1	8266	1	2026-09-08 20:02:11	1	2026-09-08 20:02:11	0	1
9087	1	12900	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9088	1	12901	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9089	1	12902	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9090	1	12903	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9091	1	12904	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9092	1	12905	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9093	1	12906	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9094	1	12907	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9095	1	12908	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9096	1	12909	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9097	1	12910	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9098	1	12911	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
9099	1	12912	1	2026-09-13 21:44:49	1	2026-09-13 21:44:49	0	1
\.


--
-- Data for Name: system_sms_channel; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_sms_channel (id, signature, code, status, remark, api_key, api_secret, callback_url, creator, create_time, updater, update_time, deleted) FROM stdin;
2	Ballcat	ALIYUN	0	你要改哦，只有我可以用！！！！	LTAI5tCnKso2uG3kJ5gRav88	fGJ5SNXL7P1NHNRmJ7DJaMJGPyE55C	\N		2021-03-31 11:53:10	1	2024-08-04 08:53:26	0
4	测试渠道	DEBUG_DING_TALK	0	123	696b5d8ead48071237e4aa5861ff08dbadb2b4ded1c688a7b7c9afc615579859	SEC5c4e5ff888bc8a9923ae47f59e7ccd30af1f14d93c55b4e2c9cb094e35aeed67	\N	1	2021-04-13 00:23:14	1	2022-03-27 20:29:49	0
7	mock腾讯云	TENCENT	0	123	1 2	2 3		1	2024-09-30 08:53:45	1	2025-12-20 11:30:18	0
\.


--
-- Data for Name: system_sms_code; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_sms_code (id, mobile, code, create_ip, scene, today_index, used, used_time, used_ip, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
\.


--
-- Data for Name: system_sms_log; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_sms_log (id, channel_id, channel_code, template_id, template_code, template_type, template_content, template_params, api_template_id, mobile, user_id, user_type, send_status, send_time, api_send_code, api_send_msg, api_request_id, api_serial_no, receive_status, receive_time, api_receive_code, api_receive_msg, creator, create_time, updater, update_time, deleted) FROM stdin;
\.


--
-- Data for Name: system_sms_template; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) FROM stdin;
2	1	0	test_01	测试验证码短信	正在进行登录操作{operation}，您的验证码是{code}	["operation","code"]	测试备注	4383920	4	DEBUG_DING_TALK		2021-03-31 10:49:38	1	2024-08-18 11:57:18	0
3	1	0	test_02	公告通知	您的验证码{code}，该验证码5分钟内有效，请勿泄漏于他人！	["code"]	\N	SMS_207945135	2	ALIYUN		2021-03-31 11:56:30	1	2021-04-10 01:22:02	0
6	3	0	test-01	测试模板	哈哈哈 {name}	["name"]	f哈哈哈	4383920	4	DEBUG_DING_TALK	1	2021-04-10 01:07:21	1	2024-08-18 11:57:07	0
7	3	0	test-04	测试下	老鸡{name}，牛逼{code}	["name","code"]	哈哈哈哈	suibian	7	DEBUG_DING_TALK	1	2021-04-13 00:29:53	1	2024-09-30 00:56:24	0
8	1	0	user-sms-login	前台用户短信登录	您的验证码是{code}	["code"]	\N	4372216	4	DEBUG_DING_TALK	1	2021-10-11 08:10:00	1	2024-08-18 11:57:06	0
9	2	0	bpm_task_assigned	【工作流】任务被分配	您收到了一条新的待办任务：{processInstanceName}-{taskName}，申请人：{startUserNickname}，处理链接：{detailUrl}	["processInstanceName","taskName","startUserNickname","detailUrl"]	\N	suibian	4	DEBUG_DING_TALK	1	2022-01-21 22:31:19	1	2022-01-22 00:03:36	0
10	2	0	bpm_process_instance_reject	【工作流】流程被不通过	您的流程被审批不通过：{processInstanceName}，原因：{reason}，查看链接：{detailUrl}	["processInstanceName","reason","detailUrl"]	\N	suibian	4	DEBUG_DING_TALK	1	2022-01-22 00:03:31	1	2022-05-01 12:33:14	0
11	2	0	bpm_process_instance_approve	【工作流】流程被通过	您的流程被审批通过：{processInstanceName}，查看链接：{detailUrl}	["processInstanceName","detailUrl"]	\N	suibian	4	DEBUG_DING_TALK	1	2022-01-22 00:04:31	1	2022-03-27 20:32:21	0
12	2	0	demo	演示模板	我就是测试一下下	[]	\N	biubiubiu	4	DEBUG_DING_TALK	1	2022-04-10 23:22:49	1	2024-08-18 11:57:04	0
14	1	0	user-update-mobile	会员用户 - 修改手机	您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！	["code"]		null	4	DEBUG_DING_TALK	1	2023-08-19 18:58:01	1	2023-08-19 11:34:04	0
15	1	0	user-update-password	会员用户 - 修改密码	您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！	["code"]		null	4	DEBUG_DING_TALK	1	2023-08-19 18:58:01	1	2023-08-19 11:34:18	0
16	1	0	user-reset-password	会员用户 - 重置密码	您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！	["code"]		null	4	DEBUG_DING_TALK	1	2023-08-19 18:58:01	1	2023-12-02 22:35:27	0
17	2	0	bpm_task_timeout	【工作流】任务审批超时	您收到了一条超时的待办任务：{processInstanceName}-{taskName}，处理链接：{detailUrl}	["processInstanceName","taskName","detailUrl"]		X	4	DEBUG_DING_TALK	1	2024-08-16 21:59:15	1	2024-08-16 21:59:34	0
18	1	0	admin-reset-password	后台用户 - 忘记密码	您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！	["code"]		null	4	DEBUG_DING_TALK	1	2025-03-16 14:19:34	1	2025-03-16 14:19:45	0
19	1	0	admin-sms-login	后台用户短信登录	您的验证码是{code}	["code"]		4372216	4	DEBUG_DING_TALK	1	2025-04-08 09:36:03	1	2025-04-08 09:36:17	0
\.


--
-- Data for Name: system_social_client; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	钉钉	20	2	dingvrnreaje3yqvzhxg	i8E6iZyDvZj51JIb0tYsYfVQYOks9Cq1lgryEjFRqC79P3iJcrxEwT6Qk2QvLrLI	\N	\N	0		2023-10-18 11:21:18	1	2023-12-20 21:28:26	1	1
3	微信公众号	31	1	wx5b23ba7a5589ecbb	2a7b3b20c537e52e74afd395eb85f61f	\N	\N	0		2023-10-18 16:07:46	1	2023-12-20 21:28:23	1	1
43	微信小程序	34	1	wx63c280fe3248a3e7	6f270509224a7ae1296bbf1c8cb97aed	\N	\N	0		2023-10-19 13:37:41	1	2023-12-20 21:28:25	1	1
44	1	10	1	2	3	\N	\N	0	1	2025-04-06 20:36:28	1	2025-04-06 20:43:12	1	1
45	1	10	1	2	3	\N	\N	1	1	2025-09-06 20:26:15	1	2025-09-06 20:27:55	1	1
46	1	10	1	2	3	\N	\N	0	1	2025-11-29 16:04:23	1	2025-11-29 16:04:26	1	1
47	123	10	1	1	2	3	\N	0	1	2025-12-21 10:27:02	1	2025-12-21 10:27:20	1	1
\.


--
-- Data for Name: system_social_user; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_social_user (id, type, openid, token, raw_token_info, nickname, avatar, raw_user_info, code, state, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
\.


--
-- Data for Name: system_social_user_bind; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_social_user_bind (id, user_id, user_type, social_type, social_user_id, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
\.


--
-- Data for Name: system_tenant; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) FROM stdin;
1	燊霖数智	\N	管理员	17321315478	0	www.iocoder.cn,127.0.0.1:3000,wxc4598c446f8a9cb3	0	2099-02-19 17:14:16	9999	1	2021-01-05 17:03:47	1	2025-08-19 05:18:41	0
\.


--
-- Data for Name: system_tenant_package; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_tenant_package (id, name, status, remark, menu_ids, creator, create_time, updater, update_time, deleted) FROM stdin;
111	普通套餐	0	小功能	[1, 2, 3, 53, 54, 55, 56, 57, 58, 59, 60, 61, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 114, 115, 116, 117, 4, 5, 6, 118, 7, 119, 120, 121, 10, 122, 11, 123, 124, 14, 125, 15, 126, 16, 127, 17, 128, 349, 18, 129, 130, 19, 131, 20, 132, 133, 134, 135, 136, 137, 141, 142, 143, 747, 748, 147, 749, 750, 751, 752, 753, 754, 148, 755, 149, 150, 756, 151, 757, 152, 758, 153, 759, 154, 760, 155, 761, 762, 156, 157, 763, 158, 764, 765, 160, 766, 161, 767, 162, 768, 163, 164, 165, 772, 773, 166, 167, 168, 778, 169, 779, 170, 780, 171, 781, 172, 173, 174, 175, 176, 177, 178, 789, 179, 790, 180, 181, 182, 183, 184, 185, 186, 187, 188, 373, 189, 190, 191, 192, 193, 374, 375, 376, 195, 196, 197, 377, 198, 378, 199, 379, 200, 380, 381, 382, 383, 384, 385, 386, 387, 388, 389, 404, 405, 406, 407, 408, 409, 410, 411, 412, 413, 414, 415, 416, 417, 418, 419, 420, 421, 422, 450, 451, 921, 922, 536, 537, 538, 539, 540, 541, 542, 543, 544, 545, 546, 547, 548, 549, 550, 551, 552, 553, 554, 555, 565, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 583, 36, 584, 37, 585, 38, 586, 39, 587, 40, 588, 41, 589, 42, 590, 591, 592, 593]	1	2022-02-22 00:54:00	1	2026-08-14 01:49:42	0
\.


--
-- Data for Name: system_user_post; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
112	1	1	admin	2022-05-02 07:25:24	admin	2022-05-02 07:25:24	0	1
113	100	1	admin	2022-05-02 07:25:24	admin	2022-05-02 07:25:24	0	1
115	104	1	1	2022-05-16 19:36:28	1	2022-05-16 19:36:28	0	1
116	117	2	1	2022-07-09 17:40:26	1	2022-07-09 17:40:26	0	1
117	118	1	1	2022-07-09 17:44:44	1	2022-07-09 17:44:44	0	1
119	114	5	1	2024-03-24 20:45:51	1	2024-03-24 20:45:51	0	1
123	115	1	1	2024-04-04 09:37:14	1	2024-04-04 09:37:14	0	1
124	115	2	1	2024-04-04 09:37:14	1	2024-04-04 09:37:14	0	1
125	1	2	1	2024-07-13 22:31:39	1	2024-07-13 22:31:39	0	1
128	139	2	1	2025-12-05 21:43:27	1	2025-12-05 21:43:27	0	1
129	139	4	1	2025-12-05 21:43:27	1	2025-12-05 21:43:27	0	1
\.


--
-- Data for Name: system_user_role; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
1	1	1		2022-01-11 13:19:45		2022-05-12 12:35:17	0	1
2	2	2		2022-01-11 13:19:45		2022-05-12 12:35:13	0	1
18	1	2	1	2022-05-12 20:39:29	1	2022-05-12 20:39:29	0	1
22	115	2	1	2022-07-21 22:08:30	1	2022-07-21 22:08:30	0	1
35	112	1	1	2024-03-15 20:00:24	1	2024-03-15 20:00:24	0	1
36	118	1	1	2024-03-17 09:12:08	1	2024-03-17 09:12:08	0	1
46	117	1	1	2024-10-02 10:16:11	1	2024-10-02 10:16:11	0	1
47	104	2	1	2025-01-04 10:40:33	1	2025-01-04 10:40:33	0	1
49	142	1	1	2025-07-23 09:11:42	1	2025-07-23 09:11:42	0	1
50	142	2	1	2025-10-07 20:50:37	1	2025-10-07 20:50:37	0	1
51	139	1	1	2025-12-05 22:36:57	1	2025-12-05 22:36:57	0	1
52	139	2	1	2025-12-05 22:37:00	1	2025-12-05 22:37:00	0	1
53	114	2	1	2026-01-04 18:15:40	1	2026-01-04 18:15:40	0	1
54	114	3	1	2026-01-04 18:16:19	1	2026-01-04 18:16:19	0	1
82	104	162	admin	2026-08-01 03:52:53	admin	2026-08-01 03:52:53	0	1
83	240	162	1	2026-08-01 11:56:35	1	2026-08-01 11:56:35	0	1
\.


--
-- Data for Name: system_users; Type: TABLE DATA; Schema: public; Owner: sunlin_admin
--

COPY public.system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) FROM stdin;
104	test	$2a$04$DQ.n8D3cWRJDhZefFG6ZCOedzpfaLxeFmDrjFXhY.qlgb3Wvbhofm	测试号	\N	107	[1,2]	111@qq.com	15601691200	1	\N	0	127.0.0.1	2026-08-01 11:54:49		2021-01-21 02:13:53	\N	2026-08-01 11:54:49	0	1
107	admin107	$2a$10$dYOOBKMO93v/.ReCqzyFg.o67Tqk.bbc2bhrpyBGkIw9aypCtr2pm	管理员	\N	\N	\N		15601691300	0	\N	0		\N	1	2022-02-20 22:59:33	1	2025-04-21 14:23:08	0	118
108	admin108	$2a$10$y6mfvKoNYL1GXWak8nYwVOH.kCWqjactkzdoIDgiKl93WN3Ejg.Lu	管理员	\N	\N	\N		15601691300	0	\N	0		\N	1	2022-02-20 23:00:50	1	2025-04-21 14:23:08	0	119
109	admin109	$2a$10$JAqvH0tEc0I7dfDVBI7zyuB4E3j.uH6daIjV53.vUS6PknFkDJkuK	管理员	\N	\N	\N		15601691300	0	\N	0		\N	1	2022-02-20 23:11:50	1	2025-04-21 14:23:08	0	120
112	newobject	$2a$04$dB0z8Q819fJWz0hbaLe6B.VfHCjYgWx6LFfET5lyz3JwcqlyCkQ4C	新对象	\N	100	[]		15601691235	1	\N	0	127.0.0.1	2026-06-17 09:07:20	1	2022-02-23 19:08:03	\N	2026-06-17 09:07:20	0	1
114	hrmgr	$2a$10$TR4eybBioGRhBmDBWkqWLO6NIh3mzYa8KBKDDB5woiGYFVlRAi.fu	hr 小姐姐	\N	\N	[5]		15601691236	1	\N	0	0:0:0:0:0:0:0:1	2026-01-04 18:16:01	1	2022-03-19 21:50:58	\N	2026-01-04 18:16:01	0	1
115	aotemane	$2a$04$GcyP0Vyzb2F2Yni5PuIK9ueGxM0tkZGMtDwVRwrNbtMvorzbpNsV2	阿呆	11222	102	[1,2]	7648@qq.com	15601691229	2	\N	0		\N	1	2022-04-30 02:55:43	1	2025-04-21 14:23:08	0	1
117	admin123	$2a$04$sEtimsHu9YCkYY4/oqElHem2Ijc9ld20eYO6lN.g/21NfLUTDLB9W	测试号02	1111	100	[2]		15601691234	1	\N	0	0:0:0:0:0:0:0:1	2024-10-02 10:16:20	1	2022-07-09 17:40:26	1	2025-05-14 09:56:04	0	1
118	goudan	$2a$04$3suGZjnA6rM5bErf38u1felbgqbsPHGdRG3l9NkxPCEt2ah9Y6aJi	狗蛋	\N	103	[1]		15601691239	1	\N	0	0:0:0:0:0:0:0:1	2025-11-23 15:28:25	1	2022-07-09 17:44:43	\N	2025-11-23 15:28:25	0	1
139	wwbwwb	$2a$04$FJLIyg8lbPytP29pbZaiU.LesJvCsYfEaHqQfB0pGQhK3e9BeZmLy	小秃头	123	108	[2,4]			1	\N	0	0:0:0:0:0:0:0:1	2024-09-10 21:03:58	\N	2024-09-10 21:03:58	1	2025-12-15 22:38:15	0	1
141	admin1	$2a$04$oj6F6d7HrZ70kYVD3TNzEu.m3TPUzajOVuC66zdKna8KRerK1FmVa	新用户	\N	\N	\N			0		0	127.0.0.1	2026-06-17 09:37:18	1	2025-04-08 13:09:07	\N	2026-06-17 09:37:18	0	1
142	test01	$2a$04$4bCYWZkjxxOC4QE0LY2M9uEEKWeJbLfs489NFtQoyidL5I0FndRaO	test01		\N	[]		19021719925	1		0	0:0:0:0:0:0:0:1	2026-06-17 10:44:58	1	2025-07-09 21:07:10	\N	2026-06-17 10:44:58	0	1
143	a00001	$2a$04$GhVHFviOw/SsTmiQtifHJesDYFlHMeGK7OWh7aGCCjGGVCmbHVAwa	a00001	\N	104	\N			0		0	0:0:0:0:0:0:0:1	2025-12-01 16:10:13	\N	2025-12-01 16:10:13	1	2025-12-05 21:34:05	0	1
144	aoteman001	$2a$04$omQOmhz8OyUFBKw77nr8KOtMp6xdvoQ1gWStjk9r8.OYT3Bv6oEYe	aoteman00112	\N	104	\N			0		1	0:0:0:0:0:0:0:1	2025-12-01 17:05:27	1	2025-12-01 17:05:27	1	2026-06-15 18:58:56	0	1
240	hrmteam	$2a$04$JedFPcbQWaOf1OM4IrVbgeNnefdSuz4F.ktffitOu5ZGIA01fdZmm	HRM团队负责人	本地团队工作台演示账号	103	[]			1		0	0:0:0:0:0:0:0:1	2026-08-01 13:28:58	1	2026-08-01 11:56:19	\N	2026-08-01 13:28:58	0	1
1	SunLin	$2b$10$T1watNDcRBPeQwb5IXMiKeUP03g.sAMO3VDvDCBhu1QBBWCaa0WWq	燊霖数智	超级管理员	103	[1,2]	\N	\N	1	http://127.0.0.1:48080/admin-api/infra/file/29/get/20261116/SL-LOGO-avatar.png	0	10.126.126.2	2026-11-16 23:27:36.247531	admin	2021-01-05 17:03:47	\N	2026-11-16 23:27:36.249911	0	1
\.


--
-- Name: act_evt_log_log_nr__seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.act_evt_log_log_nr__seq', 1, false);


--
-- Name: act_hi_tsk_log_id__seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.act_hi_tsk_log_id__seq', 1, false);


--
-- Name: infra_api_access_log_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_api_access_log_seq', 1, false);


--
-- Name: infra_api_error_log_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_api_error_log_seq', 12, true);


--
-- Name: infra_codegen_column_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_codegen_column_seq', 1, false);


--
-- Name: infra_codegen_table_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_codegen_table_seq', 1, false);


--
-- Name: infra_config_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_config_seq', 14, false);


--
-- Name: infra_data_source_config_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_data_source_config_seq', 1, false);


--
-- Name: infra_file_config_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_file_config_seq', 36, false);


--
-- Name: infra_file_content_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_file_content_seq', 1, false);


--
-- Name: infra_file_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_file_seq', 2, true);


--
-- Name: infra_job_log_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_job_log_seq', 1, false);


--
-- Name: infra_job_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.infra_job_seq', 12909, false);


--
-- Name: sunlin_demo01_contact_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.sunlin_demo01_contact_seq', 2, false);


--
-- Name: sunlin_demo02_category_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.sunlin_demo02_category_seq', 8, false);


--
-- Name: sunlin_demo03_course_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.sunlin_demo03_course_seq', 21, false);


--
-- Name: sunlin_demo03_grade_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.sunlin_demo03_grade_seq', 10, false);


--
-- Name: sunlin_demo03_student_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.sunlin_demo03_student_seq', 10, false);


--
-- Name: system_dept_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_dept_seq', 118, false);


--
-- Name: system_dict_data_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_dict_data_seq', 1635, false);


--
-- Name: system_dict_type_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_dict_type_seq', 353, false);


--
-- Name: system_login_log_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_login_log_seq', 32, true);


--
-- Name: system_mail_account_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_mail_account_seq', 5, false);


--
-- Name: system_mail_log_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_mail_log_seq', 1, false);


--
-- Name: system_mail_template_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_mail_template_seq', 16, false);


--
-- Name: system_menu_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_menu_seq', 12940, false);


--
-- Name: system_notice_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_notice_seq', 5, false);


--
-- Name: system_notify_message_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_notify_message_seq', 97, false);


--
-- Name: system_notify_template_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_notify_template_seq', 1, false);


--
-- Name: system_oauth2_access_token_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_oauth2_access_token_seq', 60, true);


--
-- Name: system_oauth2_approve_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_oauth2_approve_seq', 1, false);


--
-- Name: system_oauth2_client_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_oauth2_client_seq', 43, false);


--
-- Name: system_oauth2_code_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_oauth2_code_seq', 1, false);


--
-- Name: system_oauth2_refresh_token_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_oauth2_refresh_token_seq', 1, false);


--
-- Name: system_operate_log_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_operate_log_seq', 1, false);


--
-- Name: system_post_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_post_seq', 8, false);


--
-- Name: system_role_menu_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_role_menu_seq', 9100, false);


--
-- Name: system_role_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_role_seq', 163, false);


--
-- Name: system_sms_channel_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_sms_channel_seq', 8, false);


--
-- Name: system_sms_code_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_sms_code_seq', 1, false);


--
-- Name: system_sms_log_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_sms_log_seq', 1, false);


--
-- Name: system_sms_template_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_sms_template_seq', 20, false);


--
-- Name: system_social_client_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_social_client_seq', 48, false);


--
-- Name: system_social_user_bind_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_social_user_bind_seq', 1, false);


--
-- Name: system_social_user_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_social_user_seq', 1, false);


--
-- Name: system_tenant_package_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_tenant_package_seq', 114, false);


--
-- Name: system_tenant_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_tenant_seq', 123, false);


--
-- Name: system_user_post_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_user_post_seq', 130, false);


--
-- Name: system_user_role_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_user_role_seq', 84, false);


--
-- Name: system_users_seq; Type: SEQUENCE SET; Schema: public; Owner: sunlin_admin
--

SELECT pg_catalog.setval('public.system_users_seq', 241, false);


--
-- Name: flw_channel_definition FLW_CHANNEL_DEFINITION_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_channel_definition
    ADD CONSTRAINT "FLW_CHANNEL_DEFINITION_pkey" PRIMARY KEY (id_);


--
-- Name: flw_event_definition FLW_EVENT_DEFINITION_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_event_definition
    ADD CONSTRAINT "FLW_EVENT_DEFINITION_pkey" PRIMARY KEY (id_);


--
-- Name: flw_event_deployment FLW_EVENT_DEPLOYMENT_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_event_deployment
    ADD CONSTRAINT "FLW_EVENT_DEPLOYMENT_pkey" PRIMARY KEY (id_);


--
-- Name: flw_event_resource FLW_EVENT_RESOURCE_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_event_resource
    ADD CONSTRAINT "FLW_EVENT_RESOURCE_pkey" PRIMARY KEY (id_);


--
-- Name: act_evt_log act_evt_log_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_evt_log
    ADD CONSTRAINT act_evt_log_pkey PRIMARY KEY (log_nr_);


--
-- Name: act_ge_bytearray act_ge_bytearray_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ge_bytearray
    ADD CONSTRAINT act_ge_bytearray_pkey PRIMARY KEY (id_);


--
-- Name: act_ge_property act_ge_property_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ge_property
    ADD CONSTRAINT act_ge_property_pkey PRIMARY KEY (name_);


--
-- Name: act_hi_actinst act_hi_actinst_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_actinst
    ADD CONSTRAINT act_hi_actinst_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_attachment act_hi_attachment_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_attachment
    ADD CONSTRAINT act_hi_attachment_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_comment act_hi_comment_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_comment
    ADD CONSTRAINT act_hi_comment_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_detail act_hi_detail_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_detail
    ADD CONSTRAINT act_hi_detail_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_entitylink act_hi_entitylink_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_entitylink
    ADD CONSTRAINT act_hi_entitylink_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_identitylink act_hi_identitylink_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_identitylink
    ADD CONSTRAINT act_hi_identitylink_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_procinst act_hi_procinst_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_procinst
    ADD CONSTRAINT act_hi_procinst_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_procinst act_hi_procinst_proc_inst_id__key; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_procinst
    ADD CONSTRAINT act_hi_procinst_proc_inst_id__key UNIQUE (proc_inst_id_);


--
-- Name: act_hi_taskinst act_hi_taskinst_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_taskinst
    ADD CONSTRAINT act_hi_taskinst_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_tsk_log act_hi_tsk_log_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_tsk_log
    ADD CONSTRAINT act_hi_tsk_log_pkey PRIMARY KEY (id_);


--
-- Name: act_hi_varinst act_hi_varinst_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_hi_varinst
    ADD CONSTRAINT act_hi_varinst_pkey PRIMARY KEY (id_);


--
-- Name: act_id_bytearray act_id_bytearray_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_bytearray
    ADD CONSTRAINT act_id_bytearray_pkey PRIMARY KEY (id_);


--
-- Name: act_id_group act_id_group_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_group
    ADD CONSTRAINT act_id_group_pkey PRIMARY KEY (id_);


--
-- Name: act_id_info act_id_info_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_info
    ADD CONSTRAINT act_id_info_pkey PRIMARY KEY (id_);


--
-- Name: act_id_membership act_id_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_membership
    ADD CONSTRAINT act_id_membership_pkey PRIMARY KEY (user_id_, group_id_);


--
-- Name: act_id_priv_mapping act_id_priv_mapping_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_priv_mapping
    ADD CONSTRAINT act_id_priv_mapping_pkey PRIMARY KEY (id_);


--
-- Name: act_id_priv act_id_priv_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_priv
    ADD CONSTRAINT act_id_priv_pkey PRIMARY KEY (id_);


--
-- Name: act_id_property act_id_property_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_property
    ADD CONSTRAINT act_id_property_pkey PRIMARY KEY (name_);


--
-- Name: act_id_token act_id_token_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_token
    ADD CONSTRAINT act_id_token_pkey PRIMARY KEY (id_);


--
-- Name: act_id_user act_id_user_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_user
    ADD CONSTRAINT act_id_user_pkey PRIMARY KEY (id_);


--
-- Name: act_procdef_info act_procdef_info_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_procdef_info
    ADD CONSTRAINT act_procdef_info_pkey PRIMARY KEY (id_);


--
-- Name: act_re_deployment act_re_deployment_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_re_deployment
    ADD CONSTRAINT act_re_deployment_pkey PRIMARY KEY (id_);


--
-- Name: act_re_model act_re_model_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_re_model
    ADD CONSTRAINT act_re_model_pkey PRIMARY KEY (id_);


--
-- Name: act_re_procdef act_re_procdef_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_re_procdef
    ADD CONSTRAINT act_re_procdef_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_actinst act_ru_actinst_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_actinst
    ADD CONSTRAINT act_ru_actinst_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_deadletter_job act_ru_deadletter_job_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_deadletter_job
    ADD CONSTRAINT act_ru_deadletter_job_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_entitylink act_ru_entitylink_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_entitylink
    ADD CONSTRAINT act_ru_entitylink_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_event_subscr act_ru_event_subscr_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_event_subscr
    ADD CONSTRAINT act_ru_event_subscr_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_execution act_ru_execution_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_execution
    ADD CONSTRAINT act_ru_execution_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_external_job act_ru_external_job_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_external_job
    ADD CONSTRAINT act_ru_external_job_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_history_job act_ru_history_job_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_history_job
    ADD CONSTRAINT act_ru_history_job_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_identitylink act_ru_identitylink_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_identitylink
    ADD CONSTRAINT act_ru_identitylink_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_job act_ru_job_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_job
    ADD CONSTRAINT act_ru_job_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_suspended_job act_ru_suspended_job_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_suspended_job
    ADD CONSTRAINT act_ru_suspended_job_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_task act_ru_task_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_task
    ADD CONSTRAINT act_ru_task_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_timer_job act_ru_timer_job_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_timer_job
    ADD CONSTRAINT act_ru_timer_job_pkey PRIMARY KEY (id_);


--
-- Name: act_ru_variable act_ru_variable_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_variable
    ADD CONSTRAINT act_ru_variable_pkey PRIMARY KEY (id_);


--
-- Name: act_procdef_info act_uniq_info_procdef; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_procdef_info
    ADD CONSTRAINT act_uniq_info_procdef UNIQUE (proc_def_id_);


--
-- Name: act_id_priv act_uniq_priv_name; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_priv
    ADD CONSTRAINT act_uniq_priv_name UNIQUE (name_);


--
-- Name: act_re_procdef act_uniq_procdef; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_re_procdef
    ADD CONSTRAINT act_uniq_procdef UNIQUE (key_, version_, derived_version_, tenant_id_);


--
-- Name: flw_ru_batch_part flw_ru_batch_part_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_ru_batch_part
    ADD CONSTRAINT flw_ru_batch_part_pkey PRIMARY KEY (id_);


--
-- Name: flw_ru_batch flw_ru_batch_pkey; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_ru_batch
    ADD CONSTRAINT flw_ru_batch_pkey PRIMARY KEY (id_);


--
-- Name: infra_api_access_log pk_infra_api_access_log; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_api_access_log
    ADD CONSTRAINT pk_infra_api_access_log PRIMARY KEY (id);


--
-- Name: infra_api_error_log pk_infra_api_error_log; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_api_error_log
    ADD CONSTRAINT pk_infra_api_error_log PRIMARY KEY (id);


--
-- Name: infra_codegen_column pk_infra_codegen_column; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_codegen_column
    ADD CONSTRAINT pk_infra_codegen_column PRIMARY KEY (id);


--
-- Name: infra_codegen_table pk_infra_codegen_table; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_codegen_table
    ADD CONSTRAINT pk_infra_codegen_table PRIMARY KEY (id);


--
-- Name: infra_config pk_infra_config; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_config
    ADD CONSTRAINT pk_infra_config PRIMARY KEY (id);


--
-- Name: infra_data_source_config pk_infra_data_source_config; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_data_source_config
    ADD CONSTRAINT pk_infra_data_source_config PRIMARY KEY (id);


--
-- Name: infra_file pk_infra_file; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_file
    ADD CONSTRAINT pk_infra_file PRIMARY KEY (id);


--
-- Name: infra_file_config pk_infra_file_config; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_file_config
    ADD CONSTRAINT pk_infra_file_config PRIMARY KEY (id);


--
-- Name: infra_file_content pk_infra_file_content; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_file_content
    ADD CONSTRAINT pk_infra_file_content PRIMARY KEY (id);


--
-- Name: infra_job pk_infra_job; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_job
    ADD CONSTRAINT pk_infra_job PRIMARY KEY (id);


--
-- Name: infra_job_log pk_infra_job_log; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.infra_job_log
    ADD CONSTRAINT pk_infra_job_log PRIMARY KEY (id);


--
-- Name: sunlin_demo01_contact pk_sunlin_demo01_contact; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.sunlin_demo01_contact
    ADD CONSTRAINT pk_sunlin_demo01_contact PRIMARY KEY (id);


--
-- Name: sunlin_demo02_category pk_sunlin_demo02_category; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.sunlin_demo02_category
    ADD CONSTRAINT pk_sunlin_demo02_category PRIMARY KEY (id);


--
-- Name: sunlin_demo03_course pk_sunlin_demo03_course; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.sunlin_demo03_course
    ADD CONSTRAINT pk_sunlin_demo03_course PRIMARY KEY (id);


--
-- Name: sunlin_demo03_grade pk_sunlin_demo03_grade; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.sunlin_demo03_grade
    ADD CONSTRAINT pk_sunlin_demo03_grade PRIMARY KEY (id);


--
-- Name: sunlin_demo03_student pk_sunlin_demo03_student; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.sunlin_demo03_student
    ADD CONSTRAINT pk_sunlin_demo03_student PRIMARY KEY (id);


--
-- Name: system_dept pk_system_dept; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_dept
    ADD CONSTRAINT pk_system_dept PRIMARY KEY (id);


--
-- Name: system_dict_data pk_system_dict_data; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_dict_data
    ADD CONSTRAINT pk_system_dict_data PRIMARY KEY (id);


--
-- Name: system_dict_type pk_system_dict_type; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_dict_type
    ADD CONSTRAINT pk_system_dict_type PRIMARY KEY (id);


--
-- Name: system_login_log pk_system_login_log; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_login_log
    ADD CONSTRAINT pk_system_login_log PRIMARY KEY (id);


--
-- Name: system_mail_account pk_system_mail_account; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_mail_account
    ADD CONSTRAINT pk_system_mail_account PRIMARY KEY (id);


--
-- Name: system_mail_log pk_system_mail_log; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_mail_log
    ADD CONSTRAINT pk_system_mail_log PRIMARY KEY (id);


--
-- Name: system_mail_template pk_system_mail_template; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_mail_template
    ADD CONSTRAINT pk_system_mail_template PRIMARY KEY (id);


--
-- Name: system_menu pk_system_menu; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_menu
    ADD CONSTRAINT pk_system_menu PRIMARY KEY (id);


--
-- Name: system_notice pk_system_notice; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_notice
    ADD CONSTRAINT pk_system_notice PRIMARY KEY (id);


--
-- Name: system_notify_message pk_system_notify_message; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_notify_message
    ADD CONSTRAINT pk_system_notify_message PRIMARY KEY (id);


--
-- Name: system_notify_template pk_system_notify_template; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_notify_template
    ADD CONSTRAINT pk_system_notify_template PRIMARY KEY (id);


--
-- Name: system_oauth2_access_token pk_system_oauth2_access_token; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_oauth2_access_token
    ADD CONSTRAINT pk_system_oauth2_access_token PRIMARY KEY (id);


--
-- Name: system_oauth2_approve pk_system_oauth2_approve; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_oauth2_approve
    ADD CONSTRAINT pk_system_oauth2_approve PRIMARY KEY (id);


--
-- Name: system_oauth2_client pk_system_oauth2_client; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_oauth2_client
    ADD CONSTRAINT pk_system_oauth2_client PRIMARY KEY (id);


--
-- Name: system_oauth2_code pk_system_oauth2_code; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_oauth2_code
    ADD CONSTRAINT pk_system_oauth2_code PRIMARY KEY (id);


--
-- Name: system_oauth2_refresh_token pk_system_oauth2_refresh_token; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_oauth2_refresh_token
    ADD CONSTRAINT pk_system_oauth2_refresh_token PRIMARY KEY (id);


--
-- Name: system_operate_log pk_system_operate_log; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_operate_log
    ADD CONSTRAINT pk_system_operate_log PRIMARY KEY (id);


--
-- Name: system_post pk_system_post; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_post
    ADD CONSTRAINT pk_system_post PRIMARY KEY (id);


--
-- Name: system_role pk_system_role; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_role
    ADD CONSTRAINT pk_system_role PRIMARY KEY (id);


--
-- Name: system_role_menu pk_system_role_menu; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_role_menu
    ADD CONSTRAINT pk_system_role_menu PRIMARY KEY (id);


--
-- Name: system_sms_channel pk_system_sms_channel; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_sms_channel
    ADD CONSTRAINT pk_system_sms_channel PRIMARY KEY (id);


--
-- Name: system_sms_code pk_system_sms_code; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_sms_code
    ADD CONSTRAINT pk_system_sms_code PRIMARY KEY (id);


--
-- Name: system_sms_log pk_system_sms_log; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_sms_log
    ADD CONSTRAINT pk_system_sms_log PRIMARY KEY (id);


--
-- Name: system_sms_template pk_system_sms_template; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_sms_template
    ADD CONSTRAINT pk_system_sms_template PRIMARY KEY (id);


--
-- Name: system_social_client pk_system_social_client; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_social_client
    ADD CONSTRAINT pk_system_social_client PRIMARY KEY (id);


--
-- Name: system_social_user pk_system_social_user; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_social_user
    ADD CONSTRAINT pk_system_social_user PRIMARY KEY (id);


--
-- Name: system_social_user_bind pk_system_social_user_bind; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_social_user_bind
    ADD CONSTRAINT pk_system_social_user_bind PRIMARY KEY (id);


--
-- Name: system_tenant pk_system_tenant; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_tenant
    ADD CONSTRAINT pk_system_tenant PRIMARY KEY (id);


--
-- Name: system_tenant_package pk_system_tenant_package; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_tenant_package
    ADD CONSTRAINT pk_system_tenant_package PRIMARY KEY (id);


--
-- Name: system_user_post pk_system_user_post; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_user_post
    ADD CONSTRAINT pk_system_user_post PRIMARY KEY (id);


--
-- Name: system_user_role pk_system_user_role; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_user_role
    ADD CONSTRAINT pk_system_user_role PRIMARY KEY (id);


--
-- Name: system_users pk_system_users; Type: CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.system_users
    ADD CONSTRAINT pk_system_users PRIMARY KEY (id);


--
-- Name: act_idx_act_hi_tsk_log_task; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_act_hi_tsk_log_task ON public.act_hi_tsk_log USING btree (task_id_);


--
-- Name: act_idx_athrz_procedef; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_athrz_procedef ON public.act_ru_identitylink USING btree (proc_def_id_);


--
-- Name: act_idx_bytear_depl; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_bytear_depl ON public.act_ge_bytearray USING btree (deployment_id_);


--
-- Name: act_idx_channel_def_uniq; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE UNIQUE INDEX act_idx_channel_def_uniq ON public.flw_channel_definition USING btree (key_, version_, tenant_id_);


--
-- Name: act_idx_deadletter_job_correlation_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_deadletter_job_correlation_id ON public.act_ru_deadletter_job USING btree (correlation_id_);


--
-- Name: act_idx_deadletter_job_custom_values_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_deadletter_job_custom_values_id ON public.act_ru_deadletter_job USING btree (custom_values_id_);


--
-- Name: act_idx_deadletter_job_exception_stack_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_deadletter_job_exception_stack_id ON public.act_ru_deadletter_job USING btree (exception_stack_id_);


--
-- Name: act_idx_deadletter_job_execution_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_deadletter_job_execution_id ON public.act_ru_deadletter_job USING btree (execution_id_);


--
-- Name: act_idx_deadletter_job_proc_def_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_deadletter_job_proc_def_id ON public.act_ru_deadletter_job USING btree (proc_def_id_);


--
-- Name: act_idx_deadletter_job_process_instance_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_deadletter_job_process_instance_id ON public.act_ru_deadletter_job USING btree (process_instance_id_);


--
-- Name: act_idx_djob_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_djob_scope ON public.act_ru_deadletter_job USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_djob_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_djob_scope_def ON public.act_ru_deadletter_job USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_djob_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_djob_sub_scope ON public.act_ru_deadletter_job USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_ejob_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ejob_scope ON public.act_ru_external_job USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_ejob_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ejob_scope_def ON public.act_ru_external_job USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_ejob_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ejob_sub_scope ON public.act_ru_external_job USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_ent_lnk_ref_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ent_lnk_ref_scope ON public.act_ru_entitylink USING btree (ref_scope_id_, ref_scope_type_, link_type_);


--
-- Name: act_idx_ent_lnk_root_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ent_lnk_root_scope ON public.act_ru_entitylink USING btree (root_scope_id_, root_scope_type_, link_type_);


--
-- Name: act_idx_ent_lnk_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ent_lnk_scope ON public.act_ru_entitylink USING btree (scope_id_, scope_type_, link_type_);


--
-- Name: act_idx_ent_lnk_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ent_lnk_scope_def ON public.act_ru_entitylink USING btree (scope_definition_id_, scope_type_, link_type_);


--
-- Name: act_idx_event_def_uniq; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE UNIQUE INDEX act_idx_event_def_uniq ON public.flw_event_definition USING btree (key_, version_, tenant_id_);


--
-- Name: act_idx_event_subscr; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_event_subscr ON public.act_ru_event_subscr USING btree (execution_id_);


--
-- Name: act_idx_event_subscr_config_; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_event_subscr_config_ ON public.act_ru_event_subscr USING btree (configuration_);


--
-- Name: act_idx_event_subscr_proc_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_event_subscr_proc_id ON public.act_ru_event_subscr USING btree (proc_inst_id_);


--
-- Name: act_idx_event_subscr_scoperef_; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_event_subscr_scoperef_ ON public.act_ru_event_subscr USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_exe_parent; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_exe_parent ON public.act_ru_execution USING btree (parent_id_);


--
-- Name: act_idx_exe_procdef; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_exe_procdef ON public.act_ru_execution USING btree (proc_def_id_);


--
-- Name: act_idx_exe_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_exe_procinst ON public.act_ru_execution USING btree (proc_inst_id_);


--
-- Name: act_idx_exe_root; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_exe_root ON public.act_ru_execution USING btree (root_proc_inst_id_);


--
-- Name: act_idx_exe_super; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_exe_super ON public.act_ru_execution USING btree (super_exec_);


--
-- Name: act_idx_exec_buskey; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_exec_buskey ON public.act_ru_execution USING btree (business_key_);


--
-- Name: act_idx_exec_ref_id_; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_exec_ref_id_ ON public.act_ru_execution USING btree (reference_id_);


--
-- Name: act_idx_external_job_correlation_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_external_job_correlation_id ON public.act_ru_external_job USING btree (correlation_id_);


--
-- Name: act_idx_external_job_custom_values_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_external_job_custom_values_id ON public.act_ru_external_job USING btree (custom_values_id_);


--
-- Name: act_idx_external_job_exception_stack_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_external_job_exception_stack_id ON public.act_ru_external_job USING btree (exception_stack_id_);


--
-- Name: act_idx_hi_act_inst_end; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_act_inst_end ON public.act_hi_actinst USING btree (end_time_);


--
-- Name: act_idx_hi_act_inst_exec; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_act_inst_exec ON public.act_hi_actinst USING btree (execution_id_, act_id_);


--
-- Name: act_idx_hi_act_inst_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_act_inst_procinst ON public.act_hi_actinst USING btree (proc_inst_id_, act_id_);


--
-- Name: act_idx_hi_act_inst_start; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_act_inst_start ON public.act_hi_actinst USING btree (start_time_);


--
-- Name: act_idx_hi_detail_act_inst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_detail_act_inst ON public.act_hi_detail USING btree (act_inst_id_);


--
-- Name: act_idx_hi_detail_name; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_detail_name ON public.act_hi_detail USING btree (name_);


--
-- Name: act_idx_hi_detail_proc_inst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_detail_proc_inst ON public.act_hi_detail USING btree (proc_inst_id_);


--
-- Name: act_idx_hi_detail_task_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_detail_task_id ON public.act_hi_detail USING btree (task_id_);


--
-- Name: act_idx_hi_detail_time; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_detail_time ON public.act_hi_detail USING btree (time_);


--
-- Name: act_idx_hi_ent_lnk_ref_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ent_lnk_ref_scope ON public.act_hi_entitylink USING btree (ref_scope_id_, ref_scope_type_, link_type_);


--
-- Name: act_idx_hi_ent_lnk_root_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ent_lnk_root_scope ON public.act_hi_entitylink USING btree (root_scope_id_, root_scope_type_, link_type_);


--
-- Name: act_idx_hi_ent_lnk_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ent_lnk_scope ON public.act_hi_entitylink USING btree (scope_id_, scope_type_, link_type_);


--
-- Name: act_idx_hi_ent_lnk_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ent_lnk_scope_def ON public.act_hi_entitylink USING btree (scope_definition_id_, scope_type_, link_type_);


--
-- Name: act_idx_hi_ident_lnk_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ident_lnk_procinst ON public.act_hi_identitylink USING btree (proc_inst_id_);


--
-- Name: act_idx_hi_ident_lnk_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ident_lnk_scope ON public.act_hi_identitylink USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_hi_ident_lnk_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ident_lnk_scope_def ON public.act_hi_identitylink USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_hi_ident_lnk_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ident_lnk_sub_scope ON public.act_hi_identitylink USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_hi_ident_lnk_task; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ident_lnk_task ON public.act_hi_identitylink USING btree (task_id_);


--
-- Name: act_idx_hi_ident_lnk_user; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_ident_lnk_user ON public.act_hi_identitylink USING btree (user_id_);


--
-- Name: act_idx_hi_pro_i_buskey; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_pro_i_buskey ON public.act_hi_procinst USING btree (business_key_);


--
-- Name: act_idx_hi_pro_inst_end; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_pro_inst_end ON public.act_hi_procinst USING btree (end_time_);


--
-- Name: act_idx_hi_pro_super_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_pro_super_procinst ON public.act_hi_procinst USING btree (super_process_instance_id_);


--
-- Name: act_idx_hi_procvar_exe; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_procvar_exe ON public.act_hi_varinst USING btree (execution_id_);


--
-- Name: act_idx_hi_procvar_name_type; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_procvar_name_type ON public.act_hi_varinst USING btree (name_, var_type_);


--
-- Name: act_idx_hi_procvar_proc_inst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_procvar_proc_inst ON public.act_hi_varinst USING btree (proc_inst_id_);


--
-- Name: act_idx_hi_procvar_task_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_procvar_task_id ON public.act_hi_varinst USING btree (task_id_);


--
-- Name: act_idx_hi_task_inst_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_task_inst_procinst ON public.act_hi_taskinst USING btree (proc_inst_id_);


--
-- Name: act_idx_hi_task_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_task_scope ON public.act_hi_taskinst USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_hi_task_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_task_scope_def ON public.act_hi_taskinst USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_hi_task_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_task_sub_scope ON public.act_hi_taskinst USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_hi_var_scope_id_type; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_var_scope_id_type ON public.act_hi_varinst USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_hi_var_sub_id_type; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_hi_var_sub_id_type ON public.act_hi_varinst USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_ident_lnk_group; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ident_lnk_group ON public.act_ru_identitylink USING btree (group_id_);


--
-- Name: act_idx_ident_lnk_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ident_lnk_scope ON public.act_ru_identitylink USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_ident_lnk_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ident_lnk_scope_def ON public.act_ru_identitylink USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_ident_lnk_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ident_lnk_sub_scope ON public.act_ru_identitylink USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_ident_lnk_user; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ident_lnk_user ON public.act_ru_identitylink USING btree (user_id_);


--
-- Name: act_idx_idl_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_idl_procinst ON public.act_ru_identitylink USING btree (proc_inst_id_);


--
-- Name: act_idx_job_correlation_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_correlation_id ON public.act_ru_job USING btree (correlation_id_);


--
-- Name: act_idx_job_custom_values_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_custom_values_id ON public.act_ru_job USING btree (custom_values_id_);


--
-- Name: act_idx_job_exception_stack_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_exception_stack_id ON public.act_ru_job USING btree (exception_stack_id_);


--
-- Name: act_idx_job_execution_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_execution_id ON public.act_ru_job USING btree (execution_id_);


--
-- Name: act_idx_job_proc_def_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_proc_def_id ON public.act_ru_job USING btree (proc_def_id_);


--
-- Name: act_idx_job_process_instance_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_process_instance_id ON public.act_ru_job USING btree (process_instance_id_);


--
-- Name: act_idx_job_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_scope ON public.act_ru_job USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_job_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_scope_def ON public.act_ru_job USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_job_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_job_sub_scope ON public.act_ru_job USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_memb_group; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_memb_group ON public.act_id_membership USING btree (group_id_);


--
-- Name: act_idx_memb_user; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_memb_user ON public.act_id_membership USING btree (user_id_);


--
-- Name: act_idx_model_deployment; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_model_deployment ON public.act_re_model USING btree (deployment_id_);


--
-- Name: act_idx_model_source; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_model_source ON public.act_re_model USING btree (editor_source_value_id_);


--
-- Name: act_idx_model_source_extra; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_model_source_extra ON public.act_re_model USING btree (editor_source_extra_value_id_);


--
-- Name: act_idx_priv_group; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_priv_group ON public.act_id_priv_mapping USING btree (group_id_);


--
-- Name: act_idx_priv_mapping; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_priv_mapping ON public.act_id_priv_mapping USING btree (priv_id_);


--
-- Name: act_idx_priv_user; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_priv_user ON public.act_id_priv_mapping USING btree (user_id_);


--
-- Name: act_idx_procdef_info_json; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_procdef_info_json ON public.act_procdef_info USING btree (info_json_id_);


--
-- Name: act_idx_procdef_info_proc; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_procdef_info_proc ON public.act_procdef_info USING btree (proc_def_id_);


--
-- Name: act_idx_ru_acti_end; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_acti_end ON public.act_ru_actinst USING btree (end_time_);


--
-- Name: act_idx_ru_acti_exec; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_acti_exec ON public.act_ru_actinst USING btree (execution_id_);


--
-- Name: act_idx_ru_acti_exec_act; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_acti_exec_act ON public.act_ru_actinst USING btree (execution_id_, act_id_);


--
-- Name: act_idx_ru_acti_proc; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_acti_proc ON public.act_ru_actinst USING btree (proc_inst_id_);


--
-- Name: act_idx_ru_acti_proc_act; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_acti_proc_act ON public.act_ru_actinst USING btree (proc_inst_id_, act_id_);


--
-- Name: act_idx_ru_acti_start; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_acti_start ON public.act_ru_actinst USING btree (start_time_);


--
-- Name: act_idx_ru_acti_task; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_acti_task ON public.act_ru_actinst USING btree (task_id_);


--
-- Name: act_idx_ru_var_scope_id_type; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_var_scope_id_type ON public.act_ru_variable USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_ru_var_sub_id_type; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_ru_var_sub_id_type ON public.act_ru_variable USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_sjob_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_sjob_scope ON public.act_ru_suspended_job USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_sjob_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_sjob_scope_def ON public.act_ru_suspended_job USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_sjob_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_sjob_sub_scope ON public.act_ru_suspended_job USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_suspended_job_correlation_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_suspended_job_correlation_id ON public.act_ru_suspended_job USING btree (correlation_id_);


--
-- Name: act_idx_suspended_job_custom_values_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_suspended_job_custom_values_id ON public.act_ru_suspended_job USING btree (custom_values_id_);


--
-- Name: act_idx_suspended_job_exception_stack_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_suspended_job_exception_stack_id ON public.act_ru_suspended_job USING btree (exception_stack_id_);


--
-- Name: act_idx_suspended_job_execution_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_suspended_job_execution_id ON public.act_ru_suspended_job USING btree (execution_id_);


--
-- Name: act_idx_suspended_job_proc_def_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_suspended_job_proc_def_id ON public.act_ru_suspended_job USING btree (proc_def_id_);


--
-- Name: act_idx_suspended_job_process_instance_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_suspended_job_process_instance_id ON public.act_ru_suspended_job USING btree (process_instance_id_);


--
-- Name: act_idx_task_create; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_task_create ON public.act_ru_task USING btree (create_time_);


--
-- Name: act_idx_task_exec; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_task_exec ON public.act_ru_task USING btree (execution_id_);


--
-- Name: act_idx_task_procdef; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_task_procdef ON public.act_ru_task USING btree (proc_def_id_);


--
-- Name: act_idx_task_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_task_procinst ON public.act_ru_task USING btree (proc_inst_id_);


--
-- Name: act_idx_task_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_task_scope ON public.act_ru_task USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_task_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_task_scope_def ON public.act_ru_task USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_task_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_task_sub_scope ON public.act_ru_task USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_timer_job_correlation_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_timer_job_correlation_id ON public.act_ru_timer_job USING btree (correlation_id_);


--
-- Name: act_idx_timer_job_custom_values_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_timer_job_custom_values_id ON public.act_ru_timer_job USING btree (custom_values_id_);


--
-- Name: act_idx_timer_job_duedate; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_timer_job_duedate ON public.act_ru_timer_job USING btree (duedate_);


--
-- Name: act_idx_timer_job_exception_stack_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_timer_job_exception_stack_id ON public.act_ru_timer_job USING btree (exception_stack_id_);


--
-- Name: act_idx_timer_job_execution_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_timer_job_execution_id ON public.act_ru_timer_job USING btree (execution_id_);


--
-- Name: act_idx_timer_job_proc_def_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_timer_job_proc_def_id ON public.act_ru_timer_job USING btree (proc_def_id_);


--
-- Name: act_idx_timer_job_process_instance_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_timer_job_process_instance_id ON public.act_ru_timer_job USING btree (process_instance_id_);


--
-- Name: act_idx_tjob_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_tjob_scope ON public.act_ru_timer_job USING btree (scope_id_, scope_type_);


--
-- Name: act_idx_tjob_scope_def; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_tjob_scope_def ON public.act_ru_timer_job USING btree (scope_definition_id_, scope_type_);


--
-- Name: act_idx_tjob_sub_scope; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_tjob_sub_scope ON public.act_ru_timer_job USING btree (sub_scope_id_, scope_type_);


--
-- Name: act_idx_tskass_task; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_tskass_task ON public.act_ru_identitylink USING btree (task_id_);


--
-- Name: act_idx_var_bytearray; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_var_bytearray ON public.act_ru_variable USING btree (bytearray_id_);


--
-- Name: act_idx_var_exe; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_var_exe ON public.act_ru_variable USING btree (execution_id_);


--
-- Name: act_idx_var_procinst; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_var_procinst ON public.act_ru_variable USING btree (proc_inst_id_);


--
-- Name: act_idx_variable_task_id; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX act_idx_variable_task_id ON public.act_ru_variable USING btree (task_id_);


--
-- Name: flw_idx_batch_part; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX flw_idx_batch_part ON public.flw_ru_batch_part USING btree (batch_id_);


--
-- Name: flw_idx_event_rsrc_dpl; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX flw_idx_event_rsrc_dpl ON public.flw_event_resource USING btree (deployment_id_);


--
-- Name: idx_infra_api_access_log_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_infra_api_access_log_01 ON public.infra_api_access_log USING btree (create_time);


--
-- Name: idx_infra_api_error_log_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_infra_api_error_log_01 ON public.infra_api_error_log USING btree (create_time);


--
-- Name: idx_infra_codegen_column_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_infra_codegen_column_01 ON public.infra_codegen_column USING btree (table_id);


--
-- Name: idx_infra_config_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_infra_config_01 ON public.infra_config USING btree (config_key);


--
-- Name: idx_infra_file_content_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_infra_file_content_01 ON public.infra_file_content USING btree (config_id, path);


--
-- Name: idx_infra_job_log_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_infra_job_log_01 ON public.infra_job_log USING btree (job_id);


--
-- Name: idx_infra_job_log_02; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_infra_job_log_02 ON public.infra_job_log USING btree (create_time);


--
-- Name: idx_system_login_log_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_login_log_01 ON public.system_login_log USING btree (username);


--
-- Name: idx_system_login_log_02; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_login_log_02 ON public.system_login_log USING btree (create_time);


--
-- Name: idx_system_notify_message_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_notify_message_01 ON public.system_notify_message USING btree (user_id, user_type, read_status);


--
-- Name: idx_system_oauth2_access_token_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_oauth2_access_token_01 ON public.system_oauth2_access_token USING btree (access_token);


--
-- Name: idx_system_oauth2_access_token_02; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_oauth2_access_token_02 ON public.system_oauth2_access_token USING btree (refresh_token);


--
-- Name: idx_system_oauth2_approve_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_oauth2_approve_01 ON public.system_oauth2_approve USING btree (user_id, user_type, client_id);


--
-- Name: idx_system_oauth2_client_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_oauth2_client_01 ON public.system_oauth2_client USING btree (client_id);


--
-- Name: idx_system_oauth2_code_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_oauth2_code_01 ON public.system_oauth2_code USING btree (code);


--
-- Name: idx_system_oauth2_refresh_token_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_oauth2_refresh_token_01 ON public.system_oauth2_refresh_token USING btree (refresh_token);


--
-- Name: idx_system_operate_log_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_operate_log_01 ON public.system_operate_log USING btree (user_id);


--
-- Name: idx_system_operate_log_02; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_operate_log_02 ON public.system_operate_log USING btree (create_time);


--
-- Name: idx_system_role_menu_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_role_menu_01 ON public.system_role_menu USING btree (role_id);


--
-- Name: idx_system_sms_code_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_sms_code_01 ON public.system_sms_code USING btree (mobile);


--
-- Name: idx_system_social_user_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_social_user_01 ON public.system_social_user USING btree (type, openid);


--
-- Name: idx_system_social_user_02; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_social_user_02 ON public.system_social_user USING btree (type, code, state);


--
-- Name: idx_system_social_user_bind_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_social_user_bind_01 ON public.system_social_user_bind USING btree (user_type, social_user_id);


--
-- Name: idx_system_user_role_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_user_role_01 ON public.system_user_role USING btree (user_id);


--
-- Name: idx_system_users_01; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_users_01 ON public.system_users USING btree (username);


--
-- Name: idx_system_users_02; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_users_02 ON public.system_users USING btree (mobile);


--
-- Name: idx_system_users_03; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_users_03 ON public.system_users USING btree (email);


--
-- Name: idx_system_users_04; Type: INDEX; Schema: public; Owner: sunlin_admin
--

CREATE INDEX idx_system_users_04 ON public.system_users USING btree (dept_id);


--
-- Name: act_ru_identitylink act_fk_athrz_procedef; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_identitylink
    ADD CONSTRAINT act_fk_athrz_procedef FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ge_bytearray act_fk_bytearr_depl; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ge_bytearray
    ADD CONSTRAINT act_fk_bytearr_depl FOREIGN KEY (deployment_id_) REFERENCES public.act_re_deployment(id_);


--
-- Name: act_ru_deadletter_job act_fk_deadletter_job_custom_values; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_deadletter_job
    ADD CONSTRAINT act_fk_deadletter_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_deadletter_job act_fk_deadletter_job_exception; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_deadletter_job
    ADD CONSTRAINT act_fk_deadletter_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_deadletter_job act_fk_deadletter_job_execution; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_deadletter_job
    ADD CONSTRAINT act_fk_deadletter_job_execution FOREIGN KEY (execution_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_deadletter_job act_fk_deadletter_job_proc_def; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_deadletter_job
    ADD CONSTRAINT act_fk_deadletter_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ru_deadletter_job act_fk_deadletter_job_process_instance; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_deadletter_job
    ADD CONSTRAINT act_fk_deadletter_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_event_subscr act_fk_event_exec; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_event_subscr
    ADD CONSTRAINT act_fk_event_exec FOREIGN KEY (execution_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_execution act_fk_exe_parent; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_execution
    ADD CONSTRAINT act_fk_exe_parent FOREIGN KEY (parent_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_execution act_fk_exe_procdef; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_execution
    ADD CONSTRAINT act_fk_exe_procdef FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ru_execution act_fk_exe_procinst; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_execution
    ADD CONSTRAINT act_fk_exe_procinst FOREIGN KEY (proc_inst_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_execution act_fk_exe_super; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_execution
    ADD CONSTRAINT act_fk_exe_super FOREIGN KEY (super_exec_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_external_job act_fk_external_job_custom_values; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_external_job
    ADD CONSTRAINT act_fk_external_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_external_job act_fk_external_job_exception; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_external_job
    ADD CONSTRAINT act_fk_external_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_identitylink act_fk_idl_procinst; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_identitylink
    ADD CONSTRAINT act_fk_idl_procinst FOREIGN KEY (proc_inst_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_procdef_info act_fk_info_json_ba; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_procdef_info
    ADD CONSTRAINT act_fk_info_json_ba FOREIGN KEY (info_json_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_procdef_info act_fk_info_procdef; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_procdef_info
    ADD CONSTRAINT act_fk_info_procdef FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ru_job act_fk_job_custom_values; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_job
    ADD CONSTRAINT act_fk_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_job act_fk_job_exception; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_job
    ADD CONSTRAINT act_fk_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_job act_fk_job_execution; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_job
    ADD CONSTRAINT act_fk_job_execution FOREIGN KEY (execution_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_job act_fk_job_proc_def; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_job
    ADD CONSTRAINT act_fk_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ru_job act_fk_job_process_instance; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_job
    ADD CONSTRAINT act_fk_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_id_membership act_fk_memb_group; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_membership
    ADD CONSTRAINT act_fk_memb_group FOREIGN KEY (group_id_) REFERENCES public.act_id_group(id_);


--
-- Name: act_id_membership act_fk_memb_user; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_membership
    ADD CONSTRAINT act_fk_memb_user FOREIGN KEY (user_id_) REFERENCES public.act_id_user(id_);


--
-- Name: act_re_model act_fk_model_deployment; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_re_model
    ADD CONSTRAINT act_fk_model_deployment FOREIGN KEY (deployment_id_) REFERENCES public.act_re_deployment(id_);


--
-- Name: act_re_model act_fk_model_source; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_re_model
    ADD CONSTRAINT act_fk_model_source FOREIGN KEY (editor_source_value_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_re_model act_fk_model_source_extra; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_re_model
    ADD CONSTRAINT act_fk_model_source_extra FOREIGN KEY (editor_source_extra_value_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_id_priv_mapping act_fk_priv_mapping; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_id_priv_mapping
    ADD CONSTRAINT act_fk_priv_mapping FOREIGN KEY (priv_id_) REFERENCES public.act_id_priv(id_);


--
-- Name: act_ru_suspended_job act_fk_suspended_job_custom_values; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_suspended_job
    ADD CONSTRAINT act_fk_suspended_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_suspended_job act_fk_suspended_job_exception; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_suspended_job
    ADD CONSTRAINT act_fk_suspended_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_suspended_job act_fk_suspended_job_execution; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_suspended_job
    ADD CONSTRAINT act_fk_suspended_job_execution FOREIGN KEY (execution_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_suspended_job act_fk_suspended_job_proc_def; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_suspended_job
    ADD CONSTRAINT act_fk_suspended_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ru_suspended_job act_fk_suspended_job_process_instance; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_suspended_job
    ADD CONSTRAINT act_fk_suspended_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_task act_fk_task_exe; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_task
    ADD CONSTRAINT act_fk_task_exe FOREIGN KEY (execution_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_task act_fk_task_procdef; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_task
    ADD CONSTRAINT act_fk_task_procdef FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ru_task act_fk_task_procinst; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_task
    ADD CONSTRAINT act_fk_task_procinst FOREIGN KEY (proc_inst_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_timer_job act_fk_timer_job_custom_values; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_timer_job
    ADD CONSTRAINT act_fk_timer_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_timer_job act_fk_timer_job_exception; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_timer_job
    ADD CONSTRAINT act_fk_timer_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_timer_job act_fk_timer_job_execution; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_timer_job
    ADD CONSTRAINT act_fk_timer_job_execution FOREIGN KEY (execution_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_timer_job act_fk_timer_job_proc_def; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_timer_job
    ADD CONSTRAINT act_fk_timer_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES public.act_re_procdef(id_);


--
-- Name: act_ru_timer_job act_fk_timer_job_process_instance; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_timer_job
    ADD CONSTRAINT act_fk_timer_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_identitylink act_fk_tskass_task; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_identitylink
    ADD CONSTRAINT act_fk_tskass_task FOREIGN KEY (task_id_) REFERENCES public.act_ru_task(id_);


--
-- Name: act_ru_variable act_fk_var_bytearray; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_variable
    ADD CONSTRAINT act_fk_var_bytearray FOREIGN KEY (bytearray_id_) REFERENCES public.act_ge_bytearray(id_);


--
-- Name: act_ru_variable act_fk_var_exe; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_variable
    ADD CONSTRAINT act_fk_var_exe FOREIGN KEY (execution_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: act_ru_variable act_fk_var_procinst; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.act_ru_variable
    ADD CONSTRAINT act_fk_var_procinst FOREIGN KEY (proc_inst_id_) REFERENCES public.act_ru_execution(id_);


--
-- Name: flw_ru_batch_part flw_fk_batch_part_parent; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_ru_batch_part
    ADD CONSTRAINT flw_fk_batch_part_parent FOREIGN KEY (batch_id_) REFERENCES public.flw_ru_batch(id_);


--
-- Name: flw_event_resource flw_fk_event_rsrc_dpl; Type: FK CONSTRAINT; Schema: public; Owner: sunlin_admin
--

ALTER TABLE ONLY public.flw_event_resource
    ADD CONSTRAINT flw_fk_event_rsrc_dpl FOREIGN KEY (deployment_id_) REFERENCES public.flw_event_deployment(id_);


--
-- PostgreSQL database dump complete
--

\unrestrict VerEu3tBbTv9yTCzmZEBNhe0EPTKvvcsanBqmd7rqX4hfKNL1BAfNkddugIKwjB

