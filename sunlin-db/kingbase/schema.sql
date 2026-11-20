-- ========================================================================
-- SunLin-DIT 标准库 · 人大金仓 KingBaseES 方言 Schema
-- 基线：我方 PG 标准库 sunlin-db/postgresql/01_schema.sql + 07_module_tables.sql（151 表）
-- 不含任何上游演示数据；结构 100% 对齐标准库
-- 生成：2026-11-17 | 责任人：liaozip | 目标：人大金仓 KingBaseES
-- 注意：信创库方言为静态转换产物，首次部署须在目标库实测校验（见 README.md）
-- ========================================================================

CREATE TABLE "act_evt_log" (
    log_nr_ integer NOT NULL,
    type_ varchar(64),
    proc_def_id_ varchar(64),
    proc_inst_id_ varchar(64),
    execution_id_ varchar(64),
    task_id_ varchar(64),
    time_stamp_ timestamp NOT NULL,
    user_id_ varchar(255),
    data_ bytea,
    lock_owner_ varchar(255),
    lock_time_ timestamp,
    is_processed_ smallint DEFAULT 0
);

CREATE TABLE "act_ge_bytearray" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    name_ varchar(255),
    deployment_id_ varchar(64),
    bytes_ bytea,
    generated_ boolean
);

CREATE TABLE "act_ge_property" (
    name_ varchar(64) NOT NULL,
    value_ varchar(300),
    rev_ integer
);

CREATE TABLE "act_hi_actinst" (
    id_ varchar(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_def_id_ varchar(64) NOT NULL,
    proc_inst_id_ varchar(64) NOT NULL,
    execution_id_ varchar(64) NOT NULL,
    act_id_ varchar(255) NOT NULL,
    task_id_ varchar(64),
    call_proc_inst_id_ varchar(64),
    act_name_ varchar(255),
    act_type_ varchar(255) NOT NULL,
    assignee_ varchar(255),
    completed_by_ varchar(255),
    start_time_ timestamp NOT NULL,
    end_time_ timestamp,
    transaction_order_ integer,
    duration_ bigint,
    delete_reason_ varchar(4000),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_hi_attachment" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    user_id_ varchar(255),
    name_ varchar(255),
    description_ varchar(4000),
    type_ varchar(255),
    task_id_ varchar(64),
    proc_inst_id_ varchar(64),
    url_ varchar(4000),
    content_id_ varchar(64),
    time_ timestamp
);

CREATE TABLE "act_hi_comment" (
    id_ varchar(64) NOT NULL,
    type_ varchar(255),
    time_ timestamp NOT NULL,
    user_id_ varchar(255),
    task_id_ varchar(64),
    proc_inst_id_ varchar(64),
    action_ varchar(255),
    message_ varchar(4000),
    full_msg_ bytea
);

CREATE TABLE "act_hi_detail" (
    id_ varchar(64) NOT NULL,
    type_ varchar(255) NOT NULL,
    proc_inst_id_ varchar(64),
    execution_id_ varchar(64),
    task_id_ varchar(64),
    act_inst_id_ varchar(64),
    name_ varchar(255) NOT NULL,
    var_type_ varchar(64),
    rev_ integer,
    time_ timestamp NOT NULL,
    bytearray_id_ varchar(64),
    double_ double precision,
    long_ bigint,
    text_ varchar(4000),
    text2_ varchar(4000)
);

CREATE TABLE "act_hi_entitylink" (
    id_ varchar(64) NOT NULL,
    link_type_ varchar(255),
    create_time_ timestamp,
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    parent_element_id_ varchar(255),
    ref_scope_id_ varchar(255),
    ref_scope_type_ varchar(255),
    ref_scope_definition_id_ varchar(255),
    root_scope_id_ varchar(255),
    root_scope_type_ varchar(255),
    hierarchy_type_ varchar(255)
);

CREATE TABLE "act_hi_identitylink" (
    id_ varchar(64) NOT NULL,
    group_id_ varchar(255),
    type_ varchar(255),
    user_id_ varchar(255),
    task_id_ varchar(64),
    create_time_ timestamp,
    proc_inst_id_ varchar(64),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255)
);

CREATE TABLE "act_hi_procinst" (
    id_ varchar(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_inst_id_ varchar(64) NOT NULL,
    business_key_ varchar(255),
    proc_def_id_ varchar(64) NOT NULL,
    start_time_ timestamp NOT NULL,
    end_time_ timestamp,
    duration_ bigint,
    start_user_id_ varchar(255),
    start_act_id_ varchar(255),
    end_act_id_ varchar(255),
    super_process_instance_id_ varchar(64),
    delete_reason_ varchar(4000),
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    name_ varchar(255),
    callback_id_ varchar(255),
    callback_type_ varchar(255),
    reference_id_ varchar(255),
    reference_type_ varchar(255),
    propagated_stage_inst_id_ varchar(255),
    business_status_ varchar(255),
    end_user_id_ varchar(255),
    state_ varchar(255)
);

CREATE TABLE "act_hi_taskinst" (
    id_ varchar(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_def_id_ varchar(64),
    task_def_id_ varchar(64),
    task_def_key_ varchar(255),
    proc_inst_id_ varchar(64),
    execution_id_ varchar(64),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    propagated_stage_inst_id_ varchar(255),
    state_ varchar(255),
    name_ varchar(255),
    parent_task_id_ varchar(64),
    description_ varchar(4000),
    owner_ varchar(255),
    assignee_ varchar(255),
    start_time_ timestamp NOT NULL,
    in_progress_time_ timestamp,
    in_progress_started_by_ varchar(255),
    claim_time_ timestamp,
    claimed_by_ varchar(255),
    suspended_time_ timestamp,
    suspended_by_ varchar(255),
    end_time_ timestamp,
    completed_by_ varchar(255),
    duration_ bigint,
    delete_reason_ varchar(4000),
    priority_ integer,
    in_progress_due_date_ timestamp,
    due_date_ timestamp,
    form_key_ varchar(255),
    category_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    last_updated_time_ timestamp
);

CREATE TABLE "act_hi_tsk_log" (
    id_ integer NOT NULL,
    type_ varchar(64),
    task_id_ varchar(64) NOT NULL,
    time_stamp_ timestamp NOT NULL,
    user_id_ varchar(255),
    data_ varchar(4000),
    execution_id_ varchar(64),
    proc_inst_id_ varchar(64),
    proc_def_id_ varchar(64),
    scope_id_ varchar(255),
    scope_definition_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_hi_varinst" (
    id_ varchar(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_inst_id_ varchar(64),
    execution_id_ varchar(64),
    task_id_ varchar(64),
    name_ varchar(255) NOT NULL,
    var_type_ varchar(100),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    bytearray_id_ varchar(64),
    double_ double precision,
    long_ bigint,
    text_ varchar(4000),
    text2_ varchar(4000),
    meta_info_ varchar(4000),
    create_time_ timestamp,
    last_updated_time_ timestamp
);

CREATE TABLE "act_id_bytearray" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    name_ varchar(255),
    bytes_ bytea
);

CREATE TABLE "act_id_group" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    name_ varchar(255),
    type_ varchar(255)
);

CREATE TABLE "act_id_info" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    user_id_ varchar(64),
    type_ varchar(64),
    key_ varchar(255),
    value_ varchar(255),
    password_ bytea,
    parent_id_ varchar(255)
);

CREATE TABLE "act_id_membership" (
    user_id_ varchar(64) NOT NULL,
    group_id_ varchar(64) NOT NULL
);

CREATE TABLE "act_id_priv" (
    id_ varchar(64) NOT NULL,
    name_ varchar(255) NOT NULL
);

CREATE TABLE "act_id_priv_mapping" (
    id_ varchar(64) NOT NULL,
    priv_id_ varchar(64) NOT NULL,
    user_id_ varchar(255),
    group_id_ varchar(255)
);

CREATE TABLE "act_id_property" (
    name_ varchar(64) NOT NULL,
    value_ varchar(300),
    rev_ integer
);

CREATE TABLE "act_id_token" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    token_value_ varchar(255),
    token_date_ timestamp,
    ip_address_ varchar(255),
    user_agent_ varchar(255),
    user_id_ varchar(255),
    token_data_ varchar(2000)
);

CREATE TABLE "act_id_user" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    first_ varchar(255),
    last_ varchar(255),
    display_name_ varchar(255),
    email_ varchar(255),
    pwd_ varchar(255),
    picture_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_procdef_info" (
    id_ varchar(64) NOT NULL,
    proc_def_id_ varchar(64) NOT NULL,
    rev_ integer,
    info_json_id_ varchar(64)
);

CREATE TABLE "act_re_deployment" (
    id_ varchar(64) NOT NULL,
    name_ varchar(255),
    category_ varchar(255),
    key_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    deploy_time_ timestamp,
    derived_from_ varchar(64),
    derived_from_root_ varchar(64),
    parent_deployment_id_ varchar(255),
    engine_version_ varchar(255)
);

CREATE TABLE "act_re_model" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    name_ varchar(255),
    key_ varchar(255),
    category_ varchar(255),
    create_time_ timestamp,
    last_update_time_ timestamp,
    version_ integer,
    meta_info_ varchar(4000),
    deployment_id_ varchar(64),
    editor_source_value_id_ varchar(64),
    editor_source_extra_value_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_re_procdef" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    category_ varchar(255),
    name_ varchar(255),
    key_ varchar(255) NOT NULL,
    version_ integer NOT NULL,
    deployment_id_ varchar(64),
    resource_name_ varchar(4000),
    dgrm_resource_name_ varchar(4000),
    description_ varchar(4000),
    has_start_form_key_ boolean,
    has_graphical_notation_ boolean,
    suspension_state_ integer,
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    derived_from_ varchar(64),
    derived_from_root_ varchar(64),
    derived_version_ integer DEFAULT 0 NOT NULL,
    engine_version_ varchar(255)
);

CREATE TABLE "act_ru_actinst" (
    id_ varchar(64) NOT NULL,
    rev_ integer DEFAULT 1,
    proc_def_id_ varchar(64) NOT NULL,
    proc_inst_id_ varchar(64) NOT NULL,
    execution_id_ varchar(64) NOT NULL,
    act_id_ varchar(255) NOT NULL,
    task_id_ varchar(64),
    call_proc_inst_id_ varchar(64),
    act_name_ varchar(255),
    act_type_ varchar(255) NOT NULL,
    assignee_ varchar(255),
    completed_by_ varchar(255),
    start_time_ timestamp NOT NULL,
    end_time_ timestamp,
    duration_ bigint,
    transaction_order_ integer,
    delete_reason_ varchar(4000),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_deadletter_job" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    exclusive_ boolean,
    execution_id_ varchar(64),
    process_instance_id_ varchar(64),
    proc_def_id_ varchar(64),
    element_id_ varchar(255),
    element_name_ varchar(255),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    correlation_id_ varchar(255),
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ timestamp,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ timestamp,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_entitylink" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    create_time_ timestamp,
    link_type_ varchar(255),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    parent_element_id_ varchar(255),
    ref_scope_id_ varchar(255),
    ref_scope_type_ varchar(255),
    ref_scope_definition_id_ varchar(255),
    root_scope_id_ varchar(255),
    root_scope_type_ varchar(255),
    hierarchy_type_ varchar(255)
);

CREATE TABLE "act_ru_event_subscr" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    event_type_ varchar(255) NOT NULL,
    event_name_ varchar(255),
    execution_id_ varchar(64),
    proc_inst_id_ varchar(64),
    activity_id_ varchar(64),
    configuration_ varchar(255),
    created_ timestamp NOT NULL,
    proc_def_id_ varchar(64),
    sub_scope_id_ varchar(64),
    scope_id_ varchar(64),
    scope_definition_id_ varchar(64),
    scope_definition_key_ varchar(255),
    scope_type_ varchar(64),
    lock_time_ timestamp,
    lock_owner_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_execution" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    proc_inst_id_ varchar(64),
    business_key_ varchar(255),
    parent_id_ varchar(64),
    proc_def_id_ varchar(64),
    super_exec_ varchar(64),
    root_proc_inst_id_ varchar(64),
    act_id_ varchar(255),
    is_active_ boolean,
    is_concurrent_ boolean,
    is_scope_ boolean,
    is_event_scope_ boolean,
    is_mi_root_ boolean,
    suspension_state_ integer,
    cached_ent_state_ integer,
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    name_ varchar(255),
    start_act_id_ varchar(255),
    start_time_ timestamp,
    start_user_id_ varchar(255),
    lock_time_ timestamp,
    lock_owner_ varchar(255),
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
    callback_id_ varchar(255),
    callback_type_ varchar(255),
    reference_id_ varchar(255),
    reference_type_ varchar(255),
    propagated_stage_inst_id_ varchar(255),
    business_status_ varchar(255)
);

CREATE TABLE "act_ru_external_job" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    lock_exp_time_ timestamp,
    lock_owner_ varchar(255),
    exclusive_ boolean,
    execution_id_ varchar(64),
    process_instance_id_ varchar(64),
    proc_def_id_ varchar(64),
    element_id_ varchar(255),
    element_name_ varchar(255),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    correlation_id_ varchar(255),
    retries_ integer,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ timestamp,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ timestamp,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_history_job" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    lock_exp_time_ timestamp,
    lock_owner_ varchar(255),
    retries_ integer,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    adv_handler_cfg_id_ varchar(64),
    create_time_ timestamp,
    scope_type_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_identitylink" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    group_id_ varchar(255),
    type_ varchar(255),
    user_id_ varchar(255),
    task_id_ varchar(64),
    proc_inst_id_ varchar(64),
    proc_def_id_ varchar(64),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255)
);

CREATE TABLE "act_ru_job" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    lock_exp_time_ timestamp,
    lock_owner_ varchar(255),
    exclusive_ boolean,
    execution_id_ varchar(64),
    process_instance_id_ varchar(64),
    proc_def_id_ varchar(64),
    element_id_ varchar(255),
    element_name_ varchar(255),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    correlation_id_ varchar(255),
    retries_ integer,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ timestamp,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ timestamp,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_suspended_job" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    exclusive_ boolean,
    execution_id_ varchar(64),
    process_instance_id_ varchar(64),
    proc_def_id_ varchar(64),
    element_id_ varchar(255),
    element_name_ varchar(255),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    correlation_id_ varchar(255),
    retries_ integer,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ timestamp,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ timestamp,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_task" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    execution_id_ varchar(64),
    proc_inst_id_ varchar(64),
    proc_def_id_ varchar(64),
    task_def_id_ varchar(64),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    propagated_stage_inst_id_ varchar(255),
    state_ varchar(255),
    name_ varchar(255),
    parent_task_id_ varchar(64),
    description_ varchar(4000),
    task_def_key_ varchar(255),
    owner_ varchar(255),
    assignee_ varchar(255),
    delegation_ varchar(64),
    priority_ integer,
    create_time_ timestamp,
    in_progress_time_ timestamp,
    in_progress_started_by_ varchar(255),
    claim_time_ timestamp,
    claimed_by_ varchar(255),
    suspended_time_ timestamp,
    suspended_by_ varchar(255),
    in_progress_due_date_ timestamp,
    due_date_ timestamp,
    category_ varchar(255),
    suspension_state_ integer,
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    form_key_ varchar(255),
    is_count_enabled_ boolean,
    var_count_ integer,
    id_link_count_ integer,
    sub_task_count_ integer
);

CREATE TABLE "act_ru_timer_job" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    lock_exp_time_ timestamp,
    lock_owner_ varchar(255),
    exclusive_ boolean,
    execution_id_ varchar(64),
    process_instance_id_ varchar(64),
    proc_def_id_ varchar(64),
    element_id_ varchar(255),
    element_name_ varchar(255),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255),
    correlation_id_ varchar(255),
    retries_ integer,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ timestamp,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ timestamp,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "act_ru_variable" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    type_ varchar(255) NOT NULL,
    name_ varchar(255) NOT NULL,
    execution_id_ varchar(64),
    proc_inst_id_ varchar(64),
    task_id_ varchar(64),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    bytearray_id_ varchar(64),
    double_ double precision,
    long_ bigint,
    text_ varchar(4000),
    text2_ varchar(4000),
    meta_info_ varchar(4000)
);

CREATE TABLE "dual" (
    id smallint
);

CREATE TABLE "flw_channel_definition" (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    version_ integer,
    key_ varchar(255),
    category_ varchar(255),
    type_ varchar(255),
    implementation_ varchar(255),
    deployment_id_ varchar(255),
    create_time_ timestamp(3) without time zone,
    tenant_id_ varchar(255),
    resource_name_ varchar(255),
    description_ varchar(255)
);

CREATE TABLE "flw_event_definition" (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    version_ integer,
    key_ varchar(255),
    category_ varchar(255),
    deployment_id_ varchar(255),
    tenant_id_ varchar(255),
    resource_name_ varchar(255),
    description_ varchar(255)
);

CREATE TABLE "flw_event_deployment" (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    category_ varchar(255),
    deploy_time_ timestamp(3) without time zone,
    tenant_id_ varchar(255),
    parent_deployment_id_ varchar(255)
);

CREATE TABLE "flw_event_resource" (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    deployment_id_ varchar(255),
    resource_bytes_ bytea
);

CREATE TABLE "flw_ru_batch" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    type_ varchar(64) NOT NULL,
    search_key_ varchar(255),
    search_key2_ varchar(255),
    create_time_ timestamp NOT NULL,
    complete_time_ timestamp,
    status_ varchar(255),
    batch_doc_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "flw_ru_batch_part" (
    id_ varchar(64) NOT NULL,
    rev_ integer,
    batch_id_ varchar(64),
    type_ varchar(64) NOT NULL,
    scope_id_ varchar(64),
    sub_scope_id_ varchar(64),
    scope_type_ varchar(64),
    search_key_ varchar(255),
    search_key2_ varchar(255),
    create_time_ timestamp NOT NULL,
    complete_time_ timestamp,
    status_ varchar(255),
    result_doc_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE "infra_api_access_log" (
    id bigint NOT NULL,
    trace_id varchar(64) DEFAULT ''::varchar NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name varchar(50) NOT NULL,
    request_method varchar(16) DEFAULT ''::varchar NOT NULL,
    request_url varchar(255) DEFAULT ''::varchar NOT NULL,
    request_params text,
    response_body text,
    user_ip varchar(50) NOT NULL,
    user_agent varchar(512) NOT NULL,
    operate_module varchar(50) DEFAULT NULL::varchar,
    operate_name varchar(50) DEFAULT NULL::varchar,
    operate_type smallint DEFAULT 0,
    begin_time timestamp NOT NULL,
    end_time timestamp NOT NULL,
    duration integer NOT NULL,
    result_code integer DEFAULT 0 NOT NULL,
    result_msg varchar(512) DEFAULT ''::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_api_error_log" (
    id bigint NOT NULL,
    trace_id varchar(64) NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name varchar(50) NOT NULL,
    request_method varchar(16) NOT NULL,
    request_url varchar(255) NOT NULL,
    request_params varchar(8000) NOT NULL,
    user_ip varchar(50) NOT NULL,
    user_agent varchar(512) NOT NULL,
    exception_time timestamp NOT NULL,
    exception_name varchar(128) DEFAULT ''::varchar NOT NULL,
    exception_message text NOT NULL,
    exception_root_cause_message text NOT NULL,
    exception_stack_trace text NOT NULL,
    exception_class_name varchar(512) NOT NULL,
    exception_file_name varchar(512) NOT NULL,
    exception_method_name varchar(512) NOT NULL,
    exception_line_number integer NOT NULL,
    process_status smallint NOT NULL,
    process_time timestamp,
    process_user_id integer DEFAULT 0,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_codegen_column" (
    id bigint NOT NULL,
    table_id bigint NOT NULL,
    column_name varchar(200) NOT NULL,
    data_type varchar(100) NOT NULL,
    column_comment varchar(500) NOT NULL,
    nullable boolean NOT NULL,
    primary_key boolean NOT NULL,
    ordinal_position integer NOT NULL,
    java_type varchar(32) NOT NULL,
    java_field varchar(64) NOT NULL,
    dict_type varchar(200) DEFAULT ''::varchar,
    example varchar(64) DEFAULT NULL::varchar,
    create_operation boolean NOT NULL,
    update_operation boolean NOT NULL,
    list_operation boolean NOT NULL,
    list_operation_condition varchar(32) DEFAULT '='::varchar NOT NULL,
    list_operation_result boolean NOT NULL,
    html_type varchar(32) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_codegen_table" (
    id bigint NOT NULL,
    data_source_config_id bigint NOT NULL,
    scene smallint DEFAULT 1 NOT NULL,
    table_name varchar(200) DEFAULT ''::varchar NOT NULL,
    table_comment varchar(500) DEFAULT ''::varchar NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    module_name varchar(30) NOT NULL,
    business_name varchar(30) NOT NULL,
    class_name varchar(100) DEFAULT ''::varchar NOT NULL,
    class_comment varchar(50) NOT NULL,
    author varchar(50) NOT NULL,
    template_type smallint DEFAULT 1 NOT NULL,
    front_type smallint NOT NULL,
    parent_menu_id bigint,
    master_table_id bigint,
    sub_join_column_id bigint,
    sub_join_many boolean,
    tree_parent_column_id bigint,
    tree_name_column_id bigint,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_config" (
    id bigint NOT NULL,
    category varchar(50) NOT NULL,
    type smallint NOT NULL,
    name varchar(100) DEFAULT ''::varchar NOT NULL,
    config_key varchar(100) DEFAULT ''::varchar NOT NULL,
    value varchar(500) DEFAULT ''::varchar NOT NULL,
    visible boolean NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_data_source_config" (
    id bigint NOT NULL,
    name varchar(100) DEFAULT ''::varchar NOT NULL,
    url varchar(1024) NOT NULL,
    username varchar(255) NOT NULL,
    password varchar(255) DEFAULT ''::varchar NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_file" (
    id bigint NOT NULL,
    config_id bigint,
    name varchar(256) DEFAULT NULL::varchar,
    path varchar(512) NOT NULL,
    url varchar(1024) NOT NULL,
    type varchar(128) DEFAULT NULL::varchar,
    size integer NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_file_config" (
    id bigint NOT NULL,
    name varchar(63) NOT NULL,
    storage smallint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    master boolean NOT NULL,
    config varchar(4096) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_file_content" (
    id bigint NOT NULL,
    config_id bigint NOT NULL,
    path varchar(512) NOT NULL,
    content bytea NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_job" (
    id bigint NOT NULL,
    name varchar(32) NOT NULL,
    status smallint NOT NULL,
    handler_name varchar(64) NOT NULL,
    handler_param varchar(255) DEFAULT NULL::varchar,
    cron_expression varchar(32) NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    retry_interval integer DEFAULT 0 NOT NULL,
    monitor_timeout integer DEFAULT 0 NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "infra_job_log" (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    handler_name varchar(64) NOT NULL,
    handler_param varchar(255) DEFAULT NULL::varchar,
    execute_index smallint DEFAULT 1 NOT NULL,
    begin_time timestamp NOT NULL,
    end_time timestamp,
    duration integer,
    status smallint NOT NULL,
    result varchar(4000) DEFAULT ''::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_dept" (
    id bigint NOT NULL,
    name varchar(30) DEFAULT ''::varchar NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    sort integer DEFAULT 0 NOT NULL,
    leader_user_id bigint,
    phone varchar(11) DEFAULT NULL::varchar,
    email varchar(50) DEFAULT NULL::varchar,
    status smallint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_dict_data" (
    id bigint NOT NULL,
    sort integer DEFAULT 0 NOT NULL,
    label varchar(100) DEFAULT ''::varchar NOT NULL,
    value varchar(100) DEFAULT ''::varchar NOT NULL,
    dict_type varchar(100) DEFAULT ''::varchar NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    color_type varchar(100) DEFAULT ''::varchar,
    css_class varchar(100) DEFAULT ''::varchar,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_dict_type" (
    id bigint NOT NULL,
    name varchar(100) DEFAULT ''::varchar NOT NULL,
    type varchar(100) DEFAULT ''::varchar NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    deleted_time timestamp
);

CREATE TABLE "system_login_log" (
    id bigint NOT NULL,
    log_type bigint NOT NULL,
    trace_id varchar(64) DEFAULT ''::varchar NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    username varchar(50) DEFAULT ''::varchar NOT NULL,
    result smallint NOT NULL,
    user_ip varchar(50) NOT NULL,
    user_agent varchar(512) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_mail_account" (
    id bigint NOT NULL,
    mail varchar(255) NOT NULL,
    username varchar(255) NOT NULL,
    password varchar(255) NOT NULL,
    host varchar(255) NOT NULL,
    port integer NOT NULL,
    ssl_enable boolean DEFAULT false NOT NULL,
    starttls_enable boolean DEFAULT false NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_mail_log" (
    id bigint NOT NULL,
    user_id bigint,
    user_type smallint,
    to_mails varchar(1024) NOT NULL,
    cc_mails varchar(1024) DEFAULT NULL::varchar,
    bcc_mails varchar(1024) DEFAULT NULL::varchar,
    account_id bigint NOT NULL,
    from_mail varchar(255) NOT NULL,
    template_id bigint NOT NULL,
    template_code varchar(63) NOT NULL,
    template_nickname varchar(255) DEFAULT NULL::varchar,
    template_title varchar(255) NOT NULL,
    template_content text NOT NULL,
    template_params varchar(255) NOT NULL,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time timestamp,
    send_message_id varchar(255) DEFAULT NULL::varchar,
    send_exception varchar(4096) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_mail_template" (
    id bigint NOT NULL,
    name varchar(63) NOT NULL,
    code varchar(63) NOT NULL,
    account_id bigint NOT NULL,
    nickname varchar(255) DEFAULT NULL::varchar,
    title varchar(255) NOT NULL,
    content varchar(10240) NOT NULL,
    params varchar(255) NOT NULL,
    status smallint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_menu" (
    id bigint NOT NULL,
    name varchar(50) NOT NULL,
    permission varchar(100) DEFAULT ''::varchar NOT NULL,
    type smallint NOT NULL,
    sort integer DEFAULT 0 NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    path varchar(200) DEFAULT ''::varchar,
    icon varchar(100) DEFAULT '#'::varchar,
    component varchar(255) DEFAULT NULL::varchar,
    component_name varchar(255) DEFAULT NULL::varchar,
    status smallint DEFAULT 0 NOT NULL,
    visible boolean DEFAULT true NOT NULL,
    keep_alive boolean DEFAULT true NOT NULL,
    always_show boolean DEFAULT true NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_notice" (
    id bigint NOT NULL,
    title varchar(50) NOT NULL,
    content text NOT NULL,
    type smallint NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_notify_message" (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    template_id bigint NOT NULL,
    template_code varchar(64) NOT NULL,
    template_nickname varchar(63) NOT NULL,
    template_content varchar(1024) NOT NULL,
    template_type integer NOT NULL,
    template_params varchar(255) NOT NULL,
    read_status boolean NOT NULL,
    read_time timestamp,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_notify_template" (
    id bigint NOT NULL,
    name varchar(63) NOT NULL,
    code varchar(64) NOT NULL,
    nickname varchar(255) NOT NULL,
    content varchar(1024) NOT NULL,
    type smallint NOT NULL,
    params varchar(255) DEFAULT NULL::varchar,
    status smallint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_oauth2_access_token" (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    user_info varchar(512) NOT NULL,
    access_token varchar(255) NOT NULL,
    refresh_token varchar(32) NOT NULL,
    client_id varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT NULL::varchar,
    expires_time timestamp NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_oauth2_approve" (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    client_id varchar(255) NOT NULL,
    scope varchar(255) DEFAULT ''::varchar NOT NULL,
    approved boolean DEFAULT false NOT NULL,
    expires_time timestamp NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_oauth2_client" (
    id bigint NOT NULL,
    client_id varchar(255) NOT NULL,
    secret varchar(255) NOT NULL,
    name varchar(255) NOT NULL,
    logo varchar(255) NOT NULL,
    description varchar(255) DEFAULT NULL::varchar,
    status smallint NOT NULL,
    access_token_validity_seconds integer NOT NULL,
    refresh_token_validity_seconds integer NOT NULL,
    redirect_uris varchar(255) NOT NULL,
    authorized_grant_types varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT NULL::varchar,
    auto_approve_scopes varchar(255) DEFAULT NULL::varchar,
    authorities varchar(255) DEFAULT NULL::varchar,
    resource_ids varchar(255) DEFAULT NULL::varchar,
    additional_information varchar(4096) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_oauth2_code" (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    code varchar(32) NOT NULL,
    client_id varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT ''::varchar,
    expires_time timestamp NOT NULL,
    redirect_uri varchar(255) DEFAULT NULL::varchar,
    state varchar(255) DEFAULT ''::varchar NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_oauth2_refresh_token" (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    refresh_token varchar(32) NOT NULL,
    user_type smallint NOT NULL,
    client_id varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT NULL::varchar,
    expires_time timestamp NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_operate_log" (
    id bigint NOT NULL,
    trace_id varchar(64) DEFAULT ''::varchar NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    type varchar(50) NOT NULL,
    sub_type varchar(50) NOT NULL,
    biz_id bigint NOT NULL,
    action varchar(2000) DEFAULT ''::varchar NOT NULL,
    success boolean DEFAULT true NOT NULL,
    extra varchar(2000) DEFAULT ''::varchar NOT NULL,
    request_method varchar(16) DEFAULT ''::varchar,
    request_url varchar(255) DEFAULT ''::varchar,
    user_ip varchar(50) DEFAULT NULL::varchar,
    user_agent varchar(512) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_post" (
    id bigint NOT NULL,
    code varchar(64) NOT NULL,
    name varchar(50) NOT NULL,
    sort integer NOT NULL,
    status smallint NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_role" (
    id bigint NOT NULL,
    name varchar(30) NOT NULL,
    code varchar(100) NOT NULL,
    sort integer NOT NULL,
    data_scope smallint DEFAULT 1 NOT NULL,
    data_scope_dept_ids varchar(500) DEFAULT ''::varchar NOT NULL,
    status smallint NOT NULL,
    type smallint NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_role_menu" (
    id bigint NOT NULL,
    role_id bigint NOT NULL,
    menu_id bigint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_sms_channel" (
    id bigint NOT NULL,
    signature varchar(12) NOT NULL,
    code varchar(63) NOT NULL,
    status smallint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    api_key varchar(128) NOT NULL,
    api_secret varchar(128) DEFAULT NULL::varchar,
    callback_url varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_sms_code" (
    id bigint NOT NULL,
    mobile varchar(11) NOT NULL,
    code varchar(6) NOT NULL,
    create_ip varchar(15) NOT NULL,
    scene smallint NOT NULL,
    today_index smallint NOT NULL,
    used smallint NOT NULL,
    used_time timestamp,
    used_ip varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_sms_log" (
    id bigint NOT NULL,
    channel_id bigint NOT NULL,
    channel_code varchar(63) NOT NULL,
    template_id bigint NOT NULL,
    template_code varchar(63) NOT NULL,
    template_type smallint NOT NULL,
    template_content varchar(255) NOT NULL,
    template_params varchar(255) NOT NULL,
    api_template_id varchar(63) NOT NULL,
    mobile varchar(11) NOT NULL,
    user_id bigint,
    user_type smallint,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time timestamp,
    api_send_code varchar(63) DEFAULT NULL::varchar,
    api_send_msg varchar(255) DEFAULT NULL::varchar,
    api_request_id varchar(255) DEFAULT NULL::varchar,
    api_serial_no varchar(255) DEFAULT NULL::varchar,
    receive_status smallint DEFAULT 0 NOT NULL,
    receive_time timestamp,
    api_receive_code varchar(63) DEFAULT NULL::varchar,
    api_receive_msg varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_sms_template" (
    id bigint NOT NULL,
    type smallint NOT NULL,
    status smallint NOT NULL,
    code varchar(63) NOT NULL,
    name varchar(63) NOT NULL,
    content varchar(255) NOT NULL,
    params varchar(255) NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    api_template_id varchar(63) NOT NULL,
    channel_id bigint NOT NULL,
    channel_code varchar(63) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_social_client" (
    id bigint NOT NULL,
    name varchar(255) NOT NULL,
    social_type smallint NOT NULL,
    user_type smallint NOT NULL,
    client_id varchar(255) NOT NULL,
    client_secret varchar(255) NOT NULL,
    agent_id varchar(255) DEFAULT NULL::varchar,
    public_key varchar(2048) DEFAULT NULL::varchar,
    status smallint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_social_user" (
    id bigint NOT NULL,
    type smallint NOT NULL,
    openid varchar(32) NOT NULL,
    token varchar(256) DEFAULT NULL::varchar,
    raw_token_info varchar(1024) NOT NULL,
    nickname varchar(32) NOT NULL,
    avatar varchar(255) DEFAULT NULL::varchar,
    raw_user_info varchar(1024) NOT NULL,
    code varchar(256) NOT NULL,
    state varchar(256) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_social_user_bind" (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type smallint NOT NULL,
    social_type smallint NOT NULL,
    social_user_id bigint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_tenant" (
    id bigint NOT NULL,
    name varchar(30) NOT NULL,
    contact_user_id bigint,
    contact_name varchar(30) NOT NULL,
    contact_mobile varchar(500) DEFAULT NULL::varchar,
    status smallint DEFAULT 0 NOT NULL,
    websites varchar(1024) DEFAULT ''::varchar,
    package_id bigint NOT NULL,
    expire_time timestamp NOT NULL,
    account_count integer NOT NULL,
    creator varchar(64) DEFAULT ''::varchar NOT NULL,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_tenant_package" (
    id bigint CONSTRAINT system_tenant_package_id_not_null1 NOT NULL,
    name varchar(30) NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark varchar(256) DEFAULT ''::varchar,
    menu_ids varchar(4096) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar NOT NULL,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_user_post" (
    id bigint NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    post_id bigint DEFAULT 0 NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_user_role" (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    role_id bigint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "system_users" (
    id bigint NOT NULL,
    username varchar(30) NOT NULL,
    password varchar(100) DEFAULT ''::varchar NOT NULL,
    nickname varchar(30) NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    dept_id bigint,
    post_ids varchar(255) DEFAULT NULL::varchar,
    email varchar(50) DEFAULT ''::varchar,
    mobile varchar(11) DEFAULT ''::varchar,
    sex smallint DEFAULT 0,
    avatar varchar(512) DEFAULT ''::varchar,
    status smallint DEFAULT 0 NOT NULL,
    login_ip varchar(50) DEFAULT ''::varchar,
    login_date timestamp,
    creator varchar(64) DEFAULT ''::varchar,
    create_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted smallint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE "bpm_user_group" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "description" varchar(255) NOT NULL,
    "status" smallint NOT NULL,
    "user_ids" varchar(255) NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "bpm_category" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "code" varchar(63) NOT NULL,
    "description" varchar(255) NOT NULL,
    "status" smallint NOT NULL,
    "sort" int NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "bpm_form" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "status" smallint NOT NULL,
    "fields" varchar(255) NOT NULL,
    "conf" varchar(255) NOT NULL,
    "remark" varchar(255),
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "bpm_process_expression" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "status" smallint NOT NULL,
    "expression" varchar(255) NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "bpm_process_listener" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "status" smallint NOT NULL,
    "type" varchar(30) NOT NULL,
    "event" varchar(30) NOT NULL,
    "value_type" varchar(30) NOT NULL,
    "value" varchar(255) NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "bpm_oa_leave" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id" bigint NOT NULL,
    "type" smallint NOT NULL,
    "reason" varchar(255) NOT NULL,
    "start_time" timestamp NOT NULL,
    "end_time" timestamp NOT NULL,
    "day" bigint NOT NULL,
    "status" smallint NOT NULL,
    "process_instance_id" varchar(64) DEFAULT '',
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_private_message" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "client_message_id" varchar(64) DEFAULT NULL,
    "sender_id" bigint NOT NULL,
    "receiver_id" bigint NOT NULL,
    "type" smallint NOT NULL,
    "content" varchar(8192) DEFAULT NULL,
    "status" smallint NOT NULL,
    "receipt_status" smallint NOT NULL DEFAULT 0,
    "send_time" timestamp NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_private_message_sender_client" UNIQUE ("sender_id", "client_message_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_group_message" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "client_message_id" varchar(64) DEFAULT NULL,
    "sender_id" bigint NOT NULL,
    "group_id" bigint NOT NULL,
    "type" smallint NOT NULL,
    "content" varchar(8192) DEFAULT NULL,
    "status" smallint NOT NULL,
    "send_time" timestamp NOT NULL,
    "receiver_user_ids" text DEFAULT NULL,
    "at_user_ids" varchar(1024) DEFAULT NULL,
    "receipt_status" smallint NOT NULL DEFAULT 0,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_group_message_sender_client" UNIQUE ("sender_id", "client_message_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_group" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(64) NOT NULL,
    "owner_user_id" bigint NOT NULL,
    "avatar" varchar(512) DEFAULT NULL,
    "notice" varchar(2048) DEFAULT NULL,
    "banned" smallint DEFAULT 0,
    "banned_reason" varchar(512) DEFAULT NULL,
    "banned_time" timestamp DEFAULT NULL,
    "status" smallint NOT NULL,
    "dissolved_time" timestamp DEFAULT NULL,
    "muted_all" smallint DEFAULT 0,
    "join_approval" smallint NOT NULL DEFAULT 0,
    "pinned_message_ids" varchar(128) DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_group_member" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "group_id" bigint NOT NULL,
    "user_id" bigint NOT NULL,
    "display_user_name" varchar(64) DEFAULT NULL,
    "group_remark" varchar(64) DEFAULT NULL,
    "silent" smallint DEFAULT 0,
    "status" smallint NOT NULL,
    "role" smallint NOT NULL DEFAULT 3,
    "join_time" timestamp DEFAULT NULL,
    "add_source" smallint DEFAULT NULL,
    "inviter_user_id" bigint DEFAULT NULL,
    "quit_time" timestamp DEFAULT NULL,
    "mute_end_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_group_member" UNIQUE ("group_id", "user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_friend" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id" bigint NOT NULL,
    "friend_user_id" bigint NOT NULL,
    "silent" smallint DEFAULT 0,
    "display_name" varchar(64) NOT NULL DEFAULT '',
    "add_source" smallint DEFAULT NULL,
    "pinned" smallint DEFAULT 0,
    "blocked" smallint DEFAULT 0,
    "status" smallint NOT NULL,
    "add_time" timestamp DEFAULT NULL,
    "delete_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_user_friend" UNIQUE ("user_id", "friend_user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_friend_request" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "from_user_id" bigint NOT NULL,
    "to_user_id" bigint NOT NULL,
    "handle_result" smallint NOT NULL DEFAULT 0,
    "apply_content" varchar(255) DEFAULT NULL,
    "handle_content" varchar(255) DEFAULT NULL,
    "display_name" varchar(64) DEFAULT NULL,
    "add_source" smallint DEFAULT NULL,
    "handle_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_friend_request" UNIQUE ("from_user_id", "to_user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_group_request" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "group_id" bigint NOT NULL,
    "user_id" bigint NOT NULL,
    "inviter_user_id" bigint DEFAULT NULL,
    "apply_content" varchar(255) DEFAULT NULL,
    "add_source" smallint DEFAULT NULL,
    "handle_result" smallint NOT NULL DEFAULT 0,
    "handle_user_id" bigint DEFAULT NULL,
    "handle_content" varchar(255) DEFAULT NULL,
    "handle_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_group_request" UNIQUE ("group_id", "user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_face_pack" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(64) NOT NULL,
    "icon" varchar(512) DEFAULT NULL,
    "sort" int NOT NULL DEFAULT 0,
    "status" smallint NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_face_pack_item" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "pack_id" bigint NOT NULL,
    "url" varchar(512) NOT NULL,
    "name" varchar(64) DEFAULT NULL,
    "width" int NOT NULL DEFAULT 0,
    "height" int NOT NULL DEFAULT 0,
    "sort" int NOT NULL DEFAULT 0,
    "status" smallint NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_rtc_call" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "room" varchar(64) NOT NULL,
    "conversation_type" smallint NOT NULL,
    "media_type" smallint NOT NULL,
    "inviter_user_id" bigint NOT NULL,
    "group_id" bigint DEFAULT NULL,
    "status" smallint NOT NULL,
    "end_reason" smallint DEFAULT NULL,
    "start_time" timestamp NOT NULL,
    "accept_time" timestamp DEFAULT NULL,
    "end_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_rtc_participant" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "call_id" bigint NOT NULL,
    "room" varchar(64) NOT NULL,
    "user_id" bigint NOT NULL,
    "role" smallint NOT NULL,
    "status" smallint NOT NULL,
    "invite_time" timestamp NOT NULL,
    "accept_time" timestamp DEFAULT NULL,
    "leave_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_rtc_participant_room_user" UNIQUE ("room", "user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_face_user_item" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id" bigint NOT NULL,
    "url" varchar(512) NOT NULL,
    "name" varchar(64) DEFAULT NULL,
    "width" int NOT NULL DEFAULT 0,
    "height" int NOT NULL DEFAULT 0,
    "sort" int NOT NULL DEFAULT 0,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_face_user_item_user_url_deleted" UNIQUE ("user_id", "url", "deleted"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_channel" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "code" varchar(64) NOT NULL,
    "name" varchar(64) NOT NULL,
    "avatar" varchar(512) DEFAULT NULL,
    "sort" int NOT NULL DEFAULT 0,
    "status" smallint NOT NULL DEFAULT 0,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_channel_material" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "channel_id" bigint NOT NULL,
    "type" smallint NOT NULL,
    "title" varchar(128) NOT NULL,
    "cover_url" varchar(512) DEFAULT NULL,
    "summary" varchar(255) DEFAULT NULL,
    "content" text DEFAULT NULL,
    "url" varchar(512) DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_channel_message" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "channel_id" bigint NOT NULL,
    "material_id" bigint NOT NULL,
    "type" smallint NOT NULL,
    "content" varchar(8192) DEFAULT NULL,
    "receiver_user_ids" text DEFAULT NULL,
    "send_time" timestamp NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_conversation_read" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id" bigint NOT NULL,
    "conversation_type" smallint NOT NULL,
    "target_id" bigint NOT NULL,
    "message_id" bigint NOT NULL,
    "read_time" timestamp NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_conversation_read_user_target" UNIQUE ("user_id", "conversation_type", "target_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "im_sensitive_word" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "word" varchar(128) NOT NULL,
    "status" smallint NOT NULL DEFAULT 0,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_sensitive_word" UNIQUE ("word", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_app" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "app_key"              varchar(64)   NOT NULL,
    "name"              varchar(64)   NOT NULL,
    "status"            smallint       NOT NULL,
    "remark"            varchar(255)           DEFAULT NULL,
    "order_notify_url"    varchar(1024) NOT NULL,
    "refund_notify_url" varchar(1024) NOT NULL,
    "creator"           varchar(64)            DEFAULT '',
    "create_time"       timestamp      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"           varchar(64)            DEFAULT '',
    "update_time"       timestamp      NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"           smallint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_channel" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "code"        varchar(32)    NOT NULL,
    "status"      smallint     NOT NULL,
    "remark"      varchar(255)            DEFAULT NULL,
    "fee_rate"    double precision         NOT NULL DEFAULT 0,
    "app_id"      bigint     NOT NULL,
    "config"      varchar(10240) NOT NULL,
    "creator"     varchar(64)    NULL     DEFAULT '',
    "create_time" timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"     varchar(64)    NULL     DEFAULT '',
    "update_time" timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"     smallint         NOT NULL DEFAULT 0,
    "tenant_id" bigint not null DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_order" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "app_id"               bigint    NOT NULL,
    "channel_id"           bigint             DEFAULT NULL,
    "channel_code"         varchar(32)            DEFAULT NULL,
    "merchant_order_id"    varchar(64)   NOT NULL,
    "subject"              varchar(32)   NOT NULL,
    "body"                 varchar(128)  NOT NULL,
    "notify_url"           varchar(1024) NOT NULL,
    "price"                bigint    NOT NULL,
    "channel_fee_rate"     double precision                 DEFAULT 0,
    "channel_fee_price"    bigint             DEFAULT 0,
    "status"               smallint    NOT NULL,
    "user_ip"              varchar(50)   NOT NULL,
    "user_id"              bigint             DEFAULT NULL,
    "user_type"            smallint             DEFAULT NULL,
    "expire_time"          timestamp   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "success_time"         timestamp(0)            DEFAULT CURRENT_TIMESTAMP,
    "notify_time"          timestamp(0)            DEFAULT CURRENT_TIMESTAMP,
    "extension_id" bigint             DEFAULT NULL,
    "no"                   varchar(64)   NULL,
    "refund_price"         bigint    NOT NULL,
    "channel_user_id"      varchar(255)           DEFAULT NULL,
    "channel_order_no"     varchar(64)            DEFAULT NULL,
    "creator"              varchar(64)            DEFAULT '',
    "create_time"          timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"              varchar(64)            DEFAULT '',
    "update_time"          timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"              smallint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_order_extension" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "no"           varchar(64)         NOT NULL,
    "order_id"           bigint    NOT NULL,
    "channel_id"         bigint    NOT NULL,
    "channel_code"       varchar(32)   NOT NULL,
    "user_ip"            varchar(50)   NULL     DEFAULT NULL,
    "status"             smallint    NOT NULL,
    "channel_extras"     varchar(1024) NULL     DEFAULT NULL,
    "channel_error_code"  varchar(64)  NULL,
    "channel_error_msg" varchar(64)    NULL,
    "channel_notify_data" varchar(1024)  NULL,
    "creator"            varchar(64)   NULL     DEFAULT '',
    "create_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"            varchar(64)   NULL     DEFAULT '',
    "update_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"            smallint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_refund" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "no"           varchar(64)         NOT NULL,
    "app_id"             bigint    NOT NULL,
    "channel_id"         bigint    NOT NULL,
    "channel_code"       varchar(32)   NOT NULL,
    "order_id"           bigint    NOT NULL,
    "order_no"           varchar(64)    NOT NULL,
    "merchant_order_id"  varchar(64)   NOT NULL,
    "merchant_refund_id" varchar(64)   NOT NULL,
    "notify_url"         varchar(1024) NOT NULL,
    "status"             smallint    NOT NULL,
    "pay_price"         bigint    NOT NULL,
    "refund_price"      bigint    NOT NULL,
    "reason"             varchar(256)  NOT NULL,
    "user_ip"            varchar(50)   NULL     DEFAULT NULL,
    "user_id"            bigint    NULL     DEFAULT NULL,
    "user_type"          smallint    NULL     DEFAULT NULL,
    "channel_order_no"   varchar(64)   NOT NULL,
    "channel_refund_no"  varchar(64)   NULL     DEFAULT NULL,
    "success_time"       timestamp(0)   NULL     DEFAULT NULL,
    "channel_error_code" varchar(128)  NULL     DEFAULT NULL,
    "channel_error_msg"  varchar(256)  NULL     DEFAULT NULL,
    "channel_notify_data" varchar(1024)  NULL,
    "creator"            varchar(64)   NULL     DEFAULT '',
    "create_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"            varchar(64)   NULL     DEFAULT '',
    "update_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"            smallint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_notify_task" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "app_id"             bigint    NOT NULL,
    "type"               smallint    NOT NULL,
    "data_id"           bigint    NOT NULL,
    "merchant_order_id"           varchar(64)    NOT NULL,
    "status"             smallint    NOT NULL,
    "next_notify_time"       timestamp(0)   NULL     DEFAULT NULL,
    "last_execute_time"       timestamp(0)   NULL     DEFAULT NULL,
    "notify_times"         int    NOT NULL,
    "max_notify_times"         int    NOT NULL,
    "notify_url"         varchar(1024) NOT NULL,
    "creator"            varchar(64)   NULL     DEFAULT '',
    "create_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"            varchar(64)   NULL     DEFAULT '',
    "update_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"            smallint        NOT NULL DEFAULT 0,
    "tenant_id"           bigint    NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_notify_log" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "task_id"             bigint    NOT NULL,
    "notify_times"         int    NOT NULL,
    "response"         varchar(1024) NOT NULL,
    "status"             smallint    NOT NULL,
    "creator"            varchar(64)   NULL     DEFAULT '',
    "create_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"            varchar(64)   NULL     DEFAULT '',
    "update_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"            smallint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_transfer" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "no"                   varchar(64)   NOT NULL,
    "app_id"               bigint    NOT NULL,
    "channel_id"           bigint    NOT NULL,
    "channel_code"         varchar(32)   NOT NULL,
    "user_id"              bigint    NULL     DEFAULT NULL,
    "user_type"            smallint    NULL     DEFAULT NULL,
    "merchant_transfer_id" varchar(64)   NOT NULL,
    "price"                bigint    NOT NULL,
    "subject"              varchar(256)  NOT NULL,
    "user_account"         varchar(256)  NOT NULL,
    "user_name"            varchar(64)   NULL     DEFAULT NULL,
    "status"               smallint    NOT NULL,
    "notify_url"           varchar(1024) NULL     DEFAULT NULL,
    "user_ip"              varchar(50)   NULL     DEFAULT NULL,
    "channel_transfer_no"  varchar(64)   NULL     DEFAULT NULL,
    "success_time"         timestamp(0)   NULL     DEFAULT NULL,
    "channel_error_code"   varchar(128)  NULL     DEFAULT NULL,
    "channel_error_msg"    varchar(256)  NULL     DEFAULT NULL,
    "channel_notify_data"  varchar(1024) NULL     DEFAULT NULL,
    "channel_extras"       varchar(1024) NULL     DEFAULT NULL,
    "channel_package_info" varchar(1024) NULL     DEFAULT NULL,
    "creator"              varchar(64)   NULL     DEFAULT '',
    "create_time"          timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"              varchar(64)   NULL     DEFAULT '',
    "update_time"          timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"              smallint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_wallet" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id"        bigint  NOT NULL,
    "user_type"      smallint  NOT NULL,
    "balance"        int     NOT NULL DEFAULT 0,
    "freeze_price"   int     NOT NULL DEFAULT 0,
    "total_expense"  int     NOT NULL DEFAULT 0,
    "total_recharge" int     NOT NULL DEFAULT 0,
    "creator"        varchar(64) NULL     DEFAULT '',
    "create_time"    timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"        varchar(64) NULL     DEFAULT '',
    "update_time"    timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"        smallint      NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "pay_wallet_transaction" (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "no"          varchar(64)  NOT NULL,
    "wallet_id"   bigint   NOT NULL,
    "biz_type"    smallint   NOT NULL,
    "biz_id"      varchar(64)  NOT NULL,
    "title"       varchar(128) NOT NULL,
    "price"       int      NOT NULL,
    "balance"     int      NOT NULL,
    "creator"     varchar(64)  NULL     DEFAULT '',
    "create_time" timestamp(0)  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"     varchar(64)  NULL     DEFAULT '',
    "update_time" timestamp(0)  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"     smallint       NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE "bpm_process_definition_info" (
    "id" bigint NOT NULL,
    "process_definition_id" text,
    "model_id" text,
    "model_type" int,
    "category" text,
    "icon" text,
    "description" text,
    "form_type" int,
    "form_id" bigint,
    "form_conf" text,
    "form_fields" text,
    "form_custom_create_path" text,
    "form_custom_view_path" text,
    "simple_model" text,
    "visible" smallint,
    "sort" bigint,
    "start_user_ids" bigint,
    "start_dept_ids" text,
    "manager_user_ids" bigint,
    "allow_cancel_running_process" smallint,
    "allow_withdraw_task" smallint,
    "process_id_rule" text,
    "auto_approval_type" int,
    "title_setting" text,
    "summary_setting" text,
    "process_before_trigger_setting" text,
    "process_after_trigger_setting" text,
    "task_before_trigger_setting" text,
    "task_after_trigger_setting" text,
    "print_template_setting" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "bpm_process_instance_copy" (
    "id" bigint NOT NULL,
    "start_user_id" bigint,
    "process_instance_name" text,
    "process_instance_id" text,
    "process_definition_id" text,
    "category" text,
    "activity_id" text,
    "activity_name" text,
    "task_id" text,
    "user_id" bigint,
    "reason" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "pay_demo_order" (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "spu_id" bigint,
    "spu_name" text,
    "price" int,
    "pay_status" smallint,
    "pay_order_id" bigint,
    "pay_time" timestamp,
    "pay_channel_code" text,
    "pay_refund_id" bigint,
    "refund_price" int,
    "refund_time" timestamp,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "pay_demo_withdraw" (
    "id" bigint NOT NULL,
    "subject" text,
    "price" int,
    "user_account" text,
    "user_name" text,
    "type" int,
    "status" int,
    "pay_transfer_id" bigint,
    "transfer_channel_code" text,
    "transfer_time" timestamp,
    "transfer_error_msg" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "pay_wallet_recharge" (
    "id" bigint NOT NULL,
    "wallet_id" bigint,
    "total_price" int,
    "pay_price" int,
    "bonus_price" int,
    "package_id" bigint,
    "pay_status" smallint,
    "pay_order_id" bigint,
    "pay_channel_code" text,
    "pay_time" timestamp,
    "pay_refund_id" bigint,
    "refund_total_price" int,
    "refund_pay_price" int,
    "refund_bonus_price" int,
    "refund_time" timestamp,
    "refund_status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "pay_wallet_recharge_package" (
    "id" bigint NOT NULL,
    "name" text,
    "pay_price" int,
    "bonus_price" int,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_account" (
    "id" bigint NOT NULL,
    "name" text,
    "account" text,
    "app_id" text,
    "app_secret" text,
    "token" text,
    "aes_key" text,
    "qr_code_url" text,
    "remark" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_auto_reply" (
    "id" bigint NOT NULL,
    "account_id" bigint,
    "app_id" text,
    "type" int,
    "request_keyword" text,
    "request_match" int,
    "request_message_type" text,
    "response_message_type" text,
    "response_content" text,
    "response_media_id" text,
    "response_media_url" text,
    "response_title" text,
    "response_description" text,
    "response_thumb_media_id" text,
    "response_thumb_media_url" text,
    "response_articles" text,
    "response_music_url" text,
    "response_hq_music_url" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_material" (
    "id" bigint NOT NULL,
    "account_id" bigint,
    "app_id" text,
    "media_id" text,
    "type" text,
    "permanent" smallint,
    "url" text,
    "name" text,
    "mp_url" text,
    "title" text,
    "introduction" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_menu" (
    "id" bigint NOT NULL,
    "account_id" bigint,
    "app_id" text,
    "name" text,
    "menu_key" text,
    "parent_id" bigint,
    "type" text,
    "url" text,
    "mini_program_app_id" text,
    "mini_program_page_path" text,
    "article_id" text,
    "reply_message_type" text,
    "reply_content" text,
    "reply_media_id" text,
    "reply_media_url" text,
    "reply_title" text,
    "reply_description" text,
    "reply_thumb_media_id" text,
    "reply_thumb_media_url" text,
    "reply_articles" text,
    "reply_music_url" text,
    "reply_hq_music_url" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_message" (
    "id" bigint NOT NULL,
    "msg_id" bigint,
    "account_id" bigint,
    "app_id" text,
    "user_id" bigint,
    "openid" text,
    "type" text,
    "send_from" int,
    "content" text,
    "media_id" text,
    "media_url" text,
    "recognition" text,
    "format" text,
    "title" text,
    "description" text,
    "thumb_media_id" text,
    "thumb_media_url" text,
    "url" text,
    "location_x" double precision,
    "location_y" double precision,
    "scale" double precision,
    "label" text,
    "articles" text,
    "music_url" text,
    "hq_music_url" text,
    "event" text,
    "event_key" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_message_template" (
    "id" bigint NOT NULL,
    "account_id" bigint,
    "app_id" text,
    "template_id" text,
    "title" text,
    "content" text,
    "example" text,
    "primary_industry" text,
    "deputy_industry" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_tag" (
    "id" bigint NOT NULL,
    "tag_id" bigint,
    "name" text,
    "count" int,
    "account_id" bigint,
    "app_id" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "mp_user" (
    "id" bigint NOT NULL,
    "openid" text,
    "union_id" text,
    "subscribe_status" int,
    "subscribe_time" timestamp,
    "unsubscribe_time" timestamp,
    "nickname" text,
    "head_image_url" text,
    "language" text,
    "country" text,
    "province" text,
    "city" text,
    "remark" text,
    "tag_ids" text,
    "account_id" bigint,
    "app_id" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_api_key" (
    "id" bigint NOT NULL,
    "name" text,
    "api_key" text,
    "platform" text,
    "url" text,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_chat_conversation" (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "title" text,
    "pinned" smallint,
    "pinned_time" timestamp,
    "role_id" bigint,
    "model_id" bigint,
    "model" text,
    "system_message" text,
    "temperature" double precision,
    "max_tokens" int,
    "max_contexts" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_chat_message" (
    "id" bigint NOT NULL,
    "conversation_id" bigint,
    "reply_id" bigint,
    "type" text,
    "user_id" bigint,
    "role_id" bigint,
    "model" text,
    "model_id" bigint,
    "content" text,
    "reasoning_content" text,
    "use_context" smallint,
    "segment_ids" text,
    "web_search_pages" text,
    "attachment_urls" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_chat_role" (
    "id" bigint NOT NULL,
    "name" text,
    "avatar" text,
    "category" text,
    "description" text,
    "system_message" text,
    "user_id" bigint,
    "model_id" bigint,
    "knowledge_ids" text,
    "tool_ids" text,
    "mcp_client_names" text,
    "public_status" smallint,
    "sort" int,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_image" (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "prompt" text,
    "platform" text,
    "model_id" bigint,
    "model" text,
    "width" int,
    "height" int,
    "status" int,
    "finish_time" timestamp,
    "error_message" text,
    "pic_url" text,
    "public_status" smallint,
    "options" text,
    "buttons" text,
    "task_id" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_knowledge" (
    "id" bigint NOT NULL,
    "name" text,
    "description" text,
    "embedding_model_id" bigint,
    "embedding_model" text,
    "top_k" int,
    "similarity_threshold" double precision,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_knowledge_document" (
    "id" bigint NOT NULL,
    "knowledge_id" bigint,
    "name" text,
    "url" text,
    "content" text,
    "content_length" int,
    "tokens" int,
    "segment_max_tokens" int,
    "retrieval_count" int,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_knowledge_segment" (
    "id" bigint NOT NULL,
    "knowledge_id" bigint,
    "document_id" bigint,
    "content" text,
    "content_length" int,
    "vector_id" text,
    "tokens" int,
    "retrieval_count" int,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_mind_map" (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "platform" text,
    "model_id" bigint,
    "model" text,
    "prompt" text,
    "generated_content" text,
    "error_message" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_model" (
    "id" bigint NOT NULL,
    "key_id" bigint,
    "name" text,
    "model" text,
    "platform" text,
    "type" int,
    "sort" int,
    "status" int,
    "temperature" double precision,
    "max_tokens" int,
    "max_contexts" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_music" (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "title" text,
    "lyric" text,
    "image_url" text,
    "audio_url" text,
    "video_url" text,
    "status" int,
    "generate_mode" int,
    "description" text,
    "platform" text,
    "model" text,
    "tags" text,
    "duration" double precision,
    "public_status" smallint,
    "task_id" text,
    "error_message" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_tool" (
    "id" bigint NOT NULL,
    "name" text,
    "description" text,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_workflow" (
    "id" bigint NOT NULL,
    "name" text,
    "code" text,
    "graph" text,
    "remark" text,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "ai_write" (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "type" int,
    "platform" text,
    "model_id" bigint,
    "model" text,
    "prompt" text,
    "generated_content" text,
    "original_content" text,
    "length" int,
    "format" int,
    "tone" int,
    "language" int,
    "error_message" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE TABLE "report_go_view_project" (
    "id" bigint NOT NULL,
    "name" text,
    "pic_url" text,
    "content" text,
    "status" int,
    "remark" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" smallint NOT NULL DEFAULT 0
);

CREATE SEQUENCE "act_evt_log_log_nr__seq" AS integer START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "act_hi_tsk_log_id__seq" AS integer START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_api_access_log_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_api_error_log_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_codegen_column_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_codegen_table_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_config_seq" START WITH 14 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_data_source_config_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_file_config_seq" START WITH 36 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_file_content_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_file_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_job_log_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "infra_job_seq" START WITH 12909 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_dept_seq" START WITH 118 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_dict_data_seq" START WITH 1635 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_dict_type_seq" START WITH 353 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_login_log_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_mail_account_seq" START WITH 5 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_mail_log_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_mail_template_seq" START WITH 16 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_menu_seq" START WITH 12940 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_notice_seq" START WITH 5 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_notify_message_seq" START WITH 97 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_notify_template_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_oauth2_access_token_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_oauth2_approve_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_oauth2_client_seq" START WITH 43 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_oauth2_code_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_oauth2_refresh_token_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_operate_log_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_post_seq" START WITH 8 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_role_menu_seq" START WITH 9100 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_role_seq" START WITH 163 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_sms_channel_seq" START WITH 8 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_sms_code_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_sms_log_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_sms_template_seq" START WITH 20 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_social_client_seq" START WITH 48 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_social_user_bind_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_social_user_seq" START WITH 1 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_tenant_package_seq" START WITH 114 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_tenant_seq" START WITH 123 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_user_post_seq" START WITH 130 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_user_role_seq" START WITH 84 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "system_users_seq" START WITH 241 INCREMENT BY 1 NO MINVALUE NO MAXVALUE CACHE 1;

CREATE SEQUENCE "bpm_process_definition_info_seq" ALTER SEQUENCE "bpm_process_definition_info_seq" OWNED BY "bpm_process_definition_info"."id";

CREATE SEQUENCE "bpm_process_instance_copy_seq" ALTER SEQUENCE "bpm_process_instance_copy_seq" OWNED BY "bpm_process_instance_copy"."id";

CREATE SEQUENCE "pay_demo_order_seq" ALTER SEQUENCE "pay_demo_order_seq" OWNED BY "pay_demo_order"."id";

CREATE SEQUENCE "pay_demo_withdraw_seq" ALTER SEQUENCE "pay_demo_withdraw_seq" OWNED BY "pay_demo_withdraw"."id";

CREATE SEQUENCE "pay_wallet_recharge_seq" ALTER SEQUENCE "pay_wallet_recharge_seq" OWNED BY "pay_wallet_recharge"."id";

CREATE SEQUENCE "pay_wallet_recharge_package_seq" ALTER SEQUENCE "pay_wallet_recharge_package_seq" OWNED BY "pay_wallet_recharge_package"."id";

CREATE SEQUENCE "mp_account_seq" ALTER SEQUENCE "mp_account_seq" OWNED BY "mp_account"."id";

CREATE SEQUENCE "mp_auto_reply_seq" ALTER SEQUENCE "mp_auto_reply_seq" OWNED BY "mp_auto_reply"."id";

CREATE SEQUENCE "mp_material_seq" ALTER SEQUENCE "mp_material_seq" OWNED BY "mp_material"."id";

CREATE SEQUENCE "mp_menu_seq" ALTER SEQUENCE "mp_menu_seq" OWNED BY "mp_menu"."id";

CREATE SEQUENCE "mp_message_seq" ALTER SEQUENCE "mp_message_seq" OWNED BY "mp_message"."id";

CREATE SEQUENCE "mp_message_template_seq" ALTER SEQUENCE "mp_message_template_seq" OWNED BY "mp_message_template"."id";

CREATE SEQUENCE "mp_tag_seq" ALTER SEQUENCE "mp_tag_seq" OWNED BY "mp_tag"."id";

CREATE SEQUENCE "mp_user_seq" ALTER SEQUENCE "mp_user_seq" OWNED BY "mp_user"."id";

CREATE SEQUENCE "ai_api_key_seq" ALTER SEQUENCE "ai_api_key_seq" OWNED BY "ai_api_key"."id";

CREATE SEQUENCE "ai_chat_conversation_seq" ALTER SEQUENCE "ai_chat_conversation_seq" OWNED BY "ai_chat_conversation"."id";

CREATE SEQUENCE "ai_chat_message_seq" ALTER SEQUENCE "ai_chat_message_seq" OWNED BY "ai_chat_message"."id";

CREATE SEQUENCE "ai_chat_role_seq" ALTER SEQUENCE "ai_chat_role_seq" OWNED BY "ai_chat_role"."id";

CREATE SEQUENCE "ai_image_seq" ALTER SEQUENCE "ai_image_seq" OWNED BY "ai_image"."id";

CREATE SEQUENCE "ai_knowledge_seq" ALTER SEQUENCE "ai_knowledge_seq" OWNED BY "ai_knowledge"."id";

CREATE SEQUENCE "ai_knowledge_document_seq" ALTER SEQUENCE "ai_knowledge_document_seq" OWNED BY "ai_knowledge_document"."id";

CREATE SEQUENCE "ai_knowledge_segment_seq" ALTER SEQUENCE "ai_knowledge_segment_seq" OWNED BY "ai_knowledge_segment"."id";

CREATE SEQUENCE "ai_mind_map_seq" ALTER SEQUENCE "ai_mind_map_seq" OWNED BY "ai_mind_map"."id";

CREATE SEQUENCE "ai_model_seq" ALTER SEQUENCE "ai_model_seq" OWNED BY "ai_model"."id";

CREATE SEQUENCE "ai_music_seq" ALTER SEQUENCE "ai_music_seq" OWNED BY "ai_music"."id";

CREATE SEQUENCE "ai_tool_seq" ALTER SEQUENCE "ai_tool_seq" OWNED BY "ai_tool"."id";

CREATE SEQUENCE "ai_workflow_seq" ALTER SEQUENCE "ai_workflow_seq" OWNED BY "ai_workflow"."id";

CREATE SEQUENCE "ai_write_seq" ALTER SEQUENCE "ai_write_seq" OWNED BY "ai_write"."id";

CREATE SEQUENCE "report_go_view_project_seq" ALTER SEQUENCE "report_go_view_project_seq" OWNED BY "report_go_view_project"."id";

ALTER TABLE "flw_channel_definition" ADD CONSTRAINT "FLW_CHANNEL_DEFINITION_pkey" PRIMARY KEY (id_);

ALTER TABLE "flw_event_definition" ADD CONSTRAINT "FLW_EVENT_DEFINITION_pkey" PRIMARY KEY (id_);

ALTER TABLE "flw_event_deployment" ADD CONSTRAINT "FLW_EVENT_DEPLOYMENT_pkey" PRIMARY KEY (id_);

ALTER TABLE "flw_event_resource" ADD CONSTRAINT "FLW_EVENT_RESOURCE_pkey" PRIMARY KEY (id_);

ALTER TABLE "act_evt_log" ADD CONSTRAINT act_evt_log_pkey PRIMARY KEY (log_nr_);

ALTER TABLE "act_ge_bytearray" ADD CONSTRAINT act_ge_bytearray_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ge_property" ADD CONSTRAINT act_ge_property_pkey PRIMARY KEY (name_);

ALTER TABLE "act_hi_actinst" ADD CONSTRAINT act_hi_actinst_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_attachment" ADD CONSTRAINT act_hi_attachment_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_comment" ADD CONSTRAINT act_hi_comment_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_detail" ADD CONSTRAINT act_hi_detail_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_entitylink" ADD CONSTRAINT act_hi_entitylink_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_identitylink" ADD CONSTRAINT act_hi_identitylink_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_procinst" ADD CONSTRAINT act_hi_procinst_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_procinst" ADD CONSTRAINT act_hi_procinst_proc_inst_id__key UNIQUE (proc_inst_id_);

ALTER TABLE "act_hi_taskinst" ADD CONSTRAINT act_hi_taskinst_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_tsk_log" ADD CONSTRAINT act_hi_tsk_log_pkey PRIMARY KEY (id_);

ALTER TABLE "act_hi_varinst" ADD CONSTRAINT act_hi_varinst_pkey PRIMARY KEY (id_);

ALTER TABLE "act_id_bytearray" ADD CONSTRAINT act_id_bytearray_pkey PRIMARY KEY (id_);

ALTER TABLE "act_id_group" ADD CONSTRAINT act_id_group_pkey PRIMARY KEY (id_);

ALTER TABLE "act_id_info" ADD CONSTRAINT act_id_info_pkey PRIMARY KEY (id_);

ALTER TABLE "act_id_membership" ADD CONSTRAINT act_id_membership_pkey PRIMARY KEY (user_id_, group_id_);

ALTER TABLE "act_id_priv_mapping" ADD CONSTRAINT act_id_priv_mapping_pkey PRIMARY KEY (id_);

ALTER TABLE "act_id_priv" ADD CONSTRAINT act_id_priv_pkey PRIMARY KEY (id_);

ALTER TABLE "act_id_property" ADD CONSTRAINT act_id_property_pkey PRIMARY KEY (name_);

ALTER TABLE "act_id_token" ADD CONSTRAINT act_id_token_pkey PRIMARY KEY (id_);

ALTER TABLE "act_id_user" ADD CONSTRAINT act_id_user_pkey PRIMARY KEY (id_);

ALTER TABLE "act_procdef_info" ADD CONSTRAINT act_procdef_info_pkey PRIMARY KEY (id_);

ALTER TABLE "act_re_deployment" ADD CONSTRAINT act_re_deployment_pkey PRIMARY KEY (id_);

ALTER TABLE "act_re_model" ADD CONSTRAINT act_re_model_pkey PRIMARY KEY (id_);

ALTER TABLE "act_re_procdef" ADD CONSTRAINT act_re_procdef_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_actinst" ADD CONSTRAINT act_ru_actinst_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_deadletter_job" ADD CONSTRAINT act_ru_deadletter_job_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_entitylink" ADD CONSTRAINT act_ru_entitylink_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_event_subscr" ADD CONSTRAINT act_ru_event_subscr_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_execution" ADD CONSTRAINT act_ru_execution_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_external_job" ADD CONSTRAINT act_ru_external_job_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_history_job" ADD CONSTRAINT act_ru_history_job_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_identitylink" ADD CONSTRAINT act_ru_identitylink_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_job" ADD CONSTRAINT act_ru_job_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_suspended_job" ADD CONSTRAINT act_ru_suspended_job_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_task" ADD CONSTRAINT act_ru_task_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_timer_job" ADD CONSTRAINT act_ru_timer_job_pkey PRIMARY KEY (id_);

ALTER TABLE "act_ru_variable" ADD CONSTRAINT act_ru_variable_pkey PRIMARY KEY (id_);

ALTER TABLE "act_procdef_info" ADD CONSTRAINT act_uniq_info_procdef UNIQUE (proc_def_id_);

ALTER TABLE "act_id_priv" ADD CONSTRAINT act_uniq_priv_name UNIQUE (name_);

ALTER TABLE "act_re_procdef" ADD CONSTRAINT act_uniq_procdef UNIQUE (key_, version_, derived_version_, tenant_id_);

ALTER TABLE "flw_ru_batch_part" ADD CONSTRAINT flw_ru_batch_part_pkey PRIMARY KEY (id_);

ALTER TABLE "flw_ru_batch" ADD CONSTRAINT flw_ru_batch_pkey PRIMARY KEY (id_);

ALTER TABLE "infra_api_access_log" ADD CONSTRAINT pk_infra_api_access_log PRIMARY KEY (id);

ALTER TABLE "infra_api_error_log" ADD CONSTRAINT pk_infra_api_error_log PRIMARY KEY (id);

ALTER TABLE "infra_codegen_column" ADD CONSTRAINT pk_infra_codegen_column PRIMARY KEY (id);

ALTER TABLE "infra_codegen_table" ADD CONSTRAINT pk_infra_codegen_table PRIMARY KEY (id);

ALTER TABLE "infra_config" ADD CONSTRAINT pk_infra_config PRIMARY KEY (id);

ALTER TABLE "infra_data_source_config" ADD CONSTRAINT pk_infra_data_source_config PRIMARY KEY (id);

ALTER TABLE "infra_file" ADD CONSTRAINT pk_infra_file PRIMARY KEY (id);

ALTER TABLE "infra_file_config" ADD CONSTRAINT pk_infra_file_config PRIMARY KEY (id);

ALTER TABLE "infra_file_content" ADD CONSTRAINT pk_infra_file_content PRIMARY KEY (id);

ALTER TABLE "infra_job" ADD CONSTRAINT pk_infra_job PRIMARY KEY (id);

ALTER TABLE "infra_job_log" ADD CONSTRAINT pk_infra_job_log PRIMARY KEY (id);

ALTER TABLE "system_dept" ADD CONSTRAINT pk_system_dept PRIMARY KEY (id);

ALTER TABLE "system_dict_data" ADD CONSTRAINT pk_system_dict_data PRIMARY KEY (id);

ALTER TABLE "system_dict_type" ADD CONSTRAINT pk_system_dict_type PRIMARY KEY (id);

ALTER TABLE "system_login_log" ADD CONSTRAINT pk_system_login_log PRIMARY KEY (id);

ALTER TABLE "system_mail_account" ADD CONSTRAINT pk_system_mail_account PRIMARY KEY (id);

ALTER TABLE "system_mail_log" ADD CONSTRAINT pk_system_mail_log PRIMARY KEY (id);

ALTER TABLE "system_mail_template" ADD CONSTRAINT pk_system_mail_template PRIMARY KEY (id);

ALTER TABLE "system_menu" ADD CONSTRAINT pk_system_menu PRIMARY KEY (id);

ALTER TABLE "system_notice" ADD CONSTRAINT pk_system_notice PRIMARY KEY (id);

ALTER TABLE "system_notify_message" ADD CONSTRAINT pk_system_notify_message PRIMARY KEY (id);

ALTER TABLE "system_notify_template" ADD CONSTRAINT pk_system_notify_template PRIMARY KEY (id);

ALTER TABLE "system_oauth2_access_token" ADD CONSTRAINT pk_system_oauth2_access_token PRIMARY KEY (id);

ALTER TABLE "system_oauth2_approve" ADD CONSTRAINT pk_system_oauth2_approve PRIMARY KEY (id);

ALTER TABLE "system_oauth2_client" ADD CONSTRAINT pk_system_oauth2_client PRIMARY KEY (id);

ALTER TABLE "system_oauth2_code" ADD CONSTRAINT pk_system_oauth2_code PRIMARY KEY (id);

ALTER TABLE "system_oauth2_refresh_token" ADD CONSTRAINT pk_system_oauth2_refresh_token PRIMARY KEY (id);

ALTER TABLE "system_operate_log" ADD CONSTRAINT pk_system_operate_log PRIMARY KEY (id);

ALTER TABLE "system_post" ADD CONSTRAINT pk_system_post PRIMARY KEY (id);

ALTER TABLE "system_role" ADD CONSTRAINT pk_system_role PRIMARY KEY (id);

ALTER TABLE "system_role_menu" ADD CONSTRAINT pk_system_role_menu PRIMARY KEY (id);

ALTER TABLE "system_sms_channel" ADD CONSTRAINT pk_system_sms_channel PRIMARY KEY (id);

ALTER TABLE "system_sms_code" ADD CONSTRAINT pk_system_sms_code PRIMARY KEY (id);

ALTER TABLE "system_sms_log" ADD CONSTRAINT pk_system_sms_log PRIMARY KEY (id);

ALTER TABLE "system_sms_template" ADD CONSTRAINT pk_system_sms_template PRIMARY KEY (id);

ALTER TABLE "system_social_client" ADD CONSTRAINT pk_system_social_client PRIMARY KEY (id);

ALTER TABLE "system_social_user" ADD CONSTRAINT pk_system_social_user PRIMARY KEY (id);

ALTER TABLE "system_social_user_bind" ADD CONSTRAINT pk_system_social_user_bind PRIMARY KEY (id);

ALTER TABLE "system_tenant" ADD CONSTRAINT pk_system_tenant PRIMARY KEY (id);

ALTER TABLE "system_tenant_package" ADD CONSTRAINT pk_system_tenant_package PRIMARY KEY (id);

ALTER TABLE "system_user_post" ADD CONSTRAINT pk_system_user_post PRIMARY KEY (id);

ALTER TABLE "system_user_role" ADD CONSTRAINT pk_system_user_role PRIMARY KEY (id);

ALTER TABLE "system_users" ADD CONSTRAINT pk_system_users PRIMARY KEY (id);

ALTER TABLE "act_ru_identitylink" ADD CONSTRAINT act_fk_athrz_procedef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ge_bytearray" ADD CONSTRAINT act_fk_bytearr_depl FOREIGN KEY (deployment_id_) REFERENCES act_re_deployment(id_);

ALTER TABLE "act_ru_deadletter_job" ADD CONSTRAINT act_fk_deadletter_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_deadletter_job" ADD CONSTRAINT act_fk_deadletter_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_deadletter_job" ADD CONSTRAINT act_fk_deadletter_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_deadletter_job" ADD CONSTRAINT act_fk_deadletter_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ru_deadletter_job" ADD CONSTRAINT act_fk_deadletter_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_event_subscr" ADD CONSTRAINT act_fk_event_exec FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_execution" ADD CONSTRAINT act_fk_exe_parent FOREIGN KEY (parent_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_execution" ADD CONSTRAINT act_fk_exe_procdef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ru_execution" ADD CONSTRAINT act_fk_exe_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_execution" ADD CONSTRAINT act_fk_exe_super FOREIGN KEY (super_exec_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_external_job" ADD CONSTRAINT act_fk_external_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_external_job" ADD CONSTRAINT act_fk_external_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_identitylink" ADD CONSTRAINT act_fk_idl_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_procdef_info" ADD CONSTRAINT act_fk_info_json_ba FOREIGN KEY (info_json_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_procdef_info" ADD CONSTRAINT act_fk_info_procdef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ru_job" ADD CONSTRAINT act_fk_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_job" ADD CONSTRAINT act_fk_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_job" ADD CONSTRAINT act_fk_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_job" ADD CONSTRAINT act_fk_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ru_job" ADD CONSTRAINT act_fk_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_id_membership" ADD CONSTRAINT act_fk_memb_group FOREIGN KEY (group_id_) REFERENCES act_id_group(id_);

ALTER TABLE "act_id_membership" ADD CONSTRAINT act_fk_memb_user FOREIGN KEY (user_id_) REFERENCES act_id_user(id_);

ALTER TABLE "act_re_model" ADD CONSTRAINT act_fk_model_deployment FOREIGN KEY (deployment_id_) REFERENCES act_re_deployment(id_);

ALTER TABLE "act_re_model" ADD CONSTRAINT act_fk_model_source FOREIGN KEY (editor_source_value_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_re_model" ADD CONSTRAINT act_fk_model_source_extra FOREIGN KEY (editor_source_extra_value_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_id_priv_mapping" ADD CONSTRAINT act_fk_priv_mapping FOREIGN KEY (priv_id_) REFERENCES act_id_priv(id_);

ALTER TABLE "act_ru_suspended_job" ADD CONSTRAINT act_fk_suspended_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_suspended_job" ADD CONSTRAINT act_fk_suspended_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_suspended_job" ADD CONSTRAINT act_fk_suspended_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_suspended_job" ADD CONSTRAINT act_fk_suspended_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ru_suspended_job" ADD CONSTRAINT act_fk_suspended_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_task" ADD CONSTRAINT act_fk_task_exe FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_task" ADD CONSTRAINT act_fk_task_procdef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ru_task" ADD CONSTRAINT act_fk_task_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_timer_job" ADD CONSTRAINT act_fk_timer_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_timer_job" ADD CONSTRAINT act_fk_timer_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_timer_job" ADD CONSTRAINT act_fk_timer_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_timer_job" ADD CONSTRAINT act_fk_timer_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE "act_ru_timer_job" ADD CONSTRAINT act_fk_timer_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_identitylink" ADD CONSTRAINT act_fk_tskass_task FOREIGN KEY (task_id_) REFERENCES act_ru_task(id_);

ALTER TABLE "act_ru_variable" ADD CONSTRAINT act_fk_var_bytearray FOREIGN KEY (bytearray_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE "act_ru_variable" ADD CONSTRAINT act_fk_var_exe FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "act_ru_variable" ADD CONSTRAINT act_fk_var_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE "flw_ru_batch_part" ADD CONSTRAINT flw_fk_batch_part_parent FOREIGN KEY (batch_id_) REFERENCES flw_ru_batch(id_);

ALTER TABLE "flw_event_resource" ADD CONSTRAINT flw_fk_event_rsrc_dpl FOREIGN KEY (deployment_id_) REFERENCES flw_event_deployment(id_);

CREATE INDEX "act_idx_act_hi_tsk_log_task" ON "act_hi_tsk_log" USING btree (task_id_);

CREATE INDEX "act_idx_athrz_procedef" ON "act_ru_identitylink" USING btree (proc_def_id_);

CREATE INDEX "act_idx_bytear_depl" ON "act_ge_bytearray" USING btree (deployment_id_);

CREATE UNIQUE INDEX "act_idx_channel_def_uniq" ON "flw_channel_definition" USING btree (key_, version_, tenant_id_);

CREATE INDEX "act_idx_deadletter_job_correlation_id" ON "act_ru_deadletter_job" USING btree (correlation_id_);

CREATE INDEX "act_idx_deadletter_job_custom_values_id" ON "act_ru_deadletter_job" USING btree (custom_values_id_);

CREATE INDEX "act_idx_deadletter_job_exception_stack_id" ON "act_ru_deadletter_job" USING btree (exception_stack_id_);

CREATE INDEX "act_idx_deadletter_job_execution_id" ON "act_ru_deadletter_job" USING btree (execution_id_);

CREATE INDEX "act_idx_deadletter_job_proc_def_id" ON "act_ru_deadletter_job" USING btree (proc_def_id_);

CREATE INDEX "act_idx_deadletter_job_process_instance_id" ON "act_ru_deadletter_job" USING btree (process_instance_id_);

CREATE INDEX "act_idx_djob_scope" ON "act_ru_deadletter_job" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_djob_scope_def" ON "act_ru_deadletter_job" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_djob_sub_scope" ON "act_ru_deadletter_job" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_ejob_scope" ON "act_ru_external_job" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_ejob_scope_def" ON "act_ru_external_job" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_ejob_sub_scope" ON "act_ru_external_job" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_ent_lnk_ref_scope" ON "act_ru_entitylink" USING btree (ref_scope_id_, ref_scope_type_, link_type_);

CREATE INDEX "act_idx_ent_lnk_root_scope" ON "act_ru_entitylink" USING btree (root_scope_id_, root_scope_type_, link_type_);

CREATE INDEX "act_idx_ent_lnk_scope" ON "act_ru_entitylink" USING btree (scope_id_, scope_type_, link_type_);

CREATE INDEX "act_idx_ent_lnk_scope_def" ON "act_ru_entitylink" USING btree (scope_definition_id_, scope_type_, link_type_);

CREATE UNIQUE INDEX "act_idx_event_def_uniq" ON "flw_event_definition" USING btree (key_, version_, tenant_id_);

CREATE INDEX "act_idx_event_subscr" ON "act_ru_event_subscr" USING btree (execution_id_);

CREATE INDEX "act_idx_event_subscr_config_" ON "act_ru_event_subscr" USING btree (configuration_);

CREATE INDEX "act_idx_event_subscr_proc_id" ON "act_ru_event_subscr" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_event_subscr_scoperef_" ON "act_ru_event_subscr" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_exe_parent" ON "act_ru_execution" USING btree (parent_id_);

CREATE INDEX "act_idx_exe_procdef" ON "act_ru_execution" USING btree (proc_def_id_);

CREATE INDEX "act_idx_exe_procinst" ON "act_ru_execution" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_exe_root" ON "act_ru_execution" USING btree (root_proc_inst_id_);

CREATE INDEX "act_idx_exe_super" ON "act_ru_execution" USING btree (super_exec_);

CREATE INDEX "act_idx_exec_buskey" ON "act_ru_execution" USING btree (business_key_);

CREATE INDEX "act_idx_exec_ref_id_" ON "act_ru_execution" USING btree (reference_id_);

CREATE INDEX "act_idx_external_job_correlation_id" ON "act_ru_external_job" USING btree (correlation_id_);

CREATE INDEX "act_idx_external_job_custom_values_id" ON "act_ru_external_job" USING btree (custom_values_id_);

CREATE INDEX "act_idx_external_job_exception_stack_id" ON "act_ru_external_job" USING btree (exception_stack_id_);

CREATE INDEX "act_idx_hi_act_inst_end" ON "act_hi_actinst" USING btree (end_time_);

CREATE INDEX "act_idx_hi_act_inst_exec" ON "act_hi_actinst" USING btree (execution_id_, act_id_);

CREATE INDEX "act_idx_hi_act_inst_procinst" ON "act_hi_actinst" USING btree (proc_inst_id_, act_id_);

CREATE INDEX "act_idx_hi_act_inst_start" ON "act_hi_actinst" USING btree (start_time_);

CREATE INDEX "act_idx_hi_detail_act_inst" ON "act_hi_detail" USING btree (act_inst_id_);

CREATE INDEX "act_idx_hi_detail_name" ON "act_hi_detail" USING btree (name_);

CREATE INDEX "act_idx_hi_detail_proc_inst" ON "act_hi_detail" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_hi_detail_task_id" ON "act_hi_detail" USING btree (task_id_);

CREATE INDEX "act_idx_hi_detail_time" ON "act_hi_detail" USING btree (time_);

CREATE INDEX "act_idx_hi_ent_lnk_ref_scope" ON "act_hi_entitylink" USING btree (ref_scope_id_, ref_scope_type_, link_type_);

CREATE INDEX "act_idx_hi_ent_lnk_root_scope" ON "act_hi_entitylink" USING btree (root_scope_id_, root_scope_type_, link_type_);

CREATE INDEX "act_idx_hi_ent_lnk_scope" ON "act_hi_entitylink" USING btree (scope_id_, scope_type_, link_type_);

CREATE INDEX "act_idx_hi_ent_lnk_scope_def" ON "act_hi_entitylink" USING btree (scope_definition_id_, scope_type_, link_type_);

CREATE INDEX "act_idx_hi_ident_lnk_procinst" ON "act_hi_identitylink" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_hi_ident_lnk_scope" ON "act_hi_identitylink" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_hi_ident_lnk_scope_def" ON "act_hi_identitylink" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_hi_ident_lnk_sub_scope" ON "act_hi_identitylink" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_hi_ident_lnk_task" ON "act_hi_identitylink" USING btree (task_id_);

CREATE INDEX "act_idx_hi_ident_lnk_user" ON "act_hi_identitylink" USING btree (user_id_);

CREATE INDEX "act_idx_hi_pro_i_buskey" ON "act_hi_procinst" USING btree (business_key_);

CREATE INDEX "act_idx_hi_pro_inst_end" ON "act_hi_procinst" USING btree (end_time_);

CREATE INDEX "act_idx_hi_pro_super_procinst" ON "act_hi_procinst" USING btree (super_process_instance_id_);

CREATE INDEX "act_idx_hi_procvar_exe" ON "act_hi_varinst" USING btree (execution_id_);

CREATE INDEX "act_idx_hi_procvar_name_type" ON "act_hi_varinst" USING btree (name_, var_type_);

CREATE INDEX "act_idx_hi_procvar_proc_inst" ON "act_hi_varinst" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_hi_procvar_task_id" ON "act_hi_varinst" USING btree (task_id_);

CREATE INDEX "act_idx_hi_task_inst_procinst" ON "act_hi_taskinst" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_hi_task_scope" ON "act_hi_taskinst" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_hi_task_scope_def" ON "act_hi_taskinst" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_hi_task_sub_scope" ON "act_hi_taskinst" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_hi_var_scope_id_type" ON "act_hi_varinst" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_hi_var_sub_id_type" ON "act_hi_varinst" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_ident_lnk_group" ON "act_ru_identitylink" USING btree (group_id_);

CREATE INDEX "act_idx_ident_lnk_scope" ON "act_ru_identitylink" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_ident_lnk_scope_def" ON "act_ru_identitylink" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_ident_lnk_sub_scope" ON "act_ru_identitylink" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_ident_lnk_user" ON "act_ru_identitylink" USING btree (user_id_);

CREATE INDEX "act_idx_idl_procinst" ON "act_ru_identitylink" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_job_correlation_id" ON "act_ru_job" USING btree (correlation_id_);

CREATE INDEX "act_idx_job_custom_values_id" ON "act_ru_job" USING btree (custom_values_id_);

CREATE INDEX "act_idx_job_exception_stack_id" ON "act_ru_job" USING btree (exception_stack_id_);

CREATE INDEX "act_idx_job_execution_id" ON "act_ru_job" USING btree (execution_id_);

CREATE INDEX "act_idx_job_proc_def_id" ON "act_ru_job" USING btree (proc_def_id_);

CREATE INDEX "act_idx_job_process_instance_id" ON "act_ru_job" USING btree (process_instance_id_);

CREATE INDEX "act_idx_job_scope" ON "act_ru_job" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_job_scope_def" ON "act_ru_job" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_job_sub_scope" ON "act_ru_job" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_memb_group" ON "act_id_membership" USING btree (group_id_);

CREATE INDEX "act_idx_memb_user" ON "act_id_membership" USING btree (user_id_);

CREATE INDEX "act_idx_model_deployment" ON "act_re_model" USING btree (deployment_id_);

CREATE INDEX "act_idx_model_source" ON "act_re_model" USING btree (editor_source_value_id_);

CREATE INDEX "act_idx_model_source_extra" ON "act_re_model" USING btree (editor_source_extra_value_id_);

CREATE INDEX "act_idx_priv_group" ON "act_id_priv_mapping" USING btree (group_id_);

CREATE INDEX "act_idx_priv_mapping" ON "act_id_priv_mapping" USING btree (priv_id_);

CREATE INDEX "act_idx_priv_user" ON "act_id_priv_mapping" USING btree (user_id_);

CREATE INDEX "act_idx_procdef_info_json" ON "act_procdef_info" USING btree (info_json_id_);

CREATE INDEX "act_idx_procdef_info_proc" ON "act_procdef_info" USING btree (proc_def_id_);

CREATE INDEX "act_idx_ru_acti_end" ON "act_ru_actinst" USING btree (end_time_);

CREATE INDEX "act_idx_ru_acti_exec" ON "act_ru_actinst" USING btree (execution_id_);

CREATE INDEX "act_idx_ru_acti_exec_act" ON "act_ru_actinst" USING btree (execution_id_, act_id_);

CREATE INDEX "act_idx_ru_acti_proc" ON "act_ru_actinst" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_ru_acti_proc_act" ON "act_ru_actinst" USING btree (proc_inst_id_, act_id_);

CREATE INDEX "act_idx_ru_acti_start" ON "act_ru_actinst" USING btree (start_time_);

CREATE INDEX "act_idx_ru_acti_task" ON "act_ru_actinst" USING btree (task_id_);

CREATE INDEX "act_idx_ru_var_scope_id_type" ON "act_ru_variable" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_ru_var_sub_id_type" ON "act_ru_variable" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_sjob_scope" ON "act_ru_suspended_job" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_sjob_scope_def" ON "act_ru_suspended_job" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_sjob_sub_scope" ON "act_ru_suspended_job" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_suspended_job_correlation_id" ON "act_ru_suspended_job" USING btree (correlation_id_);

CREATE INDEX "act_idx_suspended_job_custom_values_id" ON "act_ru_suspended_job" USING btree (custom_values_id_);

CREATE INDEX "act_idx_suspended_job_exception_stack_id" ON "act_ru_suspended_job" USING btree (exception_stack_id_);

CREATE INDEX "act_idx_suspended_job_execution_id" ON "act_ru_suspended_job" USING btree (execution_id_);

CREATE INDEX "act_idx_suspended_job_proc_def_id" ON "act_ru_suspended_job" USING btree (proc_def_id_);

CREATE INDEX "act_idx_suspended_job_process_instance_id" ON "act_ru_suspended_job" USING btree (process_instance_id_);

CREATE INDEX "act_idx_task_create" ON "act_ru_task" USING btree (create_time_);

CREATE INDEX "act_idx_task_exec" ON "act_ru_task" USING btree (execution_id_);

CREATE INDEX "act_idx_task_procdef" ON "act_ru_task" USING btree (proc_def_id_);

CREATE INDEX "act_idx_task_procinst" ON "act_ru_task" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_task_scope" ON "act_ru_task" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_task_scope_def" ON "act_ru_task" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_task_sub_scope" ON "act_ru_task" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_timer_job_correlation_id" ON "act_ru_timer_job" USING btree (correlation_id_);

CREATE INDEX "act_idx_timer_job_custom_values_id" ON "act_ru_timer_job" USING btree (custom_values_id_);

CREATE INDEX "act_idx_timer_job_duedate" ON "act_ru_timer_job" USING btree (duedate_);

CREATE INDEX "act_idx_timer_job_exception_stack_id" ON "act_ru_timer_job" USING btree (exception_stack_id_);

CREATE INDEX "act_idx_timer_job_execution_id" ON "act_ru_timer_job" USING btree (execution_id_);

CREATE INDEX "act_idx_timer_job_proc_def_id" ON "act_ru_timer_job" USING btree (proc_def_id_);

CREATE INDEX "act_idx_timer_job_process_instance_id" ON "act_ru_timer_job" USING btree (process_instance_id_);

CREATE INDEX "act_idx_tjob_scope" ON "act_ru_timer_job" USING btree (scope_id_, scope_type_);

CREATE INDEX "act_idx_tjob_scope_def" ON "act_ru_timer_job" USING btree (scope_definition_id_, scope_type_);

CREATE INDEX "act_idx_tjob_sub_scope" ON "act_ru_timer_job" USING btree (sub_scope_id_, scope_type_);

CREATE INDEX "act_idx_tskass_task" ON "act_ru_identitylink" USING btree (task_id_);

CREATE INDEX "act_idx_var_bytearray" ON "act_ru_variable" USING btree (bytearray_id_);

CREATE INDEX "act_idx_var_exe" ON "act_ru_variable" USING btree (execution_id_);

CREATE INDEX "act_idx_var_procinst" ON "act_ru_variable" USING btree (proc_inst_id_);

CREATE INDEX "act_idx_variable_task_id" ON "act_ru_variable" USING btree (task_id_);

CREATE INDEX "flw_idx_batch_part" ON "flw_ru_batch_part" USING btree (batch_id_);

CREATE INDEX "flw_idx_event_rsrc_dpl" ON "flw_event_resource" USING btree (deployment_id_);

CREATE INDEX "idx_infra_api_access_log_01" ON "infra_api_access_log" USING btree (create_time);

CREATE INDEX "idx_infra_api_error_log_01" ON "infra_api_error_log" USING btree (create_time);

CREATE INDEX "idx_infra_codegen_column_01" ON "infra_codegen_column" USING btree (table_id);

CREATE INDEX "idx_infra_config_01" ON "infra_config" USING btree (config_key);

CREATE INDEX "idx_infra_file_content_01" ON "infra_file_content" USING btree (config_id, path);

CREATE INDEX "idx_infra_job_log_01" ON "infra_job_log" USING btree (job_id);

CREATE INDEX "idx_infra_job_log_02" ON "infra_job_log" USING btree (create_time);

CREATE INDEX "idx_system_login_log_01" ON "system_login_log" USING btree (username);

CREATE INDEX "idx_system_login_log_02" ON "system_login_log" USING btree (create_time);

CREATE INDEX "idx_system_notify_message_01" ON "system_notify_message" USING btree (user_id, user_type, read_status);

CREATE INDEX "idx_system_oauth2_access_token_01" ON "system_oauth2_access_token" USING btree (access_token);

CREATE INDEX "idx_system_oauth2_access_token_02" ON "system_oauth2_access_token" USING btree (refresh_token);

CREATE INDEX "idx_system_oauth2_approve_01" ON "system_oauth2_approve" USING btree (user_id, user_type, client_id);

CREATE INDEX "idx_system_oauth2_client_01" ON "system_oauth2_client" USING btree (client_id);

CREATE INDEX "idx_system_oauth2_code_01" ON "system_oauth2_code" USING btree (code);

CREATE INDEX "idx_system_oauth2_refresh_token_01" ON "system_oauth2_refresh_token" USING btree (refresh_token);

CREATE INDEX "idx_system_operate_log_01" ON "system_operate_log" USING btree (user_id);

CREATE INDEX "idx_system_operate_log_02" ON "system_operate_log" USING btree (create_time);

CREATE INDEX "idx_system_role_menu_01" ON "system_role_menu" USING btree (role_id);

CREATE INDEX "idx_system_sms_code_01" ON "system_sms_code" USING btree (mobile);

CREATE INDEX "idx_system_social_user_01" ON "system_social_user" USING btree (type, openid);

CREATE INDEX "idx_system_social_user_02" ON "system_social_user" USING btree (type, code, state);

CREATE INDEX "idx_system_social_user_bind_01" ON "system_social_user_bind" USING btree (user_type, social_user_id);

CREATE INDEX "idx_system_user_role_01" ON "system_user_role" USING btree (user_id);

CREATE INDEX "idx_system_users_01" ON "system_users" USING btree (username);

CREATE INDEX "idx_system_users_02" ON "system_users" USING btree (mobile);

CREATE INDEX "idx_system_users_03" ON "system_users" USING btree (email);

CREATE INDEX "idx_system_users_04" ON "system_users" USING btree (dept_id);

-- ---------- 字段/表注释（按需执行，不影响结构） ----------
-- COMMENT ON TABLE dual IS '数据库连接的表';
-- COMMENT ON TABLE infra_api_access_log IS 'API 访问日志表';
-- COMMENT ON COLUMN infra_api_access_log.id IS '日志主键';
-- COMMENT ON COLUMN infra_api_access_log.trace_id IS '链路追踪编号';
-- COMMENT ON COLUMN infra_api_access_log.user_id IS '用户编号';
-- COMMENT ON COLUMN infra_api_access_log.user_type IS '用户类型';
-- COMMENT ON COLUMN infra_api_access_log.application_name IS '应用名';
-- COMMENT ON COLUMN infra_api_access_log.request_method IS '请求方法名';
-- COMMENT ON COLUMN infra_api_access_log.request_url IS '请求地址';
-- COMMENT ON COLUMN infra_api_access_log.request_params IS '请求参数';
-- COMMENT ON COLUMN infra_api_access_log.response_body IS '响应结果';
-- COMMENT ON COLUMN infra_api_access_log.user_ip IS '用户 IP';
-- COMMENT ON COLUMN infra_api_access_log.user_agent IS '浏览器 UA';
-- COMMENT ON COLUMN infra_api_access_log.operate_module IS '操作模块';
-- COMMENT ON COLUMN infra_api_access_log.operate_name IS '操作名';
-- COMMENT ON COLUMN infra_api_access_log.operate_type IS '操作分类';
-- COMMENT ON COLUMN infra_api_access_log.begin_time IS '开始请求时间';
-- COMMENT ON COLUMN infra_api_access_log.end_time IS '结束请求时间';
-- COMMENT ON COLUMN infra_api_access_log.duration IS '执行时长';
-- COMMENT ON COLUMN infra_api_access_log.result_code IS '结果码';
-- COMMENT ON COLUMN infra_api_access_log.result_msg IS '结果提示';
-- COMMENT ON COLUMN infra_api_access_log.creator IS '创建者';
-- COMMENT ON COLUMN infra_api_access_log.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_api_access_log.updater IS '更新者';
-- COMMENT ON COLUMN infra_api_access_log.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_api_access_log.deleted IS '是否删除';
-- COMMENT ON COLUMN infra_api_access_log.tenant_id IS '租户编号';
-- COMMENT ON TABLE infra_api_error_log IS '系统异常日志';
-- COMMENT ON COLUMN infra_api_error_log.id IS '编号';
-- COMMENT ON COLUMN infra_api_error_log.trace_id IS '链路追踪编号';
-- COMMENT ON COLUMN infra_api_error_log.user_id IS '用户编号';
-- COMMENT ON COLUMN infra_api_error_log.user_type IS '用户类型';
-- COMMENT ON COLUMN infra_api_error_log.application_name IS '应用名';
-- COMMENT ON COLUMN infra_api_error_log.request_method IS '请求方法名';
-- COMMENT ON COLUMN infra_api_error_log.request_url IS '请求地址';
-- COMMENT ON COLUMN infra_api_error_log.request_params IS '请求参数';
-- COMMENT ON COLUMN infra_api_error_log.user_ip IS '用户 IP';
-- COMMENT ON COLUMN infra_api_error_log.user_agent IS '浏览器 UA';
-- COMMENT ON COLUMN infra_api_error_log.exception_time IS '异常发生时间';
-- COMMENT ON COLUMN infra_api_error_log.exception_name IS '异常名';
-- COMMENT ON COLUMN infra_api_error_log.exception_message IS '异常导致的消息';
-- COMMENT ON COLUMN infra_api_error_log.exception_root_cause_message IS '异常导致的根消息';
-- COMMENT ON COLUMN infra_api_error_log.exception_stack_trace IS '异常的栈轨迹';
-- COMMENT ON COLUMN infra_api_error_log.exception_class_name IS '异常发生的类全名';
-- COMMENT ON COLUMN infra_api_error_log.exception_file_name IS '异常发生的类文件';
-- COMMENT ON COLUMN infra_api_error_log.exception_method_name IS '异常发生的方法名';
-- COMMENT ON COLUMN infra_api_error_log.exception_line_number IS '异常发生的方法所在行';
-- COMMENT ON COLUMN infra_api_error_log.process_status IS '处理状态';
-- COMMENT ON COLUMN infra_api_error_log.process_time IS '处理时间';
-- COMMENT ON COLUMN infra_api_error_log.process_user_id IS '处理用户编号';
-- COMMENT ON COLUMN infra_api_error_log.creator IS '创建者';
-- COMMENT ON COLUMN infra_api_error_log.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_api_error_log.updater IS '更新者';
-- COMMENT ON COLUMN infra_api_error_log.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_api_error_log.deleted IS '是否删除';
-- COMMENT ON COLUMN infra_api_error_log.tenant_id IS '租户编号';
-- COMMENT ON TABLE infra_codegen_column IS '代码生成表字段定义';
-- COMMENT ON COLUMN infra_codegen_column.id IS '编号';
-- COMMENT ON COLUMN infra_codegen_column.table_id IS '表编号';
-- COMMENT ON COLUMN infra_codegen_column.column_name IS '字段名';
-- COMMENT ON COLUMN infra_codegen_column.data_type IS '字段类型';
-- COMMENT ON COLUMN infra_codegen_column.column_comment IS '字段描述';
-- COMMENT ON COLUMN infra_codegen_column.nullable IS '是否允许为空';
-- COMMENT ON COLUMN infra_codegen_column.primary_key IS '是否主键';
-- COMMENT ON COLUMN infra_codegen_column.ordinal_position IS '排序';
-- COMMENT ON COLUMN infra_codegen_column.java_type IS 'Java 属性类型';
-- COMMENT ON COLUMN infra_codegen_column.java_field IS 'Java 属性名';
-- COMMENT ON COLUMN infra_codegen_column.dict_type IS '字典类型';
-- COMMENT ON COLUMN infra_codegen_column.example IS '数据示例';
-- COMMENT ON COLUMN infra_codegen_column.create_operation IS '是否为 Create 创建操作的字段';
-- COMMENT ON COLUMN infra_codegen_column.update_operation IS '是否为 Update 更新操作的字段';
-- COMMENT ON COLUMN infra_codegen_column.list_operation IS '是否为 List 查询操作的字段';
-- COMMENT ON COLUMN infra_codegen_column.list_operation_condition IS 'List 查询操作的条件类型';
-- COMMENT ON COLUMN infra_codegen_column.list_operation_result IS '是否为 List 查询操作的返回字段';
-- COMMENT ON COLUMN infra_codegen_column.html_type IS '显示类型';
-- COMMENT ON COLUMN infra_codegen_column.creator IS '创建者';
-- COMMENT ON COLUMN infra_codegen_column.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_codegen_column.updater IS '更新者';
-- COMMENT ON COLUMN infra_codegen_column.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_codegen_column.deleted IS '是否删除';
-- COMMENT ON TABLE infra_codegen_table IS '代码生成表定义';
-- COMMENT ON COLUMN infra_codegen_table.id IS '编号';
-- COMMENT ON COLUMN infra_codegen_table.data_source_config_id IS '数据源配置的编号';
-- COMMENT ON COLUMN infra_codegen_table.scene IS '生成场景';
-- COMMENT ON COLUMN infra_codegen_table.table_name IS '表名称';
-- COMMENT ON COLUMN infra_codegen_table.table_comment IS '表描述';
-- COMMENT ON COLUMN infra_codegen_table.remark IS '备注';
-- COMMENT ON COLUMN infra_codegen_table.module_name IS '模块名';
-- COMMENT ON COLUMN infra_codegen_table.business_name IS '业务名';
-- COMMENT ON COLUMN infra_codegen_table.class_name IS '类名称';
-- COMMENT ON COLUMN infra_codegen_table.class_comment IS '类描述';
-- COMMENT ON COLUMN infra_codegen_table.author IS '作者';
-- COMMENT ON COLUMN infra_codegen_table.template_type IS '模板类型';
-- COMMENT ON COLUMN infra_codegen_table.front_type IS '前端类型';
-- COMMENT ON COLUMN infra_codegen_table.parent_menu_id IS '父菜单编号';
-- COMMENT ON COLUMN infra_codegen_table.master_table_id IS '主表的编号';
-- COMMENT ON COLUMN infra_codegen_table.sub_join_column_id IS '子表关联主表的字段编号';
-- COMMENT ON COLUMN infra_codegen_table.sub_join_many IS '主表与子表是否一对多';
-- COMMENT ON COLUMN infra_codegen_table.tree_parent_column_id IS '树表的父字段编号';
-- COMMENT ON COLUMN infra_codegen_table.tree_name_column_id IS '树表的名字字段编号';
-- COMMENT ON COLUMN infra_codegen_table.creator IS '创建者';
-- COMMENT ON COLUMN infra_codegen_table.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_codegen_table.updater IS '更新者';
-- COMMENT ON COLUMN infra_codegen_table.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_codegen_table.deleted IS '是否删除';
-- COMMENT ON TABLE infra_config IS '参数配置表';
-- COMMENT ON COLUMN infra_config.id IS '参数主键';
-- COMMENT ON COLUMN infra_config.category IS '参数分组';
-- COMMENT ON COLUMN infra_config.type IS '参数类型';
-- COMMENT ON COLUMN infra_config.name IS '参数名称';
-- COMMENT ON COLUMN infra_config.config_key IS '参数键名';
-- COMMENT ON COLUMN infra_config.value IS '参数键值';
-- COMMENT ON COLUMN infra_config.visible IS '是否可见';
-- COMMENT ON COLUMN infra_config.remark IS '备注';
-- COMMENT ON COLUMN infra_config.creator IS '创建者';
-- COMMENT ON COLUMN infra_config.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_config.updater IS '更新者';
-- COMMENT ON COLUMN infra_config.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_config.deleted IS '是否删除';
-- COMMENT ON TABLE infra_data_source_config IS '数据源配置表';
-- COMMENT ON COLUMN infra_data_source_config.id IS '主键编号';
-- COMMENT ON COLUMN infra_data_source_config.name IS '参数名称';
-- COMMENT ON COLUMN infra_data_source_config.url IS '数据源连接';
-- COMMENT ON COLUMN infra_data_source_config.username IS '用户名';
-- COMMENT ON COLUMN infra_data_source_config.password IS '密码';
-- COMMENT ON COLUMN infra_data_source_config.creator IS '创建者';
-- COMMENT ON COLUMN infra_data_source_config.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_data_source_config.updater IS '更新者';
-- COMMENT ON COLUMN infra_data_source_config.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_data_source_config.deleted IS '是否删除';
-- COMMENT ON TABLE infra_file IS '文件表';
-- COMMENT ON COLUMN infra_file.id IS '文件编号';
-- COMMENT ON COLUMN infra_file.config_id IS '配置编号';
-- COMMENT ON COLUMN infra_file.name IS '文件名';
-- COMMENT ON COLUMN infra_file.path IS '文件路径';
-- COMMENT ON COLUMN infra_file.url IS '文件 URL';
-- COMMENT ON COLUMN infra_file.type IS '文件类型';
-- COMMENT ON COLUMN infra_file.size IS '文件大小';
-- COMMENT ON COLUMN infra_file.creator IS '创建者';
-- COMMENT ON COLUMN infra_file.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_file.updater IS '更新者';
-- COMMENT ON COLUMN infra_file.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_file.deleted IS '是否删除';
-- COMMENT ON TABLE infra_file_config IS '文件配置表';
-- COMMENT ON COLUMN infra_file_config.id IS '编号';
-- COMMENT ON COLUMN infra_file_config.name IS '配置名';
-- COMMENT ON COLUMN infra_file_config.storage IS '存储器';
-- COMMENT ON COLUMN infra_file_config.remark IS '备注';
-- COMMENT ON COLUMN infra_file_config.master IS '是否为主配置';
-- COMMENT ON COLUMN infra_file_config.config IS '存储配置';
-- COMMENT ON COLUMN infra_file_config.creator IS '创建者';
-- COMMENT ON COLUMN infra_file_config.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_file_config.updater IS '更新者';
-- COMMENT ON COLUMN infra_file_config.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_file_config.deleted IS '是否删除';
-- COMMENT ON TABLE infra_file_content IS '文件表';
-- COMMENT ON COLUMN infra_file_content.id IS '编号';
-- COMMENT ON COLUMN infra_file_content.config_id IS '配置编号';
-- COMMENT ON COLUMN infra_file_content.path IS '文件路径';
-- COMMENT ON COLUMN infra_file_content.content IS '文件内容';
-- COMMENT ON COLUMN infra_file_content.creator IS '创建者';
-- COMMENT ON COLUMN infra_file_content.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_file_content.updater IS '更新者';
-- COMMENT ON COLUMN infra_file_content.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_file_content.deleted IS '是否删除';
-- COMMENT ON TABLE infra_job IS '定时任务表';
-- COMMENT ON COLUMN infra_job.id IS '任务编号';
-- COMMENT ON COLUMN infra_job.name IS '任务名称';
-- COMMENT ON COLUMN infra_job.status IS '任务状态';
-- COMMENT ON COLUMN infra_job.handler_name IS '处理器的名字';
-- COMMENT ON COLUMN infra_job.handler_param IS '处理器的参数';
-- COMMENT ON COLUMN infra_job.cron_expression IS 'CRON 表达式';
-- COMMENT ON COLUMN infra_job.retry_count IS '重试次数';
-- COMMENT ON COLUMN infra_job.retry_interval IS '重试间隔';
-- COMMENT ON COLUMN infra_job.monitor_timeout IS '监控超时时间';
-- COMMENT ON COLUMN infra_job.creator IS '创建者';
-- COMMENT ON COLUMN infra_job.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_job.updater IS '更新者';
-- COMMENT ON COLUMN infra_job.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_job.deleted IS '是否删除';
-- COMMENT ON TABLE infra_job_log IS '定时任务日志表';
-- COMMENT ON COLUMN infra_job_log.id IS '日志编号';
-- COMMENT ON COLUMN infra_job_log.job_id IS '任务编号';
-- COMMENT ON COLUMN infra_job_log.handler_name IS '处理器的名字';
-- COMMENT ON COLUMN infra_job_log.handler_param IS '处理器的参数';
-- COMMENT ON COLUMN infra_job_log.execute_index IS '第几次执行';
-- COMMENT ON COLUMN infra_job_log.begin_time IS '开始执行时间';
-- COMMENT ON COLUMN infra_job_log.end_time IS '结束执行时间';
-- COMMENT ON COLUMN infra_job_log.duration IS '执行时长';
-- COMMENT ON COLUMN infra_job_log.status IS '任务状态';
-- COMMENT ON COLUMN infra_job_log.result IS '结果数据';
-- COMMENT ON COLUMN infra_job_log.creator IS '创建者';
-- COMMENT ON COLUMN infra_job_log.create_time IS '创建时间';
-- COMMENT ON COLUMN infra_job_log.updater IS '更新者';
-- COMMENT ON COLUMN infra_job_log.update_time IS '更新时间';
-- COMMENT ON COLUMN infra_job_log.deleted IS '是否删除';
-- COMMENT ON TABLE system_dept IS '部门表';
-- COMMENT ON COLUMN system_dept.id IS '部门id';
-- COMMENT ON COLUMN system_dept.name IS '部门名称';
-- COMMENT ON COLUMN system_dept.parent_id IS '父部门id';
-- COMMENT ON COLUMN system_dept.sort IS '显示顺序';
-- COMMENT ON COLUMN system_dept.leader_user_id IS '负责人';
-- COMMENT ON COLUMN system_dept.phone IS '联系电话';
-- COMMENT ON COLUMN system_dept.email IS '邮箱';
-- COMMENT ON COLUMN system_dept.status IS '部门状态（0正常 1停用）';
-- COMMENT ON COLUMN system_dept.creator IS '创建者';
-- COMMENT ON COLUMN system_dept.create_time IS '创建时间';
-- COMMENT ON COLUMN system_dept.updater IS '更新者';
-- COMMENT ON COLUMN system_dept.update_time IS '更新时间';
-- COMMENT ON COLUMN system_dept.deleted IS '是否删除';
-- COMMENT ON COLUMN system_dept.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_dict_data IS '字典数据表';
-- COMMENT ON COLUMN system_dict_data.id IS '字典编码';
-- COMMENT ON COLUMN system_dict_data.sort IS '字典排序';
-- COMMENT ON COLUMN system_dict_data.label IS '字典标签';
-- COMMENT ON COLUMN system_dict_data.value IS '字典键值';
-- COMMENT ON COLUMN system_dict_data.dict_type IS '字典类型';
-- COMMENT ON COLUMN system_dict_data.status IS '状态（0正常 1停用）';
-- COMMENT ON COLUMN system_dict_data.color_type IS '颜色类型';
-- COMMENT ON COLUMN system_dict_data.css_class IS 'css 样式';
-- COMMENT ON COLUMN system_dict_data.remark IS '备注';
-- COMMENT ON COLUMN system_dict_data.creator IS '创建者';
-- COMMENT ON COLUMN system_dict_data.create_time IS '创建时间';
-- COMMENT ON COLUMN system_dict_data.updater IS '更新者';
-- COMMENT ON COLUMN system_dict_data.update_time IS '更新时间';
-- COMMENT ON COLUMN system_dict_data.deleted IS '是否删除';
-- COMMENT ON TABLE system_dict_type IS '字典类型表';
-- COMMENT ON COLUMN system_dict_type.id IS '字典主键';
-- COMMENT ON COLUMN system_dict_type.name IS '字典名称';
-- COMMENT ON COLUMN system_dict_type.type IS '字典类型';
-- COMMENT ON COLUMN system_dict_type.status IS '状态（0正常 1停用）';
-- COMMENT ON COLUMN system_dict_type.remark IS '备注';
-- COMMENT ON COLUMN system_dict_type.creator IS '创建者';
-- COMMENT ON COLUMN system_dict_type.create_time IS '创建时间';
-- COMMENT ON COLUMN system_dict_type.updater IS '更新者';
-- COMMENT ON COLUMN system_dict_type.update_time IS '更新时间';
-- COMMENT ON COLUMN system_dict_type.deleted IS '是否删除';
-- COMMENT ON COLUMN system_dict_type.deleted_time IS '删除时间';
-- COMMENT ON TABLE system_login_log IS '系统访问记录';
-- COMMENT ON COLUMN system_login_log.id IS '访问ID';
-- COMMENT ON COLUMN system_login_log.log_type IS '日志类型';
-- COMMENT ON COLUMN system_login_log.trace_id IS '链路追踪编号';
-- COMMENT ON COLUMN system_login_log.user_id IS '用户编号';
-- COMMENT ON COLUMN system_login_log.user_type IS '用户类型';
-- COMMENT ON COLUMN system_login_log.username IS '用户账号';
-- COMMENT ON COLUMN system_login_log.result IS '登陆结果';
-- COMMENT ON COLUMN system_login_log.user_ip IS '用户 IP';
-- COMMENT ON COLUMN system_login_log.user_agent IS '浏览器 UA';
-- COMMENT ON COLUMN system_login_log.creator IS '创建者';
-- COMMENT ON COLUMN system_login_log.create_time IS '创建时间';
-- COMMENT ON COLUMN system_login_log.updater IS '更新者';
-- COMMENT ON COLUMN system_login_log.update_time IS '更新时间';
-- COMMENT ON COLUMN system_login_log.deleted IS '是否删除';
-- COMMENT ON COLUMN system_login_log.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_mail_account IS '邮箱账号表';
-- COMMENT ON COLUMN system_mail_account.id IS '主键';
-- COMMENT ON COLUMN system_mail_account.mail IS '邮箱';
-- COMMENT ON COLUMN system_mail_account.username IS '用户名';
-- COMMENT ON COLUMN system_mail_account.password IS '密码';
-- COMMENT ON COLUMN system_mail_account.host IS 'SMTP 服务器域名';
-- COMMENT ON COLUMN system_mail_account.port IS 'SMTP 服务器端口';
-- COMMENT ON COLUMN system_mail_account.ssl_enable IS '是否开启 SSL';
-- COMMENT ON COLUMN system_mail_account.starttls_enable IS '是否开启 STARTTLS';
-- COMMENT ON COLUMN system_mail_account.creator IS '创建者';
-- COMMENT ON COLUMN system_mail_account.create_time IS '创建时间';
-- COMMENT ON COLUMN system_mail_account.updater IS '更新者';
-- COMMENT ON COLUMN system_mail_account.update_time IS '更新时间';
-- COMMENT ON COLUMN system_mail_account.deleted IS '是否删除';
-- COMMENT ON TABLE system_mail_log IS '邮件日志表';
-- COMMENT ON COLUMN system_mail_log.id IS '编号';
-- COMMENT ON COLUMN system_mail_log.user_id IS '用户编号';
-- COMMENT ON COLUMN system_mail_log.user_type IS '用户类型';
-- COMMENT ON COLUMN system_mail_log.to_mails IS '接收邮箱地址';
-- COMMENT ON COLUMN system_mail_log.cc_mails IS '抄送邮箱地址';
-- COMMENT ON COLUMN system_mail_log.bcc_mails IS '密送邮箱地址';
-- COMMENT ON COLUMN system_mail_log.account_id IS '邮箱账号编号';
-- COMMENT ON COLUMN system_mail_log.from_mail IS '发送邮箱地址';
-- COMMENT ON COLUMN system_mail_log.template_id IS '模板编号';
-- COMMENT ON COLUMN system_mail_log.template_code IS '模板编码';
-- COMMENT ON COLUMN system_mail_log.template_nickname IS '模版发送人名称';
-- COMMENT ON COLUMN system_mail_log.template_title IS '邮件标题';
-- COMMENT ON COLUMN system_mail_log.template_content IS '邮件内容';
-- COMMENT ON COLUMN system_mail_log.template_params IS '邮件参数';
-- COMMENT ON COLUMN system_mail_log.send_status IS '发送状态';
-- COMMENT ON COLUMN system_mail_log.send_time IS '发送时间';
-- COMMENT ON COLUMN system_mail_log.send_message_id IS '发送返回的消息 ID';
-- COMMENT ON COLUMN system_mail_log.send_exception IS '发送异常';
-- COMMENT ON COLUMN system_mail_log.creator IS '创建者';
-- COMMENT ON COLUMN system_mail_log.create_time IS '创建时间';
-- COMMENT ON COLUMN system_mail_log.updater IS '更新者';
-- COMMENT ON COLUMN system_mail_log.update_time IS '更新时间';
-- COMMENT ON COLUMN system_mail_log.deleted IS '是否删除';
-- COMMENT ON TABLE system_mail_template IS '邮件模版表';
-- COMMENT ON COLUMN system_mail_template.id IS '编号';
-- COMMENT ON COLUMN system_mail_template.name IS '模板名称';
-- COMMENT ON COLUMN system_mail_template.code IS '模板编码';
-- COMMENT ON COLUMN system_mail_template.account_id IS '发送的邮箱账号编号';
-- COMMENT ON COLUMN system_mail_template.nickname IS '发送人名称';
-- COMMENT ON COLUMN system_mail_template.title IS '模板标题';
-- COMMENT ON COLUMN system_mail_template.content IS '模板内容';
-- COMMENT ON COLUMN system_mail_template.params IS '参数数组';
-- COMMENT ON COLUMN system_mail_template.status IS '开启状态';
-- COMMENT ON COLUMN system_mail_template.remark IS '备注';
-- COMMENT ON COLUMN system_mail_template.creator IS '创建者';
-- COMMENT ON COLUMN system_mail_template.create_time IS '创建时间';
-- COMMENT ON COLUMN system_mail_template.updater IS '更新者';
-- COMMENT ON COLUMN system_mail_template.update_time IS '更新时间';
-- COMMENT ON COLUMN system_mail_template.deleted IS '是否删除';
-- COMMENT ON TABLE system_menu IS '菜单权限表';
-- COMMENT ON COLUMN system_menu.id IS '菜单ID';
-- COMMENT ON COLUMN system_menu.name IS '菜单名称';
-- COMMENT ON COLUMN system_menu.permission IS '权限标识';
-- COMMENT ON COLUMN system_menu.type IS '菜单类型';
-- COMMENT ON COLUMN system_menu.sort IS '显示顺序';
-- COMMENT ON COLUMN system_menu.parent_id IS '父菜单ID';
-- COMMENT ON COLUMN system_menu.path IS '路由地址';
-- COMMENT ON COLUMN system_menu.icon IS '菜单图标';
-- COMMENT ON COLUMN system_menu.component IS '组件路径';
-- COMMENT ON COLUMN system_menu.component_name IS '组件名';
-- COMMENT ON COLUMN system_menu.status IS '菜单状态';
-- COMMENT ON COLUMN system_menu.visible IS '是否可见';
-- COMMENT ON COLUMN system_menu.keep_alive IS '是否缓存';
-- COMMENT ON COLUMN system_menu.always_show IS '是否总是显示';
-- COMMENT ON COLUMN system_menu.creator IS '创建者';
-- COMMENT ON COLUMN system_menu.create_time IS '创建时间';
-- COMMENT ON COLUMN system_menu.updater IS '更新者';
-- COMMENT ON COLUMN system_menu.update_time IS '更新时间';
-- COMMENT ON COLUMN system_menu.deleted IS '是否删除';
-- COMMENT ON TABLE system_notice IS '通知公告表';
-- COMMENT ON COLUMN system_notice.id IS '公告ID';
-- COMMENT ON COLUMN system_notice.title IS '公告标题';
-- COMMENT ON COLUMN system_notice.content IS '公告内容';
-- COMMENT ON COLUMN system_notice.type IS '公告类型（1通知 2公告）';
-- COMMENT ON COLUMN system_notice.status IS '公告状态（0正常 1关闭）';
-- COMMENT ON COLUMN system_notice.creator IS '创建者';
-- COMMENT ON COLUMN system_notice.create_time IS '创建时间';
-- COMMENT ON COLUMN system_notice.updater IS '更新者';
-- COMMENT ON COLUMN system_notice.update_time IS '更新时间';
-- COMMENT ON COLUMN system_notice.deleted IS '是否删除';
-- COMMENT ON COLUMN system_notice.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_notify_message IS '站内信消息表';
-- COMMENT ON COLUMN system_notify_message.id IS '用户ID';
-- COMMENT ON COLUMN system_notify_message.user_id IS '用户id';
-- COMMENT ON COLUMN system_notify_message.user_type IS '用户类型';
-- COMMENT ON COLUMN system_notify_message.template_id IS '模版编号';
-- COMMENT ON COLUMN system_notify_message.template_code IS '模板编码';
-- COMMENT ON COLUMN system_notify_message.template_nickname IS '模版发送人名称';
-- COMMENT ON COLUMN system_notify_message.template_content IS '模版内容';
-- COMMENT ON COLUMN system_notify_message.template_type IS '模版类型';
-- COMMENT ON COLUMN system_notify_message.template_params IS '模版参数';
-- COMMENT ON COLUMN system_notify_message.read_status IS '是否已读';
-- COMMENT ON COLUMN system_notify_message.read_time IS '阅读时间';
-- COMMENT ON COLUMN system_notify_message.creator IS '创建者';
-- COMMENT ON COLUMN system_notify_message.create_time IS '创建时间';
-- COMMENT ON COLUMN system_notify_message.updater IS '更新者';
-- COMMENT ON COLUMN system_notify_message.update_time IS '更新时间';
-- COMMENT ON COLUMN system_notify_message.deleted IS '是否删除';
-- COMMENT ON COLUMN system_notify_message.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_notify_template IS '站内信模板表';
-- COMMENT ON COLUMN system_notify_template.id IS '主键';
-- COMMENT ON COLUMN system_notify_template.name IS '模板名称';
-- COMMENT ON COLUMN system_notify_template.code IS '模版编码';
-- COMMENT ON COLUMN system_notify_template.nickname IS '发送人名称';
-- COMMENT ON COLUMN system_notify_template.content IS '模版内容';
-- COMMENT ON COLUMN system_notify_template.type IS '类型';
-- COMMENT ON COLUMN system_notify_template.params IS '参数数组';
-- COMMENT ON COLUMN system_notify_template.status IS '状态';
-- COMMENT ON COLUMN system_notify_template.remark IS '备注';
-- COMMENT ON COLUMN system_notify_template.creator IS '创建者';
-- COMMENT ON COLUMN system_notify_template.create_time IS '创建时间';
-- COMMENT ON COLUMN system_notify_template.updater IS '更新者';
-- COMMENT ON COLUMN system_notify_template.update_time IS '更新时间';
-- COMMENT ON COLUMN system_notify_template.deleted IS '是否删除';
-- COMMENT ON TABLE system_oauth2_access_token IS 'OAuth2 访问令牌';
-- COMMENT ON COLUMN system_oauth2_access_token.id IS '编号';
-- COMMENT ON COLUMN system_oauth2_access_token.user_id IS '用户编号';
-- COMMENT ON COLUMN system_oauth2_access_token.user_type IS '用户类型';
-- COMMENT ON COLUMN system_oauth2_access_token.user_info IS '用户信息';
-- COMMENT ON COLUMN system_oauth2_access_token.access_token IS '访问令牌';
-- COMMENT ON COLUMN system_oauth2_access_token.refresh_token IS '刷新令牌';
-- COMMENT ON COLUMN system_oauth2_access_token.client_id IS '客户端编号';
-- COMMENT ON COLUMN system_oauth2_access_token.scopes IS '授权范围';
-- COMMENT ON COLUMN system_oauth2_access_token.expires_time IS '过期时间';
-- COMMENT ON COLUMN system_oauth2_access_token.creator IS '创建者';
-- COMMENT ON COLUMN system_oauth2_access_token.create_time IS '创建时间';
-- COMMENT ON COLUMN system_oauth2_access_token.updater IS '更新者';
-- COMMENT ON COLUMN system_oauth2_access_token.update_time IS '更新时间';
-- COMMENT ON COLUMN system_oauth2_access_token.deleted IS '是否删除';
-- COMMENT ON COLUMN system_oauth2_access_token.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_oauth2_approve IS 'OAuth2 批准表';
-- COMMENT ON COLUMN system_oauth2_approve.id IS '编号';
-- COMMENT ON COLUMN system_oauth2_approve.user_id IS '用户编号';
-- COMMENT ON COLUMN system_oauth2_approve.user_type IS '用户类型';
-- COMMENT ON COLUMN system_oauth2_approve.client_id IS '客户端编号';
-- COMMENT ON COLUMN system_oauth2_approve.scope IS '授权范围';
-- COMMENT ON COLUMN system_oauth2_approve.approved IS '是否接受';
-- COMMENT ON COLUMN system_oauth2_approve.expires_time IS '过期时间';
-- COMMENT ON COLUMN system_oauth2_approve.creator IS '创建者';
-- COMMENT ON COLUMN system_oauth2_approve.create_time IS '创建时间';
-- COMMENT ON COLUMN system_oauth2_approve.updater IS '更新者';
-- COMMENT ON COLUMN system_oauth2_approve.update_time IS '更新时间';
-- COMMENT ON COLUMN system_oauth2_approve.deleted IS '是否删除';
-- COMMENT ON COLUMN system_oauth2_approve.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_oauth2_client IS 'OAuth2 客户端表';
-- COMMENT ON COLUMN system_oauth2_client.id IS '编号';
-- COMMENT ON COLUMN system_oauth2_client.client_id IS '客户端编号';
-- COMMENT ON COLUMN system_oauth2_client.secret IS '客户端密钥';
-- COMMENT ON COLUMN system_oauth2_client.name IS '应用名';
-- COMMENT ON COLUMN system_oauth2_client.logo IS '应用图标';
-- COMMENT ON COLUMN system_oauth2_client.description IS '应用描述';
-- COMMENT ON COLUMN system_oauth2_client.status IS '状态';
-- COMMENT ON COLUMN system_oauth2_client.access_token_validity_seconds IS '访问令牌的有效期';
-- COMMENT ON COLUMN system_oauth2_client.refresh_token_validity_seconds IS '刷新令牌的有效期';
-- COMMENT ON COLUMN system_oauth2_client.redirect_uris IS '可重定向的 URI 地址';
-- COMMENT ON COLUMN system_oauth2_client.authorized_grant_types IS '授权类型';
-- COMMENT ON COLUMN system_oauth2_client.scopes IS '授权范围';
-- COMMENT ON COLUMN system_oauth2_client.auto_approve_scopes IS '自动通过的授权范围';
-- COMMENT ON COLUMN system_oauth2_client.authorities IS '权限';
-- COMMENT ON COLUMN system_oauth2_client.resource_ids IS '资源';
-- COMMENT ON COLUMN system_oauth2_client.additional_information IS '附加信息';
-- COMMENT ON COLUMN system_oauth2_client.creator IS '创建者';
-- COMMENT ON COLUMN system_oauth2_client.create_time IS '创建时间';
-- COMMENT ON COLUMN system_oauth2_client.updater IS '更新者';
-- COMMENT ON COLUMN system_oauth2_client.update_time IS '更新时间';
-- COMMENT ON COLUMN system_oauth2_client.deleted IS '是否删除';
-- COMMENT ON TABLE system_oauth2_code IS 'OAuth2 授权码表';
-- COMMENT ON COLUMN system_oauth2_code.id IS '编号';
-- COMMENT ON COLUMN system_oauth2_code.user_id IS '用户编号';
-- COMMENT ON COLUMN system_oauth2_code.user_type IS '用户类型';
-- COMMENT ON COLUMN system_oauth2_code.code IS '授权码';
-- COMMENT ON COLUMN system_oauth2_code.client_id IS '客户端编号';
-- COMMENT ON COLUMN system_oauth2_code.scopes IS '授权范围';
-- COMMENT ON COLUMN system_oauth2_code.expires_time IS '过期时间';
-- COMMENT ON COLUMN system_oauth2_code.redirect_uri IS '可重定向的 URI 地址';
-- COMMENT ON COLUMN system_oauth2_code.state IS '状态';
-- COMMENT ON COLUMN system_oauth2_code.creator IS '创建者';
-- COMMENT ON COLUMN system_oauth2_code.create_time IS '创建时间';
-- COMMENT ON COLUMN system_oauth2_code.updater IS '更新者';
-- COMMENT ON COLUMN system_oauth2_code.update_time IS '更新时间';
-- COMMENT ON COLUMN system_oauth2_code.deleted IS '是否删除';
-- COMMENT ON COLUMN system_oauth2_code.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_oauth2_refresh_token IS 'OAuth2 刷新令牌';
-- COMMENT ON COLUMN system_oauth2_refresh_token.id IS '编号';
-- COMMENT ON COLUMN system_oauth2_refresh_token.user_id IS '用户编号';
-- COMMENT ON COLUMN system_oauth2_refresh_token.refresh_token IS '刷新令牌';
-- COMMENT ON COLUMN system_oauth2_refresh_token.user_type IS '用户类型';
-- COMMENT ON COLUMN system_oauth2_refresh_token.client_id IS '客户端编号';
-- COMMENT ON COLUMN system_oauth2_refresh_token.scopes IS '授权范围';
-- COMMENT ON COLUMN system_oauth2_refresh_token.expires_time IS '过期时间';
-- COMMENT ON COLUMN system_oauth2_refresh_token.creator IS '创建者';
-- COMMENT ON COLUMN system_oauth2_refresh_token.create_time IS '创建时间';
-- COMMENT ON COLUMN system_oauth2_refresh_token.updater IS '更新者';
-- COMMENT ON COLUMN system_oauth2_refresh_token.update_time IS '更新时间';
-- COMMENT ON COLUMN system_oauth2_refresh_token.deleted IS '是否删除';
-- COMMENT ON COLUMN system_oauth2_refresh_token.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_operate_log IS '操作日志记录 V2 版本';
-- COMMENT ON COLUMN system_operate_log.id IS '日志主键';
-- COMMENT ON COLUMN system_operate_log.trace_id IS '链路追踪编号';
-- COMMENT ON COLUMN system_operate_log.user_id IS '用户编号';
-- COMMENT ON COLUMN system_operate_log.user_type IS '用户类型';
-- COMMENT ON COLUMN system_operate_log.type IS '操作模块类型';
-- COMMENT ON COLUMN system_operate_log.sub_type IS '操作名';
-- COMMENT ON COLUMN system_operate_log.biz_id IS '操作数据模块编号';
-- COMMENT ON COLUMN system_operate_log.action IS '操作内容';
-- COMMENT ON COLUMN system_operate_log.success IS '操作结果';
-- COMMENT ON COLUMN system_operate_log.extra IS '拓展字段';
-- COMMENT ON COLUMN system_operate_log.request_method IS '请求方法名';
-- COMMENT ON COLUMN system_operate_log.request_url IS '请求地址';
-- COMMENT ON COLUMN system_operate_log.user_ip IS '用户 IP';
-- COMMENT ON COLUMN system_operate_log.user_agent IS '浏览器 UA';
-- COMMENT ON COLUMN system_operate_log.creator IS '创建者';
-- COMMENT ON COLUMN system_operate_log.create_time IS '创建时间';
-- COMMENT ON COLUMN system_operate_log.updater IS '更新者';
-- COMMENT ON COLUMN system_operate_log.update_time IS '更新时间';
-- COMMENT ON COLUMN system_operate_log.deleted IS '是否删除';
-- COMMENT ON COLUMN system_operate_log.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_post IS '岗位信息表';
-- COMMENT ON COLUMN system_post.id IS '岗位ID';
-- COMMENT ON COLUMN system_post.code IS '岗位编码';
-- COMMENT ON COLUMN system_post.name IS '岗位名称';
-- COMMENT ON COLUMN system_post.sort IS '显示顺序';
-- COMMENT ON COLUMN system_post.status IS '状态（0正常 1停用）';
-- COMMENT ON COLUMN system_post.remark IS '备注';
-- COMMENT ON COLUMN system_post.creator IS '创建者';
-- COMMENT ON COLUMN system_post.create_time IS '创建时间';
-- COMMENT ON COLUMN system_post.updater IS '更新者';
-- COMMENT ON COLUMN system_post.update_time IS '更新时间';
-- COMMENT ON COLUMN system_post.deleted IS '是否删除';
-- COMMENT ON COLUMN system_post.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_role IS '角色信息表';
-- COMMENT ON COLUMN system_role.id IS '角色ID';
-- COMMENT ON COLUMN system_role.name IS '角色名称';
-- COMMENT ON COLUMN system_role.code IS '角色权限字符串';
-- COMMENT ON COLUMN system_role.sort IS '显示顺序';
-- COMMENT ON COLUMN system_role.data_scope IS '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）';
-- COMMENT ON COLUMN system_role.data_scope_dept_ids IS '数据范围(指定部门数组)';
-- COMMENT ON COLUMN system_role.status IS '角色状态（0正常 1停用）';
-- COMMENT ON COLUMN system_role.type IS '角色类型';
-- COMMENT ON COLUMN system_role.remark IS '备注';
-- COMMENT ON COLUMN system_role.creator IS '创建者';
-- COMMENT ON COLUMN system_role.create_time IS '创建时间';
-- COMMENT ON COLUMN system_role.updater IS '更新者';
-- COMMENT ON COLUMN system_role.update_time IS '更新时间';
-- COMMENT ON COLUMN system_role.deleted IS '是否删除';
-- COMMENT ON COLUMN system_role.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_role_menu IS '角色和菜单关联表';
-- COMMENT ON COLUMN system_role_menu.id IS '自增编号';
-- COMMENT ON COLUMN system_role_menu.role_id IS '角色ID';
-- COMMENT ON COLUMN system_role_menu.menu_id IS '菜单ID';
-- COMMENT ON COLUMN system_role_menu.creator IS '创建者';
-- COMMENT ON COLUMN system_role_menu.create_time IS '创建时间';
-- COMMENT ON COLUMN system_role_menu.updater IS '更新者';
-- COMMENT ON COLUMN system_role_menu.update_time IS '更新时间';
-- COMMENT ON COLUMN system_role_menu.deleted IS '是否删除';
-- COMMENT ON COLUMN system_role_menu.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_sms_channel IS '短信渠道';
-- COMMENT ON COLUMN system_sms_channel.id IS '编号';
-- COMMENT ON COLUMN system_sms_channel.signature IS '短信签名';
-- COMMENT ON COLUMN system_sms_channel.code IS '渠道编码';
-- COMMENT ON COLUMN system_sms_channel.status IS '开启状态';
-- COMMENT ON COLUMN system_sms_channel.remark IS '备注';
-- COMMENT ON COLUMN system_sms_channel.api_key IS '短信 API 的账号';
-- COMMENT ON COLUMN system_sms_channel.api_secret IS '短信 API 的秘钥';
-- COMMENT ON COLUMN system_sms_channel.callback_url IS '短信发送回调 URL';
-- COMMENT ON COLUMN system_sms_channel.creator IS '创建者';
-- COMMENT ON COLUMN system_sms_channel.create_time IS '创建时间';
-- COMMENT ON COLUMN system_sms_channel.updater IS '更新者';
-- COMMENT ON COLUMN system_sms_channel.update_time IS '更新时间';
-- COMMENT ON COLUMN system_sms_channel.deleted IS '是否删除';
-- COMMENT ON TABLE system_sms_code IS '手机验证码';
-- COMMENT ON COLUMN system_sms_code.id IS '编号';
-- COMMENT ON COLUMN system_sms_code.mobile IS '手机号';
-- COMMENT ON COLUMN system_sms_code.code IS '验证码';
-- COMMENT ON COLUMN system_sms_code.create_ip IS '创建 IP';
-- COMMENT ON COLUMN system_sms_code.scene IS '发送场景';
-- COMMENT ON COLUMN system_sms_code.today_index IS '今日发送的第几条';
-- COMMENT ON COLUMN system_sms_code.used IS '是否使用';
-- COMMENT ON COLUMN system_sms_code.used_time IS '使用时间';
-- COMMENT ON COLUMN system_sms_code.used_ip IS '使用 IP';
-- COMMENT ON COLUMN system_sms_code.creator IS '创建者';
-- COMMENT ON COLUMN system_sms_code.create_time IS '创建时间';
-- COMMENT ON COLUMN system_sms_code.updater IS '更新者';
-- COMMENT ON COLUMN system_sms_code.update_time IS '更新时间';
-- COMMENT ON COLUMN system_sms_code.deleted IS '是否删除';
-- COMMENT ON COLUMN system_sms_code.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_sms_log IS '短信日志';
-- COMMENT ON COLUMN system_sms_log.id IS '编号';
-- COMMENT ON COLUMN system_sms_log.channel_id IS '短信渠道编号';
-- COMMENT ON COLUMN system_sms_log.channel_code IS '短信渠道编码';
-- COMMENT ON COLUMN system_sms_log.template_id IS '模板编号';
-- COMMENT ON COLUMN system_sms_log.template_code IS '模板编码';
-- COMMENT ON COLUMN system_sms_log.template_type IS '短信类型';
-- COMMENT ON COLUMN system_sms_log.template_content IS '短信内容';
-- COMMENT ON COLUMN system_sms_log.template_params IS '短信参数';
-- COMMENT ON COLUMN system_sms_log.api_template_id IS '短信 API 的模板编号';
-- COMMENT ON COLUMN system_sms_log.mobile IS '手机号';
-- COMMENT ON COLUMN system_sms_log.user_id IS '用户编号';
-- COMMENT ON COLUMN system_sms_log.user_type IS '用户类型';
-- COMMENT ON COLUMN system_sms_log.send_status IS '发送状态';
-- COMMENT ON COLUMN system_sms_log.send_time IS '发送时间';
-- COMMENT ON COLUMN system_sms_log.api_send_code IS '短信 API 发送结果的编码';
-- COMMENT ON COLUMN system_sms_log.api_send_msg IS '短信 API 发送失败的提示';
-- COMMENT ON COLUMN system_sms_log.api_request_id IS '短信 API 发送返回的唯一请求 ID';
-- COMMENT ON COLUMN system_sms_log.api_serial_no IS '短信 API 发送返回的序号';
-- COMMENT ON COLUMN system_sms_log.receive_status IS '接收状态';
-- COMMENT ON COLUMN system_sms_log.receive_time IS '接收时间';
-- COMMENT ON COLUMN system_sms_log.api_receive_code IS 'API 接收结果的编码';
-- COMMENT ON COLUMN system_sms_log.api_receive_msg IS 'API 接收结果的说明';
-- COMMENT ON COLUMN system_sms_log.creator IS '创建者';
-- COMMENT ON COLUMN system_sms_log.create_time IS '创建时间';
-- COMMENT ON COLUMN system_sms_log.updater IS '更新者';
-- COMMENT ON COLUMN system_sms_log.update_time IS '更新时间';
-- COMMENT ON COLUMN system_sms_log.deleted IS '是否删除';
-- COMMENT ON TABLE system_sms_template IS '短信模板';
-- COMMENT ON COLUMN system_sms_template.id IS '编号';
-- COMMENT ON COLUMN system_sms_template.type IS '模板类型';
-- COMMENT ON COLUMN system_sms_template.status IS '开启状态';
-- COMMENT ON COLUMN system_sms_template.code IS '模板编码';
-- COMMENT ON COLUMN system_sms_template.name IS '模板名称';
-- COMMENT ON COLUMN system_sms_template.content IS '模板内容';
-- COMMENT ON COLUMN system_sms_template.params IS '参数数组';
-- COMMENT ON COLUMN system_sms_template.remark IS '备注';
-- COMMENT ON COLUMN system_sms_template.api_template_id IS '短信 API 的模板编号';
-- COMMENT ON COLUMN system_sms_template.channel_id IS '短信渠道编号';
-- COMMENT ON COLUMN system_sms_template.channel_code IS '短信渠道编码';
-- COMMENT ON COLUMN system_sms_template.creator IS '创建者';
-- COMMENT ON COLUMN system_sms_template.create_time IS '创建时间';
-- COMMENT ON COLUMN system_sms_template.updater IS '更新者';
-- COMMENT ON COLUMN system_sms_template.update_time IS '更新时间';
-- COMMENT ON COLUMN system_sms_template.deleted IS '是否删除';
-- COMMENT ON TABLE system_social_client IS '社交客户端表';
-- COMMENT ON COLUMN system_social_client.id IS '编号';
-- COMMENT ON COLUMN system_social_client.name IS '应用名';
-- COMMENT ON COLUMN system_social_client.social_type IS '社交平台的类型';
-- COMMENT ON COLUMN system_social_client.user_type IS '用户类型';
-- COMMENT ON COLUMN system_social_client.client_id IS '客户端编号';
-- COMMENT ON COLUMN system_social_client.client_secret IS '客户端密钥';
-- COMMENT ON COLUMN system_social_client.agent_id IS '代理编号';
-- COMMENT ON COLUMN system_social_client.public_key IS 'publicKey 公钥';
-- COMMENT ON COLUMN system_social_client.status IS '状态';
-- COMMENT ON COLUMN system_social_client.creator IS '创建者';
-- COMMENT ON COLUMN system_social_client.create_time IS '创建时间';
-- COMMENT ON COLUMN system_social_client.updater IS '更新者';
-- COMMENT ON COLUMN system_social_client.update_time IS '更新时间';
-- COMMENT ON COLUMN system_social_client.deleted IS '是否删除';
-- COMMENT ON COLUMN system_social_client.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_social_user IS '社交用户表';
-- COMMENT ON COLUMN system_social_user.id IS '主键(自增策略)';
-- COMMENT ON COLUMN system_social_user.type IS '社交平台的类型';
-- COMMENT ON COLUMN system_social_user.openid IS '社交 openid';
-- COMMENT ON COLUMN system_social_user.token IS '社交 token';
-- COMMENT ON COLUMN system_social_user.raw_token_info IS '原始 Token 数据，一般是 JSON 格式';
-- COMMENT ON COLUMN system_social_user.nickname IS '用户昵称';
-- COMMENT ON COLUMN system_social_user.avatar IS '用户头像';
-- COMMENT ON COLUMN system_social_user.raw_user_info IS '原始用户数据，一般是 JSON 格式';
-- COMMENT ON COLUMN system_social_user.code IS '最后一次的认证 code';
-- COMMENT ON COLUMN system_social_user.state IS '最后一次的认证 state';
-- COMMENT ON COLUMN system_social_user.creator IS '创建者';
-- COMMENT ON COLUMN system_social_user.create_time IS '创建时间';
-- COMMENT ON COLUMN system_social_user.updater IS '更新者';
-- COMMENT ON COLUMN system_social_user.update_time IS '更新时间';
-- COMMENT ON COLUMN system_social_user.deleted IS '是否删除';
-- COMMENT ON COLUMN system_social_user.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_social_user_bind IS '社交绑定表';
-- COMMENT ON COLUMN system_social_user_bind.id IS '主键(自增策略)';
-- COMMENT ON COLUMN system_social_user_bind.user_id IS '用户编号';
-- COMMENT ON COLUMN system_social_user_bind.user_type IS '用户类型';
-- COMMENT ON COLUMN system_social_user_bind.social_type IS '社交平台的类型';
-- COMMENT ON COLUMN system_social_user_bind.social_user_id IS '社交用户的编号';
-- COMMENT ON COLUMN system_social_user_bind.creator IS '创建者';
-- COMMENT ON COLUMN system_social_user_bind.create_time IS '创建时间';
-- COMMENT ON COLUMN system_social_user_bind.updater IS '更新者';
-- COMMENT ON COLUMN system_social_user_bind.update_time IS '更新时间';
-- COMMENT ON COLUMN system_social_user_bind.deleted IS '是否删除';
-- COMMENT ON COLUMN system_social_user_bind.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_tenant IS '租户表';
-- COMMENT ON COLUMN system_tenant.id IS '租户编号';
-- COMMENT ON COLUMN system_tenant.name IS '租户名';
-- COMMENT ON COLUMN system_tenant.contact_user_id IS '联系人的用户编号';
-- COMMENT ON COLUMN system_tenant.contact_name IS '联系人';
-- COMMENT ON COLUMN system_tenant.contact_mobile IS '联系手机';
-- COMMENT ON COLUMN system_tenant.status IS '租户状态';
-- COMMENT ON COLUMN system_tenant.websites IS '绑定域名数组';
-- COMMENT ON COLUMN system_tenant.package_id IS '租户套餐编号';
-- COMMENT ON COLUMN system_tenant.expire_time IS '过期时间';
-- COMMENT ON COLUMN system_tenant.account_count IS '账号数量';
-- COMMENT ON COLUMN system_tenant.creator IS '创建者';
-- COMMENT ON COLUMN system_tenant.create_time IS '创建时间';
-- COMMENT ON COLUMN system_tenant.updater IS '更新者';
-- COMMENT ON COLUMN system_tenant.update_time IS '更新时间';
-- COMMENT ON COLUMN system_tenant.deleted IS '是否删除';
-- COMMENT ON TABLE system_tenant_package IS '租户套餐表';
-- COMMENT ON COLUMN system_tenant_package.id IS '套餐编号';
-- COMMENT ON COLUMN system_tenant_package.name IS '套餐名';
-- COMMENT ON COLUMN system_tenant_package.status IS '租户状态（0正常 1停用）';
-- COMMENT ON COLUMN system_tenant_package.remark IS '备注';
-- COMMENT ON COLUMN system_tenant_package.menu_ids IS '关联的菜单编号';
-- COMMENT ON COLUMN system_tenant_package.creator IS '创建者';
-- COMMENT ON COLUMN system_tenant_package.create_time IS '创建时间';
-- COMMENT ON COLUMN system_tenant_package.updater IS '更新者';
-- COMMENT ON COLUMN system_tenant_package.update_time IS '更新时间';
-- COMMENT ON COLUMN system_tenant_package.deleted IS '是否删除';
-- COMMENT ON TABLE system_user_post IS '用户岗位表';
-- COMMENT ON COLUMN system_user_post.id IS 'id';
-- COMMENT ON COLUMN system_user_post.user_id IS '用户ID';
-- COMMENT ON COLUMN system_user_post.post_id IS '岗位ID';
-- COMMENT ON COLUMN system_user_post.creator IS '创建者';
-- COMMENT ON COLUMN system_user_post.create_time IS '创建时间';
-- COMMENT ON COLUMN system_user_post.updater IS '更新者';
-- COMMENT ON COLUMN system_user_post.update_time IS '更新时间';
-- COMMENT ON COLUMN system_user_post.deleted IS '是否删除';
-- COMMENT ON COLUMN system_user_post.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_user_role IS '用户和角色关联表';
-- COMMENT ON COLUMN system_user_role.id IS '自增编号';
-- COMMENT ON COLUMN system_user_role.user_id IS '用户ID';
-- COMMENT ON COLUMN system_user_role.role_id IS '角色ID';
-- COMMENT ON COLUMN system_user_role.creator IS '创建者';
-- COMMENT ON COLUMN system_user_role.create_time IS '创建时间';
-- COMMENT ON COLUMN system_user_role.updater IS '更新者';
-- COMMENT ON COLUMN system_user_role.update_time IS '更新时间';
-- COMMENT ON COLUMN system_user_role.deleted IS '是否删除';
-- COMMENT ON COLUMN system_user_role.tenant_id IS '租户编号';
-- COMMENT ON TABLE system_users IS '用户信息表';
-- COMMENT ON COLUMN system_users.id IS '用户ID';
-- COMMENT ON COLUMN system_users.username IS '用户账号';
-- COMMENT ON COLUMN system_users.password IS '密码';
-- COMMENT ON COLUMN system_users.nickname IS '用户昵称';
-- COMMENT ON COLUMN system_users.remark IS '备注';
-- COMMENT ON COLUMN system_users.dept_id IS '部门ID';
-- COMMENT ON COLUMN system_users.post_ids IS '岗位编号数组';
-- COMMENT ON COLUMN system_users.email IS '用户邮箱';
-- COMMENT ON COLUMN system_users.mobile IS '手机号码';
-- COMMENT ON COLUMN system_users.sex IS '用户性别';
-- COMMENT ON COLUMN system_users.avatar IS '头像地址';
-- COMMENT ON COLUMN system_users.status IS '帐号状态（0正常 1停用）';
-- COMMENT ON COLUMN system_users.login_ip IS '最后登录IP';
-- COMMENT ON COLUMN system_users.login_date IS '最后登录时间';
-- COMMENT ON COLUMN system_users.creator IS '创建者';
-- COMMENT ON COLUMN system_users.create_time IS '创建时间';
-- COMMENT ON COLUMN system_users.updater IS '更新者';
-- COMMENT ON COLUMN system_users.update_time IS '更新时间';
-- COMMENT ON COLUMN system_users.deleted IS '是否删除';
-- COMMENT ON COLUMN system_users.tenant_id IS '租户编号';
-- COMMENT ON COLUMN "im_private_message"."id" IS '编号';
-- COMMENT ON COLUMN "im_private_message"."client_message_id" IS '客户端消息编号';
-- COMMENT ON COLUMN "im_private_message"."sender_id" IS '发送人编号';
-- COMMENT ON COLUMN "im_private_message"."receiver_id" IS '接收人编号';
-- COMMENT ON COLUMN "im_private_message"."type" IS '消息类型';
-- COMMENT ON COLUMN "im_private_message"."content" IS '消息内容';
-- COMMENT ON COLUMN "im_private_message"."status" IS '消息状态';
-- COMMENT ON COLUMN "im_private_message"."receipt_status" IS '回执状态';
-- COMMENT ON COLUMN "im_private_message"."send_time" IS '发送时间';
-- COMMENT ON COLUMN "im_group_message"."id" IS '编号';
-- COMMENT ON COLUMN "im_group_message"."client_message_id" IS '客户端消息编号';
-- COMMENT ON COLUMN "im_group_message"."sender_id" IS '发送人编号';
-- COMMENT ON COLUMN "im_group_message"."group_id" IS '群编号';
-- COMMENT ON COLUMN "im_group_message"."type" IS '消息类型';
-- COMMENT ON COLUMN "im_group_message"."content" IS '消息内容';
-- COMMENT ON COLUMN "im_group_message"."status" IS '消息状态';
-- COMMENT ON COLUMN "im_group_message"."send_time" IS '发送时间';
-- COMMENT ON COLUMN "im_group_message"."receiver_user_ids" IS '定向接收用户编号列表';
-- COMMENT ON COLUMN "im_group_message"."at_user_ids" IS '@ 目标用户编号列表';
-- COMMENT ON COLUMN "im_group_message"."receipt_status" IS '回执状态';
-- COMMENT ON COLUMN "im_group"."id" IS '编号';
-- COMMENT ON COLUMN "im_group"."name" IS '群名称';
-- COMMENT ON COLUMN "im_group"."owner_user_id" IS '群主用户编号';
-- COMMENT ON COLUMN "im_group"."avatar" IS '群头像';
-- COMMENT ON COLUMN "im_group"."notice" IS '群公告';
-- COMMENT ON COLUMN "im_group"."banned" IS '是否封禁';
-- COMMENT ON COLUMN "im_group"."banned_reason" IS '封禁原因';
-- COMMENT ON COLUMN "im_group"."banned_time" IS '封禁时间';
-- COMMENT ON COLUMN "im_group"."status" IS '群状态';
-- COMMENT ON COLUMN "im_group"."dissolved_time" IS '解散时间';
-- COMMENT ON COLUMN "im_group"."muted_all" IS '是否全群禁言';
-- COMMENT ON COLUMN "im_group"."join_approval" IS '进群是否需群主 / 管理员审批；false 自由进群，true 需审批';
-- COMMENT ON COLUMN "im_group"."pinned_message_ids" IS '群置顶消息编号列表，逗号分隔';
-- COMMENT ON COLUMN "im_group_member"."id" IS '编号';
-- COMMENT ON COLUMN "im_group_member"."group_id" IS '群编号';
-- COMMENT ON COLUMN "im_group_member"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "im_group_member"."display_user_name" IS '组内显示名';
-- COMMENT ON COLUMN "im_group_member"."group_remark" IS '群备注';
-- COMMENT ON COLUMN "im_group_member"."silent" IS '是否免打扰';
-- COMMENT ON COLUMN "im_group_member"."status" IS '成员状态';
-- COMMENT ON COLUMN "im_group_member"."role" IS '成员角色：1=群主 2=管理员 3=普通成员';
-- COMMENT ON COLUMN "im_group_member"."join_time" IS '入群时间';
-- COMMENT ON COLUMN "im_group_member"."add_source" IS '加入来源';
-- COMMENT ON COLUMN "im_group_member"."inviter_user_id" IS '邀请人用户编号；用户主动申请进群时为 NULL';
-- COMMENT ON COLUMN "im_group_member"."quit_time" IS '退群时间';
-- COMMENT ON COLUMN "im_group_member"."mute_end_time" IS '禁言到期时间';
-- COMMENT ON COLUMN "im_friend"."id" IS '编号';
-- COMMENT ON COLUMN "im_friend"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "im_friend"."friend_user_id" IS '好友用户编号';
-- COMMENT ON COLUMN "im_friend"."silent" IS '是否免打扰';
-- COMMENT ON COLUMN "im_friend"."display_name" IS '好友展示备注（仅自己可见）';
-- COMMENT ON COLUMN "im_friend"."add_source" IS '添加来源';
-- COMMENT ON COLUMN "im_friend"."pinned" IS '是否置顶联系人';
-- COMMENT ON COLUMN "im_friend"."blocked" IS '是否拉黑';
-- COMMENT ON COLUMN "im_friend"."status" IS '好友状态';
-- COMMENT ON COLUMN "im_friend"."add_time" IS '添加好友时间';
-- COMMENT ON COLUMN "im_friend"."delete_time" IS '删除好友时间';
-- COMMENT ON COLUMN "im_friend_request"."id" IS '编号';
-- COMMENT ON COLUMN "im_friend_request"."from_user_id" IS '发起方用户编号';
-- COMMENT ON COLUMN "im_friend_request"."to_user_id" IS '接收方用户编号';
-- COMMENT ON COLUMN "im_friend_request"."handle_result" IS '处理结果；0未处理；1同意；2拒绝';
-- COMMENT ON COLUMN "im_friend_request"."apply_content" IS '申请理由';
-- COMMENT ON COLUMN "im_friend_request"."handle_content" IS '处理理由';
-- COMMENT ON COLUMN "im_friend_request"."display_name" IS '发起方对接收方的备注';
-- COMMENT ON COLUMN "im_friend_request"."add_source" IS '添加来源';
-- COMMENT ON COLUMN "im_friend_request"."handle_time" IS '处理时间';
-- COMMENT ON COLUMN "im_group_request"."id" IS '编号';
-- COMMENT ON COLUMN "im_group_request"."group_id" IS '群编号';
-- COMMENT ON COLUMN "im_group_request"."user_id" IS '申请人 / 被邀请人用户编号';
-- COMMENT ON COLUMN "im_group_request"."inviter_user_id" IS '邀请人用户编号；NULL=主动申请；非NULL=被邀请待审批';
-- COMMENT ON COLUMN "im_group_request"."apply_content" IS '申请理由';
-- COMMENT ON COLUMN "im_group_request"."add_source" IS '加入来源';
-- COMMENT ON COLUMN "im_group_request"."handle_result" IS '处理结果；0未处理；1同意；2拒绝';
-- COMMENT ON COLUMN "im_group_request"."handle_user_id" IS '处理人用户编号';
-- COMMENT ON COLUMN "im_group_request"."handle_content" IS '处理理由';
-- COMMENT ON COLUMN "im_group_request"."handle_time" IS '处理时间';
-- COMMENT ON COLUMN "im_face_pack"."id" IS '编号';
-- COMMENT ON COLUMN "im_face_pack"."name" IS '表情包名称';
-- COMMENT ON COLUMN "im_face_pack"."icon" IS '表情包图标（面板底部 tab 显示）';
-- COMMENT ON COLUMN "im_face_pack"."sort" IS '排序';
-- COMMENT ON COLUMN "im_face_pack"."status" IS '状态';
-- COMMENT ON COLUMN "im_face_pack_item"."id" IS '编号';
-- COMMENT ON COLUMN "im_face_pack_item"."pack_id" IS '所属表情包编号';
-- COMMENT ON COLUMN "im_face_pack_item"."url" IS '表情图 URL';
-- COMMENT ON COLUMN "im_face_pack_item"."name" IS '表情名（可选；如「狗头」「捂脸」）';
-- COMMENT ON COLUMN "im_face_pack_item"."width" IS '渲染宽度（像素）';
-- COMMENT ON COLUMN "im_face_pack_item"."height" IS '渲染高度（像素）';
-- COMMENT ON COLUMN "im_face_pack_item"."sort" IS '排序';
-- COMMENT ON COLUMN "im_face_pack_item"."status" IS '状态';
-- COMMENT ON COLUMN "im_rtc_call"."id" IS '编号';
-- COMMENT ON COLUMN "im_rtc_call"."room" IS '业务通话编号';
-- COMMENT ON COLUMN "im_rtc_call"."conversation_type" IS '会话类型';
-- COMMENT ON COLUMN "im_rtc_call"."media_type" IS '媒体类型';
-- COMMENT ON COLUMN "im_rtc_call"."inviter_user_id" IS '发起人用户编号';
-- COMMENT ON COLUMN "im_rtc_call"."group_id" IS '群编号';
-- COMMENT ON COLUMN "im_rtc_call"."status" IS '通话状态';
-- COMMENT ON COLUMN "im_rtc_call"."end_reason" IS '结束原因';
-- COMMENT ON COLUMN "im_rtc_call"."start_time" IS '发起时间';
-- COMMENT ON COLUMN "im_rtc_call"."accept_time" IS '接通时间';
-- COMMENT ON COLUMN "im_rtc_call"."end_time" IS '结束时间';
-- COMMENT ON COLUMN "im_rtc_participant"."id" IS '编号';
-- COMMENT ON COLUMN "im_rtc_participant"."call_id" IS '通话编号';
-- COMMENT ON COLUMN "im_rtc_participant"."room" IS '业务通话编号';
-- COMMENT ON COLUMN "im_rtc_participant"."user_id" IS '参与者用户编号';
-- COMMENT ON COLUMN "im_rtc_participant"."role" IS '参与角色';
-- COMMENT ON COLUMN "im_rtc_participant"."status" IS '参与状态';
-- COMMENT ON COLUMN "im_rtc_participant"."invite_time" IS '被邀请时间';
-- COMMENT ON COLUMN "im_rtc_participant"."accept_time" IS '接听时间';
-- COMMENT ON COLUMN "im_rtc_participant"."leave_time" IS '离开时间';
-- COMMENT ON COLUMN "im_face_user_item"."id" IS '编号';
-- COMMENT ON COLUMN "im_face_user_item"."user_id" IS '所属用户编号';
-- COMMENT ON COLUMN "im_face_user_item"."url" IS '表情图 URL';
-- COMMENT ON COLUMN "im_face_user_item"."name" IS '表情名（可选）';
-- COMMENT ON COLUMN "im_face_user_item"."width" IS '渲染宽度（像素）';
-- COMMENT ON COLUMN "im_face_user_item"."height" IS '渲染高度（像素）';
-- COMMENT ON COLUMN "im_face_user_item"."sort" IS '排序';
-- COMMENT ON COLUMN "im_channel"."id" IS '编号';
-- COMMENT ON COLUMN "im_channel"."code" IS '频道业务码；唯一';
-- COMMENT ON COLUMN "im_channel"."name" IS '频道名称';
-- COMMENT ON COLUMN "im_channel"."avatar" IS '频道头像';
-- COMMENT ON COLUMN "im_channel"."sort" IS '排序';
-- COMMENT ON COLUMN "im_channel"."status" IS '状态；0 启用 1 停用';
-- COMMENT ON COLUMN "im_channel_material"."id" IS '编号';
-- COMMENT ON COLUMN "im_channel_material"."channel_id" IS '频道编号';
-- COMMENT ON COLUMN "im_channel_material"."type" IS '内容类型；1 站内富文本 2 外链';
-- COMMENT ON COLUMN "im_channel_material"."title" IS '标题';
-- COMMENT ON COLUMN "im_channel_material"."cover_url" IS '封面图';
-- COMMENT ON COLUMN "im_channel_material"."summary" IS '摘要';
-- COMMENT ON COLUMN "im_channel_material"."content" IS '正文；富文本 HTML';
-- COMMENT ON COLUMN "im_channel_material"."url" IS '跳转链接；为空时点击在客户端内置详情页拉 content；非空则跳 url';
-- COMMENT ON COLUMN "im_channel_message"."id" IS '编号';
-- COMMENT ON COLUMN "im_channel_message"."channel_id" IS '频道编号；冗余 im_channel_material.channel_id 便于检索';
-- COMMENT ON COLUMN "im_channel_message"."material_id" IS '关联素材编号';
-- COMMENT ON COLUMN "im_channel_message"."type" IS '消息类型';
-- COMMENT ON COLUMN "im_channel_message"."content" IS '消息内容；推送时 payload JSON 快照；不含富文本正文';
-- COMMENT ON COLUMN "im_channel_message"."receiver_user_ids" IS '接收人编号列表；逗号分隔；为空表示全员';
-- COMMENT ON COLUMN "im_channel_message"."send_time" IS '发送时间';
-- COMMENT ON COLUMN "im_conversation_read"."id" IS '编号';
-- COMMENT ON COLUMN "im_conversation_read"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "im_conversation_read"."conversation_type" IS '会话类型';
-- COMMENT ON COLUMN "im_conversation_read"."target_id" IS '目标编号';
-- COMMENT ON COLUMN "im_conversation_read"."message_id" IS '最大已读消息编号';
-- COMMENT ON COLUMN "im_conversation_read"."read_time" IS '最近已读时间';
-- COMMENT ON COLUMN "im_sensitive_word"."id" IS '编号';
-- COMMENT ON COLUMN "im_sensitive_word"."word" IS '敏感词';
-- COMMENT ON COLUMN "im_sensitive_word"."status" IS '状态；0 启用 1 停用';
-- COMMENT ON TABLE "pay_app" IS '支付应用';
-- COMMENT ON TABLE "pay_channel" IS '支付渠道';
-- COMMENT ON TABLE "pay_order" IS '支付订单';
-- COMMENT ON TABLE "pay_order_extension" IS '支付订单拓展';
-- COMMENT ON TABLE "pay_refund" IS '退款订单';
-- COMMENT ON TABLE "pay_notify_task" IS '支付通知任务';
-- COMMENT ON TABLE "pay_notify_log" IS '支付通知日志';
-- COMMENT ON TABLE "pay_transfer" IS '转账单';
-- COMMENT ON TABLE "pay_wallet" IS '会员钱包';
-- COMMENT ON TABLE "pay_wallet_transaction" IS '会员钱包流水';
-- COMMENT ON TABLE "bpm_process_definition_info" IS 'BPM 流程定义的拓信息';
-- COMMENT ON COLUMN "bpm_process_definition_info"."id" IS '编号';
-- COMMENT ON COLUMN "bpm_process_definition_info"."process_definition_id" IS '流程定义的编号';
-- COMMENT ON COLUMN "bpm_process_definition_info"."model_id" IS '流程模型的编号';
-- COMMENT ON COLUMN "bpm_process_definition_info"."model_type" IS '流程模型的类型';
-- COMMENT ON COLUMN "bpm_process_definition_info"."category" IS '流程分类的编码';
-- COMMENT ON COLUMN "bpm_process_definition_info"."icon" IS '图标';
-- COMMENT ON COLUMN "bpm_process_definition_info"."description" IS '描述';
-- COMMENT ON COLUMN "bpm_process_definition_info"."form_type" IS '表单类型';
-- COMMENT ON COLUMN "bpm_process_definition_info"."form_id" IS '动态表单编号';
-- COMMENT ON COLUMN "bpm_process_definition_info"."form_conf" IS '表单的配置';
-- COMMENT ON COLUMN "bpm_process_definition_info"."form_fields" IS '表单项的数组';
-- COMMENT ON COLUMN "bpm_process_definition_info"."form_custom_create_path" IS '自定义表单的提交路径，使用 Vue 的路由地址';
-- COMMENT ON COLUMN "bpm_process_definition_info"."form_custom_view_path" IS '自定义表单的查看路径，使用 Vue 的路由地址';
-- COMMENT ON COLUMN "bpm_process_definition_info"."simple_model" IS 'SIMPLE 设计器模型数据 json 格式';
-- COMMENT ON COLUMN "bpm_process_definition_info"."visible" IS '是否可见';
-- COMMENT ON COLUMN "bpm_process_definition_info"."sort" IS '排序值';
-- COMMENT ON COLUMN "bpm_process_definition_info"."start_dept_ids" IS '可发起部门编号数组';
-- COMMENT ON COLUMN "bpm_process_definition_info"."allow_cancel_running_process" IS '是否允许撤销审批中的申请';
-- COMMENT ON COLUMN "bpm_process_definition_info"."allow_withdraw_task" IS '是否允许审批人撤回任务';
-- COMMENT ON COLUMN "bpm_process_definition_info"."process_id_rule" IS '流程 ID 规则';
-- COMMENT ON COLUMN "bpm_process_definition_info"."auto_approval_type" IS '自动去重类型';
-- COMMENT ON COLUMN "bpm_process_definition_info"."title_setting" IS '标题设置';
-- COMMENT ON COLUMN "bpm_process_definition_info"."summary_setting" IS '摘要设置';
-- COMMENT ON COLUMN "bpm_process_definition_info"."process_before_trigger_setting" IS '流程前置通知设置';
-- COMMENT ON COLUMN "bpm_process_definition_info"."process_after_trigger_setting" IS '流程后置通知设置';
-- COMMENT ON COLUMN "bpm_process_definition_info"."task_before_trigger_setting" IS '任务前置通知设置';
-- COMMENT ON COLUMN "bpm_process_definition_info"."task_after_trigger_setting" IS '任务后置通知设置';
-- COMMENT ON COLUMN "bpm_process_definition_info"."print_template_setting" IS '自定义打印模板设置';
-- COMMENT ON TABLE "bpm_process_instance_copy" IS '流程抄送 DO';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."id" IS '编号';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."start_user_id" IS '发起人 Id';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."process_instance_name" IS '流程名';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."process_instance_id" IS '流程实例的编号';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."process_definition_id" IS '流程实例的流程定义编号';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."category" IS '流程分类';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."activity_id" IS '流程活动的编号';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."activity_name" IS '流程活动的名字';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."task_id" IS '流程活动的编号';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."user_id" IS '用户编号（被抄送的用户编号）';
-- COMMENT ON COLUMN "bpm_process_instance_copy"."reason" IS '抄送意见';
-- COMMENT ON TABLE "pay_demo_order" IS '示例订单';
-- COMMENT ON COLUMN "pay_demo_order"."id" IS '订单编号，自增';
-- COMMENT ON COLUMN "pay_demo_order"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "pay_demo_order"."spu_id" IS '商品编号';
-- COMMENT ON COLUMN "pay_demo_order"."spu_name" IS '商品名称';
-- COMMENT ON COLUMN "pay_demo_order"."price" IS '价格，单位：分';
-- COMMENT ON COLUMN "pay_demo_order"."pay_status" IS '是否支付';
-- COMMENT ON COLUMN "pay_demo_order"."pay_order_id" IS '支付订单编号';
-- COMMENT ON COLUMN "pay_demo_order"."pay_time" IS '付款时间';
-- COMMENT ON COLUMN "pay_demo_order"."pay_channel_code" IS '支付渠道';
-- COMMENT ON COLUMN "pay_demo_order"."pay_refund_id" IS '支付退款单号';
-- COMMENT ON COLUMN "pay_demo_order"."refund_price" IS '退款金额，单位：分';
-- COMMENT ON COLUMN "pay_demo_order"."refund_time" IS '退款完成时间';
-- COMMENT ON TABLE "pay_demo_withdraw" IS '示例提现订单';
-- COMMENT ON COLUMN "pay_demo_withdraw"."id" IS '提现单编号，自增';
-- COMMENT ON COLUMN "pay_demo_withdraw"."subject" IS '提现标题';
-- COMMENT ON COLUMN "pay_demo_withdraw"."price" IS '提现金额，单位：分';
-- COMMENT ON COLUMN "pay_demo_withdraw"."user_account" IS '收款人账号';
-- COMMENT ON COLUMN "pay_demo_withdraw"."user_name" IS '收款人姓名';
-- COMMENT ON COLUMN "pay_demo_withdraw"."type" IS '提现方式';
-- COMMENT ON COLUMN "pay_demo_withdraw"."status" IS '提现状态';
-- COMMENT ON COLUMN "pay_demo_withdraw"."pay_transfer_id" IS '转账单编号';
-- COMMENT ON COLUMN "pay_demo_withdraw"."transfer_channel_code" IS '转账渠道';
-- COMMENT ON COLUMN "pay_demo_withdraw"."transfer_time" IS '转账成功时间';
-- COMMENT ON COLUMN "pay_demo_withdraw"."transfer_error_msg" IS '转账错误提示';
-- COMMENT ON TABLE "pay_wallet_recharge" IS '会员钱包充值';
-- COMMENT ON COLUMN "pay_wallet_recharge"."id" IS '编号';
-- COMMENT ON COLUMN "pay_wallet_recharge"."wallet_id" IS '钱包编号';
-- COMMENT ON COLUMN "pay_wallet_recharge"."total_price" IS '用户实际到账余额';
-- COMMENT ON COLUMN "pay_wallet_recharge"."pay_price" IS '实际支付金额';
-- COMMENT ON COLUMN "pay_wallet_recharge"."bonus_price" IS '钱包赠送金额';
-- COMMENT ON COLUMN "pay_wallet_recharge"."package_id" IS '充值套餐编号';
-- COMMENT ON COLUMN "pay_wallet_recharge"."pay_status" IS '是否已支付';
-- COMMENT ON COLUMN "pay_wallet_recharge"."pay_order_id" IS '支付订单编号';
-- COMMENT ON COLUMN "pay_wallet_recharge"."pay_channel_code" IS '支付成功的支付渠道';
-- COMMENT ON COLUMN "pay_wallet_recharge"."pay_time" IS '订单支付时间';
-- COMMENT ON COLUMN "pay_wallet_recharge"."pay_refund_id" IS '支付退款单编号';
-- COMMENT ON COLUMN "pay_wallet_recharge"."refund_total_price" IS '退款金额，包含赠送金额';
-- COMMENT ON COLUMN "pay_wallet_recharge"."refund_pay_price" IS '退款支付金额';
-- COMMENT ON COLUMN "pay_wallet_recharge"."refund_bonus_price" IS '退款钱包赠送金额';
-- COMMENT ON COLUMN "pay_wallet_recharge"."refund_time" IS '退款时间';
-- COMMENT ON COLUMN "pay_wallet_recharge"."refund_status" IS '退款状态';
-- COMMENT ON TABLE "pay_wallet_recharge_package" IS '会员钱包充值套餐 DO';
-- COMMENT ON COLUMN "pay_wallet_recharge_package"."id" IS '编号';
-- COMMENT ON COLUMN "pay_wallet_recharge_package"."name" IS '套餐名';
-- COMMENT ON COLUMN "pay_wallet_recharge_package"."pay_price" IS '支付金额';
-- COMMENT ON COLUMN "pay_wallet_recharge_package"."bonus_price" IS '赠送金额';
-- COMMENT ON COLUMN "pay_wallet_recharge_package"."status" IS '状态';
-- COMMENT ON TABLE "mp_account" IS '公众号账号 DO';
-- COMMENT ON COLUMN "mp_account"."id" IS '编号';
-- COMMENT ON COLUMN "mp_account"."name" IS '公众号名称';
-- COMMENT ON COLUMN "mp_account"."account" IS '公众号账号';
-- COMMENT ON COLUMN "mp_account"."app_id" IS '公众号 appid';
-- COMMENT ON COLUMN "mp_account"."app_secret" IS '公众号密钥';
-- COMMENT ON COLUMN "mp_account"."token" IS '公众号token';
-- COMMENT ON COLUMN "mp_account"."aes_key" IS '消息加解密密钥';
-- COMMENT ON COLUMN "mp_account"."qr_code_url" IS '二维码图片 URL';
-- COMMENT ON COLUMN "mp_account"."remark" IS '备注';
-- COMMENT ON TABLE "mp_auto_reply" IS '公众号消息自动回复 DO';
-- COMMENT ON COLUMN "mp_auto_reply"."id" IS '主键';
-- COMMENT ON COLUMN "mp_auto_reply"."account_id" IS '公众号账号的编号';
-- COMMENT ON COLUMN "mp_auto_reply"."app_id" IS '公众号 appId';
-- COMMENT ON COLUMN "mp_auto_reply"."type" IS '回复类型';
-- COMMENT ON COLUMN "mp_auto_reply"."request_keyword" IS '请求的关键字';
-- COMMENT ON COLUMN "mp_auto_reply"."request_match" IS '请求的关键字的匹配';
-- COMMENT ON COLUMN "mp_auto_reply"."request_message_type" IS '请求的消息类型';
-- COMMENT ON COLUMN "mp_auto_reply"."response_message_type" IS '回复的消息类型';
-- COMMENT ON COLUMN "mp_auto_reply"."response_content" IS '回复的消息内容';
-- COMMENT ON COLUMN "mp_auto_reply"."response_media_id" IS '回复的媒体 id';
-- COMMENT ON COLUMN "mp_auto_reply"."response_media_url" IS '回复的媒体 URL';
-- COMMENT ON COLUMN "mp_auto_reply"."response_title" IS '回复的标题';
-- COMMENT ON COLUMN "mp_auto_reply"."response_description" IS '回复的描述';
-- COMMENT ON COLUMN "mp_auto_reply"."response_thumb_media_id" IS '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id';
-- COMMENT ON COLUMN "mp_auto_reply"."response_thumb_media_url" IS '回复的缩略图的媒体 URL';
-- COMMENT ON COLUMN "mp_auto_reply"."response_articles" IS '回复的图文消息';
-- COMMENT ON COLUMN "mp_auto_reply"."response_music_url" IS '回复的音乐链接';
-- COMMENT ON COLUMN "mp_auto_reply"."response_hq_music_url" IS '回复的高质量音乐链接';
-- COMMENT ON TABLE "mp_material" IS '公众号素材 DO';
-- COMMENT ON COLUMN "mp_material"."id" IS '主键';
-- COMMENT ON COLUMN "mp_material"."account_id" IS '公众号账号的编号';
-- COMMENT ON COLUMN "mp_material"."app_id" IS '公众号 appId';
-- COMMENT ON COLUMN "mp_material"."media_id" IS '公众号素材 id';
-- COMMENT ON COLUMN "mp_material"."type" IS '文件类型';
-- COMMENT ON COLUMN "mp_material"."permanent" IS '是否永久';
-- COMMENT ON COLUMN "mp_material"."url" IS '文件服务器的 URL';
-- COMMENT ON COLUMN "mp_material"."name" IS '名字';
-- COMMENT ON COLUMN "mp_material"."mp_url" IS '公众号文件 URL';
-- COMMENT ON COLUMN "mp_material"."title" IS '视频素材的标题';
-- COMMENT ON COLUMN "mp_material"."introduction" IS '视频素材的描述';
-- COMMENT ON TABLE "mp_menu" IS '公众号菜单 DO';
-- COMMENT ON COLUMN "mp_menu"."id" IS '编号';
-- COMMENT ON COLUMN "mp_menu"."account_id" IS '公众号账号的编号';
-- COMMENT ON COLUMN "mp_menu"."app_id" IS '公众号 appId';
-- COMMENT ON COLUMN "mp_menu"."name" IS '菜单名称';
-- COMMENT ON COLUMN "mp_menu"."menu_key" IS '菜单标识';
-- COMMENT ON COLUMN "mp_menu"."parent_id" IS '父菜单编号';
-- COMMENT ON COLUMN "mp_menu"."type" IS '按钮类型';
-- COMMENT ON COLUMN "mp_menu"."url" IS '网页链接';
-- COMMENT ON COLUMN "mp_menu"."mini_program_app_id" IS '小程序的 appId';
-- COMMENT ON COLUMN "mp_menu"."mini_program_page_path" IS '小程序的页面路径';
-- COMMENT ON COLUMN "mp_menu"."article_id" IS '跳转图文的媒体编号';
-- COMMENT ON COLUMN "mp_menu"."reply_message_type" IS '消息类型';
-- COMMENT ON COLUMN "mp_menu"."reply_content" IS '回复的消息内容';
-- COMMENT ON COLUMN "mp_menu"."reply_media_id" IS '回复的媒体 id';
-- COMMENT ON COLUMN "mp_menu"."reply_media_url" IS '回复的媒体 URL';
-- COMMENT ON COLUMN "mp_menu"."reply_title" IS '回复的标题';
-- COMMENT ON COLUMN "mp_menu"."reply_description" IS '回复的描述';
-- COMMENT ON COLUMN "mp_menu"."reply_thumb_media_id" IS '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id';
-- COMMENT ON COLUMN "mp_menu"."reply_thumb_media_url" IS '回复的缩略图的媒体 URL';
-- COMMENT ON COLUMN "mp_menu"."reply_articles" IS '回复的图文消息数组';
-- COMMENT ON COLUMN "mp_menu"."reply_music_url" IS '回复的音乐链接';
-- COMMENT ON COLUMN "mp_menu"."reply_hq_music_url" IS '回复的高质量音乐链接';
-- COMMENT ON TABLE "mp_message" IS '公众号消息 DO';
-- COMMENT ON COLUMN "mp_message"."id" IS '主键';
-- COMMENT ON COLUMN "mp_message"."msg_id" IS '微信公众号消息 id';
-- COMMENT ON COLUMN "mp_message"."account_id" IS '公众号账号的 ID';
-- COMMENT ON COLUMN "mp_message"."app_id" IS '公众号 appid';
-- COMMENT ON COLUMN "mp_message"."user_id" IS '公众号粉丝的编号';
-- COMMENT ON COLUMN "mp_message"."openid" IS '公众号粉丝标志';
-- COMMENT ON COLUMN "mp_message"."type" IS '消息类型';
-- COMMENT ON COLUMN "mp_message"."send_from" IS '消息来源';
-- COMMENT ON COLUMN "mp_message"."content" IS '消息内容';
-- COMMENT ON COLUMN "mp_message"."media_id" IS '媒体文件的编号';
-- COMMENT ON COLUMN "mp_message"."media_url" IS '媒体文件的 URL';
-- COMMENT ON COLUMN "mp_message"."recognition" IS '语音识别后文本';
-- COMMENT ON COLUMN "mp_message"."format" IS '语音格式，如 amr，speex 等';
-- COMMENT ON COLUMN "mp_message"."title" IS '标题';
-- COMMENT ON COLUMN "mp_message"."description" IS '描述';
-- COMMENT ON COLUMN "mp_message"."thumb_media_id" IS '缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id';
-- COMMENT ON COLUMN "mp_message"."thumb_media_url" IS '缩略图的媒体 URL';
-- COMMENT ON COLUMN "mp_message"."url" IS '点击图文消息跳转链接';
-- COMMENT ON COLUMN "mp_message"."location_x" IS '地理位置维度';
-- COMMENT ON COLUMN "mp_message"."location_y" IS '地理位置经度';
-- COMMENT ON COLUMN "mp_message"."scale" IS '地图缩放大小';
-- COMMENT ON COLUMN "mp_message"."label" IS '详细地址';
-- COMMENT ON COLUMN "mp_message"."articles" IS '图文消息数组';
-- COMMENT ON COLUMN "mp_message"."music_url" IS '音乐链接';
-- COMMENT ON COLUMN "mp_message"."hq_music_url" IS '高质量音乐链接';
-- COMMENT ON COLUMN "mp_message"."event" IS '事件类型';
-- COMMENT ON COLUMN "mp_message"."event_key" IS '事件 Key';
-- COMMENT ON TABLE "mp_message_template" IS '公众号模版消息 DO';
-- COMMENT ON COLUMN "mp_message_template"."id" IS '主键';
-- COMMENT ON COLUMN "mp_message_template"."account_id" IS '公众号账号的编号';
-- COMMENT ON COLUMN "mp_message_template"."app_id" IS '公众号 appId';
-- COMMENT ON COLUMN "mp_message_template"."template_id" IS '公众号模板 ID';
-- COMMENT ON COLUMN "mp_message_template"."title" IS '标题';
-- COMMENT ON COLUMN "mp_message_template"."content" IS '模板内容';
-- COMMENT ON COLUMN "mp_message_template"."example" IS '模板示例';
-- COMMENT ON COLUMN "mp_message_template"."primary_industry" IS '模板所属行业的一级行业';
-- COMMENT ON COLUMN "mp_message_template"."deputy_industry" IS '模板所属行业的二级行业';
-- COMMENT ON TABLE "mp_tag" IS '公众号标签 DO';
-- COMMENT ON COLUMN "mp_tag"."id" IS '主键';
-- COMMENT ON COLUMN "mp_tag"."tag_id" IS '公众号标签 id';
-- COMMENT ON COLUMN "mp_tag"."name" IS '标签名';
-- COMMENT ON COLUMN "mp_tag"."count" IS '此标签下粉丝数';
-- COMMENT ON COLUMN "mp_tag"."account_id" IS '公众号账号的编号';
-- COMMENT ON COLUMN "mp_tag"."app_id" IS '公众号 appId';
-- COMMENT ON TABLE "mp_user" IS '微信公众号粉丝 DO';
-- COMMENT ON COLUMN "mp_user"."id" IS '编号';
-- COMMENT ON COLUMN "mp_user"."openid" IS '粉丝标识';
-- COMMENT ON COLUMN "mp_user"."union_id" IS '微信生态唯一标识';
-- COMMENT ON COLUMN "mp_user"."subscribe_status" IS '关注状态';
-- COMMENT ON COLUMN "mp_user"."subscribe_time" IS '关注时间';
-- COMMENT ON COLUMN "mp_user"."unsubscribe_time" IS '取消关注时间';
-- COMMENT ON COLUMN "mp_user"."nickname" IS '昵称';
-- COMMENT ON COLUMN "mp_user"."head_image_url" IS '头像地址';
-- COMMENT ON COLUMN "mp_user"."language" IS '语言';
-- COMMENT ON COLUMN "mp_user"."country" IS '国家';
-- COMMENT ON COLUMN "mp_user"."province" IS '省份';
-- COMMENT ON COLUMN "mp_user"."city" IS '城市';
-- COMMENT ON COLUMN "mp_user"."remark" IS '备注';
-- COMMENT ON COLUMN "mp_user"."tag_ids" IS '标签编号数组';
-- COMMENT ON COLUMN "mp_user"."account_id" IS '公众号账号的编号';
-- COMMENT ON COLUMN "mp_user"."app_id" IS '公众号 appId';
-- COMMENT ON TABLE "ai_api_key" IS 'AI API 秘钥 DO';
-- COMMENT ON COLUMN "ai_api_key"."id" IS '编号';
-- COMMENT ON COLUMN "ai_api_key"."name" IS '名称';
-- COMMENT ON COLUMN "ai_api_key"."api_key" IS '密钥';
-- COMMENT ON COLUMN "ai_api_key"."platform" IS '平台';
-- COMMENT ON COLUMN "ai_api_key"."url" IS 'API 地址';
-- COMMENT ON COLUMN "ai_api_key"."status" IS '状态';
-- COMMENT ON TABLE "ai_chat_conversation" IS 'AI Chat 对话 DO';
-- COMMENT ON COLUMN "ai_chat_conversation"."id" IS 'ID 编号，自增';
-- COMMENT ON COLUMN "ai_chat_conversation"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "ai_chat_conversation"."title" IS '对话标题';
-- COMMENT ON COLUMN "ai_chat_conversation"."pinned" IS '是否置顶';
-- COMMENT ON COLUMN "ai_chat_conversation"."pinned_time" IS '置顶时间';
-- COMMENT ON COLUMN "ai_chat_conversation"."role_id" IS '角色编号';
-- COMMENT ON COLUMN "ai_chat_conversation"."model_id" IS '模型编号';
-- COMMENT ON COLUMN "ai_chat_conversation"."model" IS '模型标志';
-- COMMENT ON COLUMN "ai_chat_conversation"."system_message" IS '角色设定';
-- COMMENT ON COLUMN "ai_chat_conversation"."temperature" IS '温度参数';
-- COMMENT ON COLUMN "ai_chat_conversation"."max_tokens" IS '单条回复的最大 Token 数量';
-- COMMENT ON COLUMN "ai_chat_conversation"."max_contexts" IS '上下文的最大 Message 数量';
-- COMMENT ON TABLE "ai_chat_message" IS 'AI Chat 消息 DO';
-- COMMENT ON COLUMN "ai_chat_message"."id" IS '编号，作为每条聊天记录的唯一标识符';
-- COMMENT ON COLUMN "ai_chat_message"."conversation_id" IS '对话编号';
-- COMMENT ON COLUMN "ai_chat_message"."reply_id" IS '回复消息编号';
-- COMMENT ON COLUMN "ai_chat_message"."type" IS '消息类型';
-- COMMENT ON COLUMN "ai_chat_message"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "ai_chat_message"."role_id" IS '角色编号';
-- COMMENT ON COLUMN "ai_chat_message"."model" IS '模型标志';
-- COMMENT ON COLUMN "ai_chat_message"."model_id" IS '模型编号';
-- COMMENT ON COLUMN "ai_chat_message"."content" IS '聊天内容';
-- COMMENT ON COLUMN "ai_chat_message"."reasoning_content" IS '推理内容';
-- COMMENT ON COLUMN "ai_chat_message"."use_context" IS '是否携带上下文';
-- COMMENT ON COLUMN "ai_chat_message"."segment_ids" IS '知识库段落编号数组';
-- COMMENT ON COLUMN "ai_chat_message"."web_search_pages" IS '联网搜索的网页内容数组';
-- COMMENT ON COLUMN "ai_chat_message"."attachment_urls" IS '附件 URL 数组';
-- COMMENT ON TABLE "ai_chat_role" IS 'AI 聊天角色 DO';
-- COMMENT ON COLUMN "ai_chat_role"."id" IS '编号';
-- COMMENT ON COLUMN "ai_chat_role"."name" IS '角色名称';
-- COMMENT ON COLUMN "ai_chat_role"."avatar" IS '角色头像';
-- COMMENT ON COLUMN "ai_chat_role"."category" IS '角色分类';
-- COMMENT ON COLUMN "ai_chat_role"."description" IS '角色描述';
-- COMMENT ON COLUMN "ai_chat_role"."system_message" IS '角色设定';
-- COMMENT ON COLUMN "ai_chat_role"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "ai_chat_role"."model_id" IS '模型编号';
-- COMMENT ON COLUMN "ai_chat_role"."knowledge_ids" IS '引用的知识库编号列表';
-- COMMENT ON COLUMN "ai_chat_role"."tool_ids" IS '引用的工具编号列表';
-- COMMENT ON COLUMN "ai_chat_role"."mcp_client_names" IS '引用的 MCP Client 名字列表';
-- COMMENT ON COLUMN "ai_chat_role"."public_status" IS '是否公开';
-- COMMENT ON COLUMN "ai_chat_role"."sort" IS '排序值';
-- COMMENT ON COLUMN "ai_chat_role"."status" IS '状态';
-- COMMENT ON TABLE "ai_image" IS 'AI 绘画 DO';
-- COMMENT ON COLUMN "ai_image"."id" IS '编号';
-- COMMENT ON COLUMN "ai_image"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "ai_image"."prompt" IS '提示词';
-- COMMENT ON COLUMN "ai_image"."platform" IS '平台';
-- COMMENT ON COLUMN "ai_image"."model_id" IS '模型编号';
-- COMMENT ON COLUMN "ai_image"."model" IS '模型标识';
-- COMMENT ON COLUMN "ai_image"."width" IS '图片宽度';
-- COMMENT ON COLUMN "ai_image"."height" IS '图片高度';
-- COMMENT ON COLUMN "ai_image"."status" IS '生成状态';
-- COMMENT ON COLUMN "ai_image"."finish_time" IS '完成时间';
-- COMMENT ON COLUMN "ai_image"."error_message" IS '绘画错误信息';
-- COMMENT ON COLUMN "ai_image"."pic_url" IS '图片地址';
-- COMMENT ON COLUMN "ai_image"."public_status" IS '是否公开';
-- COMMENT ON COLUMN "ai_image"."options" IS '绘制参数，不同 platform 的不同参数';
-- COMMENT ON COLUMN "ai_image"."buttons" IS 'mj buttons 按钮';
-- COMMENT ON COLUMN "ai_image"."task_id" IS '任务编号';
-- COMMENT ON TABLE "ai_knowledge" IS 'AI 知识库 DO';
-- COMMENT ON COLUMN "ai_knowledge"."id" IS '编号';
-- COMMENT ON COLUMN "ai_knowledge"."name" IS '知识库名称';
-- COMMENT ON COLUMN "ai_knowledge"."description" IS '知识库描述';
-- COMMENT ON COLUMN "ai_knowledge"."embedding_model_id" IS '向量模型编号';
-- COMMENT ON COLUMN "ai_knowledge"."embedding_model" IS '模型标识';
-- COMMENT ON COLUMN "ai_knowledge"."top_k" IS 'topK';
-- COMMENT ON COLUMN "ai_knowledge"."similarity_threshold" IS '相似度阈值';
-- COMMENT ON COLUMN "ai_knowledge"."status" IS '状态';
-- COMMENT ON TABLE "ai_knowledge_document" IS 'AI 知识库-文档 DO';
-- COMMENT ON COLUMN "ai_knowledge_document"."id" IS '编号';
-- COMMENT ON COLUMN "ai_knowledge_document"."knowledge_id" IS '知识库编号';
-- COMMENT ON COLUMN "ai_knowledge_document"."name" IS '文档名称';
-- COMMENT ON COLUMN "ai_knowledge_document"."url" IS '文件 URL';
-- COMMENT ON COLUMN "ai_knowledge_document"."content" IS '内容';
-- COMMENT ON COLUMN "ai_knowledge_document"."content_length" IS '文档长度';
-- COMMENT ON COLUMN "ai_knowledge_document"."tokens" IS '文档 token 数量';
-- COMMENT ON COLUMN "ai_knowledge_document"."segment_max_tokens" IS '分片最大 Token 数';
-- COMMENT ON COLUMN "ai_knowledge_document"."retrieval_count" IS '召回次数';
-- COMMENT ON COLUMN "ai_knowledge_document"."status" IS '状态';
-- COMMENT ON TABLE "ai_knowledge_segment" IS 'AI 知识库-文档分段 DO';
-- COMMENT ON COLUMN "ai_knowledge_segment"."id" IS '编号';
-- COMMENT ON COLUMN "ai_knowledge_segment"."knowledge_id" IS '知识库编号';
-- COMMENT ON COLUMN "ai_knowledge_segment"."document_id" IS '文档编号';
-- COMMENT ON COLUMN "ai_knowledge_segment"."content" IS '切片内容';
-- COMMENT ON COLUMN "ai_knowledge_segment"."content_length" IS '切片内容长度';
-- COMMENT ON COLUMN "ai_knowledge_segment"."vector_id" IS '向量库的编号';
-- COMMENT ON COLUMN "ai_knowledge_segment"."tokens" IS 'token 数量';
-- COMMENT ON COLUMN "ai_knowledge_segment"."retrieval_count" IS '召回次数';
-- COMMENT ON COLUMN "ai_knowledge_segment"."status" IS '状态';
-- COMMENT ON TABLE "ai_mind_map" IS 'AI 思维导图 DO';
-- COMMENT ON COLUMN "ai_mind_map"."id" IS '编号';
-- COMMENT ON COLUMN "ai_mind_map"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "ai_mind_map"."platform" IS '平台';
-- COMMENT ON COLUMN "ai_mind_map"."model_id" IS '模型编号';
-- COMMENT ON COLUMN "ai_mind_map"."model" IS '模型';
-- COMMENT ON COLUMN "ai_mind_map"."prompt" IS '生成内容提示';
-- COMMENT ON COLUMN "ai_mind_map"."generated_content" IS '生成的内容';
-- COMMENT ON COLUMN "ai_mind_map"."error_message" IS '错误信息';
-- COMMENT ON TABLE "ai_model" IS 'AI 模型 DO';
-- COMMENT ON COLUMN "ai_model"."id" IS '编号';
-- COMMENT ON COLUMN "ai_model"."key_id" IS 'API 秘钥编号';
-- COMMENT ON COLUMN "ai_model"."name" IS '模型名称';
-- COMMENT ON COLUMN "ai_model"."model" IS '模型标志';
-- COMMENT ON COLUMN "ai_model"."platform" IS '平台';
-- COMMENT ON COLUMN "ai_model"."type" IS '类型';
-- COMMENT ON COLUMN "ai_model"."sort" IS '排序值';
-- COMMENT ON COLUMN "ai_model"."status" IS '状态';
-- COMMENT ON COLUMN "ai_model"."temperature" IS '温度参数';
-- COMMENT ON COLUMN "ai_model"."max_tokens" IS '单条回复的最大 Token 数量';
-- COMMENT ON COLUMN "ai_model"."max_contexts" IS '上下文的最大 Message 数量';
-- COMMENT ON TABLE "ai_music" IS 'AI 音乐 DO';
-- COMMENT ON COLUMN "ai_music"."id" IS '编号';
-- COMMENT ON COLUMN "ai_music"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "ai_music"."title" IS '音乐名称';
-- COMMENT ON COLUMN "ai_music"."lyric" IS '歌词';
-- COMMENT ON COLUMN "ai_music"."image_url" IS '图片地址';
-- COMMENT ON COLUMN "ai_music"."audio_url" IS '音频地址';
-- COMMENT ON COLUMN "ai_music"."video_url" IS '视频地址';
-- COMMENT ON COLUMN "ai_music"."status" IS '音乐状态';
-- COMMENT ON COLUMN "ai_music"."generate_mode" IS '生成模式';
-- COMMENT ON COLUMN "ai_music"."description" IS '描述词';
-- COMMENT ON COLUMN "ai_music"."platform" IS '平台';
-- COMMENT ON COLUMN "ai_music"."model" IS '模型';
-- COMMENT ON COLUMN "ai_music"."tags" IS '音乐风格标签';
-- COMMENT ON COLUMN "ai_music"."duration" IS '音乐时长';
-- COMMENT ON COLUMN "ai_music"."public_status" IS '是否公开';
-- COMMENT ON COLUMN "ai_music"."task_id" IS '任务编号';
-- COMMENT ON COLUMN "ai_music"."error_message" IS '错误信息';
-- COMMENT ON TABLE "ai_tool" IS 'AI 工具 DO';
-- COMMENT ON COLUMN "ai_tool"."id" IS '工具编号';
-- COMMENT ON COLUMN "ai_tool"."name" IS '工具名称';
-- COMMENT ON COLUMN "ai_tool"."description" IS '工具描述';
-- COMMENT ON COLUMN "ai_tool"."status" IS '状态';
-- COMMENT ON TABLE "ai_workflow" IS 'AI 工作流 DO';
-- COMMENT ON COLUMN "ai_workflow"."id" IS '编号';
-- COMMENT ON COLUMN "ai_workflow"."name" IS '工作流名称';
-- COMMENT ON COLUMN "ai_workflow"."code" IS '工作流标识';
-- COMMENT ON COLUMN "ai_workflow"."graph" IS '工作流模型 JSON 数据';
-- COMMENT ON COLUMN "ai_workflow"."remark" IS '备注';
-- COMMENT ON COLUMN "ai_workflow"."status" IS '状态';
-- COMMENT ON TABLE "ai_write" IS 'AI 写作 DO';
-- COMMENT ON COLUMN "ai_write"."id" IS '编号';
-- COMMENT ON COLUMN "ai_write"."user_id" IS '用户编号';
-- COMMENT ON COLUMN "ai_write"."type" IS '写作类型';
-- COMMENT ON COLUMN "ai_write"."platform" IS '平台';
-- COMMENT ON COLUMN "ai_write"."model_id" IS '模型编号';
-- COMMENT ON COLUMN "ai_write"."model" IS '模型';
-- COMMENT ON COLUMN "ai_write"."prompt" IS '生成内容提示';
-- COMMENT ON COLUMN "ai_write"."generated_content" IS '生成的内容';
-- COMMENT ON COLUMN "ai_write"."original_content" IS '原文';
-- COMMENT ON COLUMN "ai_write"."length" IS '长度提示词';
-- COMMENT ON COLUMN "ai_write"."format" IS '格式提示词';
-- COMMENT ON COLUMN "ai_write"."tone" IS '语气提示词';
-- COMMENT ON COLUMN "ai_write"."language" IS '语言提示词';
-- COMMENT ON COLUMN "ai_write"."error_message" IS '错误信息';
-- COMMENT ON TABLE "report_go_view_project" IS 'GoView 项目表';
-- COMMENT ON COLUMN "report_go_view_project"."id" IS '编号，数据库自增';
-- COMMENT ON COLUMN "report_go_view_project"."name" IS '项目名称';
-- COMMENT ON COLUMN "report_go_view_project"."pic_url" IS '预览图片 URL';
-- COMMENT ON COLUMN "report_go_view_project"."content" IS '报表内容';
-- COMMENT ON COLUMN "report_go_view_project"."status" IS '发布状态';
-- COMMENT ON COLUMN "report_go_view_project"."remark" IS '项目备注';