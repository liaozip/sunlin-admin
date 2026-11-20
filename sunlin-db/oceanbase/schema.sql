-- ========================================================================
-- SunLin-DIT 标准库 · OceanBase（MySQL 模式） 方言 Schema
-- 基线：我方 PG 标准库 sunlin-db/postgresql/01_schema.sql + 07_module_tables.sql（151 表）
-- 不含任何上游演示数据；结构 100% 对齐标准库
-- 生成：2026-11-17 | 责任人：liaozip | 目标：OceanBase（MySQL 模式）
-- 注意：信创库方言为静态转换产物，首次部署须在目标库实测校验（见 README.md）
-- ========================================================================

CREATE TABLE `act_evt_log` (
    log_nr_ int NOT NULL,
    type_ varchar(64),
    proc_def_id_ varchar(64),
    proc_inst_id_ varchar(64),
    execution_id_ varchar(64),
    task_id_ varchar(64),
    time_stamp_ datetime NOT NULL,
    user_id_ varchar(255),
    data_ blob,
    lock_owner_ varchar(255),
    lock_time_ datetime,
    is_processed_ tinyint DEFAULT 0
);

CREATE TABLE `act_ge_bytearray` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    name_ varchar(255),
    deployment_id_ varchar(64),
    bytes_ blob,
    generated_ tinyint
);

CREATE TABLE `act_ge_property` (
    name_ varchar(64) NOT NULL,
    value_ varchar(300),
    rev_ int
);

CREATE TABLE `act_hi_actinst` (
    id_ varchar(64) NOT NULL,
    rev_ int DEFAULT 1,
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
    start_time_ datetime NOT NULL,
    end_time_ datetime,
    transaction_order_ int,
    duration_ bigint,
    delete_reason_ varchar(4000),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_hi_attachment` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    user_id_ varchar(255),
    name_ varchar(255),
    description_ varchar(4000),
    type_ varchar(255),
    task_id_ varchar(64),
    proc_inst_id_ varchar(64),
    url_ varchar(4000),
    content_id_ varchar(64),
    time_ datetime
);

CREATE TABLE `act_hi_comment` (
    id_ varchar(64) NOT NULL,
    type_ varchar(255),
    time_ datetime NOT NULL,
    user_id_ varchar(255),
    task_id_ varchar(64),
    proc_inst_id_ varchar(64),
    action_ varchar(255),
    message_ varchar(4000),
    full_msg_ blob
);

CREATE TABLE `act_hi_detail` (
    id_ varchar(64) NOT NULL,
    type_ varchar(255) NOT NULL,
    proc_inst_id_ varchar(64),
    execution_id_ varchar(64),
    task_id_ varchar(64),
    act_inst_id_ varchar(64),
    name_ varchar(255) NOT NULL,
    var_type_ varchar(64),
    rev_ int,
    time_ datetime NOT NULL,
    bytearray_id_ varchar(64),
    double_ double,
    long_ bigint,
    text_ varchar(4000),
    text2_ varchar(4000)
);

CREATE TABLE `act_hi_entitylink` (
    id_ varchar(64) NOT NULL,
    link_type_ varchar(255),
    create_time_ datetime,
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

CREATE TABLE `act_hi_identitylink` (
    id_ varchar(64) NOT NULL,
    group_id_ varchar(255),
    type_ varchar(255),
    user_id_ varchar(255),
    task_id_ varchar(64),
    create_time_ datetime,
    proc_inst_id_ varchar(64),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    scope_definition_id_ varchar(255)
);

CREATE TABLE `act_hi_procinst` (
    id_ varchar(64) NOT NULL,
    rev_ int DEFAULT 1,
    proc_inst_id_ varchar(64) NOT NULL,
    business_key_ varchar(255),
    proc_def_id_ varchar(64) NOT NULL,
    start_time_ datetime NOT NULL,
    end_time_ datetime,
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

CREATE TABLE `act_hi_taskinst` (
    id_ varchar(64) NOT NULL,
    rev_ int DEFAULT 1,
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
    start_time_ datetime NOT NULL,
    in_progress_time_ datetime,
    in_progress_started_by_ varchar(255),
    claim_time_ datetime,
    claimed_by_ varchar(255),
    suspended_time_ datetime,
    suspended_by_ varchar(255),
    end_time_ datetime,
    completed_by_ varchar(255),
    duration_ bigint,
    delete_reason_ varchar(4000),
    priority_ int,
    in_progress_due_date_ datetime,
    due_date_ datetime,
    form_key_ varchar(255),
    category_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    last_updated_time_ datetime
);

CREATE TABLE `act_hi_tsk_log` (
    id_ int NOT NULL,
    type_ varchar(64),
    task_id_ varchar(64) NOT NULL,
    time_stamp_ datetime NOT NULL,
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

CREATE TABLE `act_hi_varinst` (
    id_ varchar(64) NOT NULL,
    rev_ int DEFAULT 1,
    proc_inst_id_ varchar(64),
    execution_id_ varchar(64),
    task_id_ varchar(64),
    name_ varchar(255) NOT NULL,
    var_type_ varchar(100),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    bytearray_id_ varchar(64),
    double_ double,
    long_ bigint,
    text_ varchar(4000),
    text2_ varchar(4000),
    meta_info_ varchar(4000),
    create_time_ datetime,
    last_updated_time_ datetime
);

CREATE TABLE `act_id_bytearray` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    name_ varchar(255),
    bytes_ blob
);

CREATE TABLE `act_id_group` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    name_ varchar(255),
    type_ varchar(255)
);

CREATE TABLE `act_id_info` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    user_id_ varchar(64),
    type_ varchar(64),
    key_ varchar(255),
    value_ varchar(255),
    password_ blob,
    parent_id_ varchar(255)
);

CREATE TABLE `act_id_membership` (
    user_id_ varchar(64) NOT NULL,
    group_id_ varchar(64) NOT NULL
);

CREATE TABLE `act_id_priv` (
    id_ varchar(64) NOT NULL,
    name_ varchar(255) NOT NULL
);

CREATE TABLE `act_id_priv_mapping` (
    id_ varchar(64) NOT NULL,
    priv_id_ varchar(64) NOT NULL,
    user_id_ varchar(255),
    group_id_ varchar(255)
);

CREATE TABLE `act_id_property` (
    name_ varchar(64) NOT NULL,
    value_ varchar(300),
    rev_ int
);

CREATE TABLE `act_id_token` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    token_value_ varchar(255),
    token_date_ datetime,
    ip_address_ varchar(255),
    user_agent_ varchar(255),
    user_id_ varchar(255),
    token_data_ varchar(2000)
);

CREATE TABLE `act_id_user` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    first_ varchar(255),
    last_ varchar(255),
    display_name_ varchar(255),
    email_ varchar(255),
    pwd_ varchar(255),
    picture_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_procdef_info` (
    id_ varchar(64) NOT NULL,
    proc_def_id_ varchar(64) NOT NULL,
    rev_ int,
    info_json_id_ varchar(64)
);

CREATE TABLE `act_re_deployment` (
    id_ varchar(64) NOT NULL,
    name_ varchar(255),
    category_ varchar(255),
    key_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    deploy_time_ datetime,
    derived_from_ varchar(64),
    derived_from_root_ varchar(64),
    parent_deployment_id_ varchar(255),
    engine_version_ varchar(255)
);

CREATE TABLE `act_re_model` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    name_ varchar(255),
    key_ varchar(255),
    category_ varchar(255),
    create_time_ datetime,
    last_update_time_ datetime,
    version_ int,
    meta_info_ varchar(4000),
    deployment_id_ varchar(64),
    editor_source_value_id_ varchar(64),
    editor_source_extra_value_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_re_procdef` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    category_ varchar(255),
    name_ varchar(255),
    key_ varchar(255) NOT NULL,
    version_ int NOT NULL,
    deployment_id_ varchar(64),
    resource_name_ varchar(4000),
    dgrm_resource_name_ varchar(4000),
    description_ varchar(4000),
    has_start_form_key_ tinyint,
    has_graphical_notation_ tinyint,
    suspension_state_ int,
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    derived_from_ varchar(64),
    derived_from_root_ varchar(64),
    derived_version_ int DEFAULT 0 NOT NULL,
    engine_version_ varchar(255)
);

CREATE TABLE `act_ru_actinst` (
    id_ varchar(64) NOT NULL,
    rev_ int DEFAULT 1,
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
    start_time_ datetime NOT NULL,
    end_time_ datetime,
    duration_ bigint,
    transaction_order_ int,
    delete_reason_ varchar(4000),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_deadletter_job` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    exclusive_ tinyint,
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
    duedate_ datetime,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ datetime,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_entitylink` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    create_time_ datetime,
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

CREATE TABLE `act_ru_event_subscr` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    event_type_ varchar(255) NOT NULL,
    event_name_ varchar(255),
    execution_id_ varchar(64),
    proc_inst_id_ varchar(64),
    activity_id_ varchar(64),
    configuration_ varchar(255),
    created_ datetime NOT NULL,
    proc_def_id_ varchar(64),
    sub_scope_id_ varchar(64),
    scope_id_ varchar(64),
    scope_definition_id_ varchar(64),
    scope_definition_key_ varchar(255),
    scope_type_ varchar(64),
    lock_time_ datetime,
    lock_owner_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_execution` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    proc_inst_id_ varchar(64),
    business_key_ varchar(255),
    parent_id_ varchar(64),
    proc_def_id_ varchar(64),
    super_exec_ varchar(64),
    root_proc_inst_id_ varchar(64),
    act_id_ varchar(255),
    is_active_ tinyint,
    is_concurrent_ tinyint,
    is_scope_ tinyint,
    is_event_scope_ tinyint,
    is_mi_root_ tinyint,
    suspension_state_ int,
    cached_ent_state_ int,
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    name_ varchar(255),
    start_act_id_ varchar(255),
    start_time_ datetime,
    start_user_id_ varchar(255),
    lock_time_ datetime,
    lock_owner_ varchar(255),
    is_count_enabled_ tinyint,
    evt_subscr_count_ int,
    task_count_ int,
    job_count_ int,
    timer_job_count_ int,
    susp_job_count_ int,
    deadletter_job_count_ int,
    external_worker_job_count_ int,
    var_count_ int,
    id_link_count_ int,
    callback_id_ varchar(255),
    callback_type_ varchar(255),
    reference_id_ varchar(255),
    reference_type_ varchar(255),
    propagated_stage_inst_id_ varchar(255),
    business_status_ varchar(255)
);

CREATE TABLE `act_ru_external_job` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    lock_exp_time_ datetime,
    lock_owner_ varchar(255),
    exclusive_ tinyint,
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
    retries_ int,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ datetime,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ datetime,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_history_job` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    lock_exp_time_ datetime,
    lock_owner_ varchar(255),
    retries_ int,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    adv_handler_cfg_id_ varchar(64),
    create_time_ datetime,
    scope_type_ varchar(255),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_identitylink` (
    id_ varchar(64) NOT NULL,
    rev_ int,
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

CREATE TABLE `act_ru_job` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    lock_exp_time_ datetime,
    lock_owner_ varchar(255),
    exclusive_ tinyint,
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
    retries_ int,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ datetime,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ datetime,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_suspended_job` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    exclusive_ tinyint,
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
    retries_ int,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ datetime,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ datetime,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_task` (
    id_ varchar(64) NOT NULL,
    rev_ int,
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
    priority_ int,
    create_time_ datetime,
    in_progress_time_ datetime,
    in_progress_started_by_ varchar(255),
    claim_time_ datetime,
    claimed_by_ varchar(255),
    suspended_time_ datetime,
    suspended_by_ varchar(255),
    in_progress_due_date_ datetime,
    due_date_ datetime,
    category_ varchar(255),
    suspension_state_ int,
    tenant_id_ varchar(255) DEFAULT ''::varchar,
    form_key_ varchar(255),
    is_count_enabled_ tinyint,
    var_count_ int,
    id_link_count_ int,
    sub_task_count_ int
);

CREATE TABLE `act_ru_timer_job` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    category_ varchar(255),
    type_ varchar(255) NOT NULL,
    lock_exp_time_ datetime,
    lock_owner_ varchar(255),
    exclusive_ tinyint,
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
    retries_ int,
    exception_stack_id_ varchar(64),
    exception_msg_ varchar(4000),
    duedate_ datetime,
    repeat_ varchar(255),
    handler_type_ varchar(255),
    handler_cfg_ varchar(4000),
    custom_values_id_ varchar(64),
    create_time_ datetime,
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `act_ru_variable` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    type_ varchar(255) NOT NULL,
    name_ varchar(255) NOT NULL,
    execution_id_ varchar(64),
    proc_inst_id_ varchar(64),
    task_id_ varchar(64),
    scope_id_ varchar(255),
    sub_scope_id_ varchar(255),
    scope_type_ varchar(255),
    bytearray_id_ varchar(64),
    double_ double,
    long_ bigint,
    text_ varchar(4000),
    text2_ varchar(4000),
    meta_info_ varchar(4000)
);

CREATE TABLE `dual` (
    id tinyint
);

CREATE TABLE `flw_channel_definition` (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    version_ int,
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

CREATE TABLE `flw_event_definition` (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    version_ int,
    key_ varchar(255),
    category_ varchar(255),
    deployment_id_ varchar(255),
    tenant_id_ varchar(255),
    resource_name_ varchar(255),
    description_ varchar(255)
);

CREATE TABLE `flw_event_deployment` (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    category_ varchar(255),
    deploy_time_ timestamp(3) without time zone,
    tenant_id_ varchar(255),
    parent_deployment_id_ varchar(255)
);

CREATE TABLE `flw_event_resource` (
    id_ varchar(255) NOT NULL,
    name_ varchar(255),
    deployment_id_ varchar(255),
    resource_bytes_ blob
);

CREATE TABLE `flw_ru_batch` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    type_ varchar(64) NOT NULL,
    search_key_ varchar(255),
    search_key2_ varchar(255),
    create_time_ datetime NOT NULL,
    complete_time_ datetime,
    status_ varchar(255),
    batch_doc_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `flw_ru_batch_part` (
    id_ varchar(64) NOT NULL,
    rev_ int,
    batch_id_ varchar(64),
    type_ varchar(64) NOT NULL,
    scope_id_ varchar(64),
    sub_scope_id_ varchar(64),
    scope_type_ varchar(64),
    search_key_ varchar(255),
    search_key2_ varchar(255),
    create_time_ datetime NOT NULL,
    complete_time_ datetime,
    status_ varchar(255),
    result_doc_id_ varchar(64),
    tenant_id_ varchar(255) DEFAULT ''::varchar
);

CREATE TABLE `infra_api_access_log` (
    id bigint NOT NULL,
    trace_id varchar(64) DEFAULT ''::varchar NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type tinyint DEFAULT 0 NOT NULL,
    application_name varchar(50) NOT NULL,
    request_method varchar(16) DEFAULT ''::varchar NOT NULL,
    request_url varchar(255) DEFAULT ''::varchar NOT NULL,
    request_params text,
    response_body text,
    user_ip varchar(50) NOT NULL,
    user_agent varchar(512) NOT NULL,
    operate_module varchar(50) DEFAULT NULL::varchar,
    operate_name varchar(50) DEFAULT NULL::varchar,
    operate_type tinyint DEFAULT 0,
    begin_time datetime NOT NULL,
    end_time datetime NOT NULL,
    duration int NOT NULL,
    result_code int DEFAULT 0 NOT NULL,
    result_msg varchar(512) DEFAULT ''::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_api_error_log` (
    id bigint NOT NULL,
    trace_id varchar(64) NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type tinyint DEFAULT 0 NOT NULL,
    application_name varchar(50) NOT NULL,
    request_method varchar(16) NOT NULL,
    request_url varchar(255) NOT NULL,
    request_params varchar(8000) NOT NULL,
    user_ip varchar(50) NOT NULL,
    user_agent varchar(512) NOT NULL,
    exception_time datetime NOT NULL,
    exception_name varchar(128) DEFAULT ''::varchar NOT NULL,
    exception_message text NOT NULL,
    exception_root_cause_message text NOT NULL,
    exception_stack_trace text NOT NULL,
    exception_class_name varchar(512) NOT NULL,
    exception_file_name varchar(512) NOT NULL,
    exception_method_name varchar(512) NOT NULL,
    exception_line_number int NOT NULL,
    process_status tinyint NOT NULL,
    process_time datetime,
    process_user_id int DEFAULT 0,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_codegen_column` (
    id bigint NOT NULL,
    table_id bigint NOT NULL,
    column_name varchar(200) NOT NULL,
    data_type varchar(100) NOT NULL,
    column_comment varchar(500) NOT NULL,
    nullable tinyint NOT NULL,
    primary_key tinyint NOT NULL,
    ordinal_position int NOT NULL,
    java_type varchar(32) NOT NULL,
    java_field varchar(64) NOT NULL,
    dict_type varchar(200) DEFAULT ''::varchar,
    example varchar(64) DEFAULT NULL::varchar,
    create_operation tinyint NOT NULL,
    update_operation tinyint NOT NULL,
    list_operation tinyint NOT NULL,
    list_operation_condition varchar(32) DEFAULT '='::varchar NOT NULL,
    list_operation_result tinyint NOT NULL,
    html_type varchar(32) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_codegen_table` (
    id bigint NOT NULL,
    data_source_config_id bigint NOT NULL,
    scene tinyint DEFAULT 1 NOT NULL,
    table_name varchar(200) DEFAULT ''::varchar NOT NULL,
    table_comment varchar(500) DEFAULT ''::varchar NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    module_name varchar(30) NOT NULL,
    business_name varchar(30) NOT NULL,
    class_name varchar(100) DEFAULT ''::varchar NOT NULL,
    class_comment varchar(50) NOT NULL,
    author varchar(50) NOT NULL,
    template_type tinyint DEFAULT 1 NOT NULL,
    front_type tinyint NOT NULL,
    parent_menu_id bigint,
    master_table_id bigint,
    sub_join_column_id bigint,
    sub_join_many tinyint,
    tree_parent_column_id bigint,
    tree_name_column_id bigint,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_config` (
    id bigint NOT NULL,
    category varchar(50) NOT NULL,
    type tinyint NOT NULL,
    name varchar(100) DEFAULT ''::varchar NOT NULL,
    config_key varchar(100) DEFAULT ''::varchar NOT NULL,
    value varchar(500) DEFAULT ''::varchar NOT NULL,
    visible tinyint NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_data_source_config` (
    id bigint NOT NULL,
    name varchar(100) DEFAULT ''::varchar NOT NULL,
    url varchar(1024) NOT NULL,
    username varchar(255) NOT NULL,
    password varchar(255) DEFAULT ''::varchar NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_file` (
    id bigint NOT NULL,
    config_id bigint,
    name varchar(256) DEFAULT NULL::varchar,
    path varchar(512) NOT NULL,
    url varchar(1024) NOT NULL,
    type varchar(128) DEFAULT NULL::varchar,
    size int NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_file_config` (
    id bigint NOT NULL,
    name varchar(63) NOT NULL,
    storage tinyint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    master tinyint NOT NULL,
    config varchar(4096) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_file_content` (
    id bigint NOT NULL,
    config_id bigint NOT NULL,
    path varchar(512) NOT NULL,
    content blob NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_job` (
    id bigint NOT NULL,
    name varchar(32) NOT NULL,
    status tinyint NOT NULL,
    handler_name varchar(64) NOT NULL,
    handler_param varchar(255) DEFAULT NULL::varchar,
    cron_expression varchar(32) NOT NULL,
    retry_count int DEFAULT 0 NOT NULL,
    retry_interval int DEFAULT 0 NOT NULL,
    monitor_timeout int DEFAULT 0 NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `infra_job_log` (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    handler_name varchar(64) NOT NULL,
    handler_param varchar(255) DEFAULT NULL::varchar,
    execute_index tinyint DEFAULT 1 NOT NULL,
    begin_time datetime NOT NULL,
    end_time datetime,
    duration int,
    status tinyint NOT NULL,
    result varchar(4000) DEFAULT ''::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_dept` (
    id bigint NOT NULL,
    name varchar(30) DEFAULT ''::varchar NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    sort int DEFAULT 0 NOT NULL,
    leader_user_id bigint,
    phone varchar(11) DEFAULT NULL::varchar,
    email varchar(50) DEFAULT NULL::varchar,
    status tinyint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_dict_data` (
    id bigint NOT NULL,
    sort int DEFAULT 0 NOT NULL,
    label varchar(100) DEFAULT ''::varchar NOT NULL,
    value varchar(100) DEFAULT ''::varchar NOT NULL,
    dict_type varchar(100) DEFAULT ''::varchar NOT NULL,
    status tinyint DEFAULT 0 NOT NULL,
    color_type varchar(100) DEFAULT ''::varchar,
    css_class varchar(100) DEFAULT ''::varchar,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_dict_type` (
    id bigint NOT NULL,
    name varchar(100) DEFAULT ''::varchar NOT NULL,
    type varchar(100) DEFAULT ''::varchar NOT NULL,
    status tinyint DEFAULT 0 NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    deleted_time datetime
);

CREATE TABLE `system_login_log` (
    id bigint NOT NULL,
    log_type bigint NOT NULL,
    trace_id varchar(64) DEFAULT ''::varchar NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type tinyint DEFAULT 0 NOT NULL,
    username varchar(50) DEFAULT ''::varchar NOT NULL,
    result tinyint NOT NULL,
    user_ip varchar(50) NOT NULL,
    user_agent varchar(512) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_mail_account` (
    id bigint NOT NULL,
    mail varchar(255) NOT NULL,
    username varchar(255) NOT NULL,
    password varchar(255) NOT NULL,
    host varchar(255) NOT NULL,
    port int NOT NULL,
    ssl_enable tinyint DEFAULT false NOT NULL,
    starttls_enable tinyint DEFAULT false NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_mail_log` (
    id bigint NOT NULL,
    user_id bigint,
    user_type tinyint,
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
    send_status tinyint DEFAULT 0 NOT NULL,
    send_time datetime,
    send_message_id varchar(255) DEFAULT NULL::varchar,
    send_exception varchar(4096) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_mail_template` (
    id bigint NOT NULL,
    name varchar(63) NOT NULL,
    code varchar(63) NOT NULL,
    account_id bigint NOT NULL,
    nickname varchar(255) DEFAULT NULL::varchar,
    title varchar(255) NOT NULL,
    content varchar(10240) NOT NULL,
    params varchar(255) NOT NULL,
    status tinyint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_menu` (
    id bigint NOT NULL,
    name varchar(50) NOT NULL,
    permission varchar(100) DEFAULT ''::varchar NOT NULL,
    type tinyint NOT NULL,
    sort int DEFAULT 0 NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    path varchar(200) DEFAULT ''::varchar,
    icon varchar(100) DEFAULT '#'::varchar,
    component varchar(255) DEFAULT NULL::varchar,
    component_name varchar(255) DEFAULT NULL::varchar,
    status tinyint DEFAULT 0 NOT NULL,
    visible tinyint DEFAULT true NOT NULL,
    keep_alive tinyint DEFAULT true NOT NULL,
    always_show tinyint DEFAULT true NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_notice` (
    id bigint NOT NULL,
    title varchar(50) NOT NULL,
    content text NOT NULL,
    type tinyint NOT NULL,
    status tinyint DEFAULT 0 NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_notify_message` (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type tinyint NOT NULL,
    template_id bigint NOT NULL,
    template_code varchar(64) NOT NULL,
    template_nickname varchar(63) NOT NULL,
    template_content varchar(1024) NOT NULL,
    template_type int NOT NULL,
    template_params varchar(255) NOT NULL,
    read_status tinyint NOT NULL,
    read_time datetime,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_notify_template` (
    id bigint NOT NULL,
    name varchar(63) NOT NULL,
    code varchar(64) NOT NULL,
    nickname varchar(255) NOT NULL,
    content varchar(1024) NOT NULL,
    type tinyint NOT NULL,
    params varchar(255) DEFAULT NULL::varchar,
    status tinyint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_oauth2_access_token` (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type tinyint NOT NULL,
    user_info varchar(512) NOT NULL,
    access_token varchar(255) NOT NULL,
    refresh_token varchar(32) NOT NULL,
    client_id varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT NULL::varchar,
    expires_time datetime NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_oauth2_approve` (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type tinyint NOT NULL,
    client_id varchar(255) NOT NULL,
    scope varchar(255) DEFAULT ''::varchar NOT NULL,
    approved tinyint DEFAULT false NOT NULL,
    expires_time datetime NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_oauth2_client` (
    id bigint NOT NULL,
    client_id varchar(255) NOT NULL,
    secret varchar(255) NOT NULL,
    name varchar(255) NOT NULL,
    logo varchar(255) NOT NULL,
    description varchar(255) DEFAULT NULL::varchar,
    status tinyint NOT NULL,
    access_token_validity_seconds int NOT NULL,
    refresh_token_validity_seconds int NOT NULL,
    redirect_uris varchar(255) NOT NULL,
    authorized_grant_types varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT NULL::varchar,
    auto_approve_scopes varchar(255) DEFAULT NULL::varchar,
    authorities varchar(255) DEFAULT NULL::varchar,
    resource_ids varchar(255) DEFAULT NULL::varchar,
    additional_information varchar(4096) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_oauth2_code` (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type tinyint NOT NULL,
    code varchar(32) NOT NULL,
    client_id varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT ''::varchar,
    expires_time datetime NOT NULL,
    redirect_uri varchar(255) DEFAULT NULL::varchar,
    state varchar(255) DEFAULT ''::varchar NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_oauth2_refresh_token` (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    refresh_token varchar(32) NOT NULL,
    user_type tinyint NOT NULL,
    client_id varchar(255) NOT NULL,
    scopes varchar(255) DEFAULT NULL::varchar,
    expires_time datetime NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_operate_log` (
    id bigint NOT NULL,
    trace_id varchar(64) DEFAULT ''::varchar NOT NULL,
    user_id bigint NOT NULL,
    user_type tinyint DEFAULT 0 NOT NULL,
    type varchar(50) NOT NULL,
    sub_type varchar(50) NOT NULL,
    biz_id bigint NOT NULL,
    action varchar(2000) DEFAULT ''::varchar NOT NULL,
    success tinyint DEFAULT true NOT NULL,
    extra varchar(2000) DEFAULT ''::varchar NOT NULL,
    request_method varchar(16) DEFAULT ''::varchar,
    request_url varchar(255) DEFAULT ''::varchar,
    user_ip varchar(50) DEFAULT NULL::varchar,
    user_agent varchar(512) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_post` (
    id bigint NOT NULL,
    code varchar(64) NOT NULL,
    name varchar(50) NOT NULL,
    sort int NOT NULL,
    status tinyint NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_role` (
    id bigint NOT NULL,
    name varchar(30) NOT NULL,
    code varchar(100) NOT NULL,
    sort int NOT NULL,
    data_scope tinyint DEFAULT 1 NOT NULL,
    data_scope_dept_ids varchar(500) DEFAULT ''::varchar NOT NULL,
    status tinyint NOT NULL,
    type tinyint NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_role_menu` (
    id bigint NOT NULL,
    role_id bigint NOT NULL,
    menu_id bigint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_sms_channel` (
    id bigint NOT NULL,
    signature varchar(12) NOT NULL,
    code varchar(63) NOT NULL,
    status tinyint NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    api_key varchar(128) NOT NULL,
    api_secret varchar(128) DEFAULT NULL::varchar,
    callback_url varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_sms_code` (
    id bigint NOT NULL,
    mobile varchar(11) NOT NULL,
    code varchar(6) NOT NULL,
    create_ip varchar(15) NOT NULL,
    scene tinyint NOT NULL,
    today_index tinyint NOT NULL,
    used tinyint NOT NULL,
    used_time datetime,
    used_ip varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_sms_log` (
    id bigint NOT NULL,
    channel_id bigint NOT NULL,
    channel_code varchar(63) NOT NULL,
    template_id bigint NOT NULL,
    template_code varchar(63) NOT NULL,
    template_type tinyint NOT NULL,
    template_content varchar(255) NOT NULL,
    template_params varchar(255) NOT NULL,
    api_template_id varchar(63) NOT NULL,
    mobile varchar(11) NOT NULL,
    user_id bigint,
    user_type tinyint,
    send_status tinyint DEFAULT 0 NOT NULL,
    send_time datetime,
    api_send_code varchar(63) DEFAULT NULL::varchar,
    api_send_msg varchar(255) DEFAULT NULL::varchar,
    api_request_id varchar(255) DEFAULT NULL::varchar,
    api_serial_no varchar(255) DEFAULT NULL::varchar,
    receive_status tinyint DEFAULT 0 NOT NULL,
    receive_time datetime,
    api_receive_code varchar(63) DEFAULT NULL::varchar,
    api_receive_msg varchar(255) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_sms_template` (
    id bigint NOT NULL,
    type tinyint NOT NULL,
    status tinyint NOT NULL,
    code varchar(63) NOT NULL,
    name varchar(63) NOT NULL,
    content varchar(255) NOT NULL,
    params varchar(255) NOT NULL,
    remark varchar(255) DEFAULT NULL::varchar,
    api_template_id varchar(63) NOT NULL,
    channel_id bigint NOT NULL,
    channel_code varchar(63) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_social_client` (
    id bigint NOT NULL,
    name varchar(255) NOT NULL,
    social_type tinyint NOT NULL,
    user_type tinyint NOT NULL,
    client_id varchar(255) NOT NULL,
    client_secret varchar(255) NOT NULL,
    agent_id varchar(255) DEFAULT NULL::varchar,
    public_key varchar(2048) DEFAULT NULL::varchar,
    status tinyint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_social_user` (
    id bigint NOT NULL,
    type tinyint NOT NULL,
    openid varchar(32) NOT NULL,
    token varchar(256) DEFAULT NULL::varchar,
    raw_token_info varchar(1024) NOT NULL,
    nickname varchar(32) NOT NULL,
    avatar varchar(255) DEFAULT NULL::varchar,
    raw_user_info varchar(1024) NOT NULL,
    code varchar(256) NOT NULL,
    state varchar(256) DEFAULT NULL::varchar,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_social_user_bind` (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    user_type tinyint NOT NULL,
    social_type tinyint NOT NULL,
    social_user_id bigint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_tenant` (
    id bigint NOT NULL,
    name varchar(30) NOT NULL,
    contact_user_id bigint,
    contact_name varchar(30) NOT NULL,
    contact_mobile varchar(500) DEFAULT NULL::varchar,
    status tinyint DEFAULT 0 NOT NULL,
    websites varchar(1024) DEFAULT ''::varchar,
    package_id bigint NOT NULL,
    expire_time datetime NOT NULL,
    account_count int NOT NULL,
    creator varchar(64) DEFAULT ''::varchar NOT NULL,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_tenant_package` (
    id bigint CONSTRAINT system_tenant_package_id_not_null1 NOT NULL,
    name varchar(30) NOT NULL,
    status tinyint DEFAULT 0 NOT NULL,
    remark varchar(256) DEFAULT ''::varchar,
    menu_ids varchar(4096) NOT NULL,
    creator varchar(64) DEFAULT ''::varchar NOT NULL,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_user_post` (
    id bigint NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    post_id bigint DEFAULT 0 NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_user_role` (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    role_id bigint NOT NULL,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `system_users` (
    id bigint NOT NULL,
    username varchar(30) NOT NULL,
    password varchar(100) DEFAULT ''::varchar NOT NULL,
    nickname varchar(30) NOT NULL,
    remark varchar(500) DEFAULT NULL::varchar,
    dept_id bigint,
    post_ids varchar(255) DEFAULT NULL::varchar,
    email varchar(50) DEFAULT ''::varchar,
    mobile varchar(11) DEFAULT ''::varchar,
    sex tinyint DEFAULT 0,
    avatar varchar(512) DEFAULT ''::varchar,
    status tinyint DEFAULT 0 NOT NULL,
    login_ip varchar(50) DEFAULT ''::varchar,
    login_date datetime,
    creator varchar(64) DEFAULT ''::varchar,
    create_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar(64) DEFAULT ''::varchar,
    update_time datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted tinyint DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
);

CREATE TABLE `bpm_user_group` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "description" varchar(255) NOT NULL,
    "status" tinyint NOT NULL,
    "user_ids" varchar(255) NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `bpm_category` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "code" varchar(63) NOT NULL,
    "description" varchar(255) NOT NULL,
    "status" tinyint NOT NULL,
    "sort" int NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `bpm_form` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "status" tinyint NOT NULL,
    "fields" varchar(255) NOT NULL,
    "conf" varchar(255) NOT NULL,
    "remark" varchar(255),
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `bpm_process_expression` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "status" tinyint NOT NULL,
    "expression" varchar(255) NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `bpm_process_listener` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(63) NOT NULL,
    "status" tinyint NOT NULL,
    "type" varchar(30) NOT NULL,
    "event" varchar(30) NOT NULL,
    "value_type" varchar(30) NOT NULL,
    "value" varchar(255) NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `bpm_oa_leave` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id" bigint NOT NULL,
    "type" tinyint NOT NULL,
    "reason" varchar(255) NOT NULL,
    "start_time" timestamp NOT NULL,
    "end_time" timestamp NOT NULL,
    "day" bigint NOT NULL,
    "status" tinyint NOT NULL,
    "process_instance_id" varchar(64) DEFAULT '',
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_private_message` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "client_message_id" varchar(64) DEFAULT NULL,
    "sender_id" bigint NOT NULL,
    "receiver_id" bigint NOT NULL,
    "type" tinyint NOT NULL,
    "content" varchar(8192) DEFAULT NULL,
    "status" tinyint NOT NULL,
    "receipt_status" tinyint NOT NULL DEFAULT 0,
    "send_time" timestamp NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_private_message_sender_client" UNIQUE ("sender_id", "client_message_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_group_message` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "client_message_id" varchar(64) DEFAULT NULL,
    "sender_id" bigint NOT NULL,
    "group_id" bigint NOT NULL,
    "type" tinyint NOT NULL,
    "content" varchar(8192) DEFAULT NULL,
    "status" tinyint NOT NULL,
    "send_time" timestamp NOT NULL,
    "receiver_user_ids" text DEFAULT NULL,
    "at_user_ids" varchar(1024) DEFAULT NULL,
    "receipt_status" tinyint NOT NULL DEFAULT 0,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_group_message_sender_client" UNIQUE ("sender_id", "client_message_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_group` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(64) NOT NULL,
    "owner_user_id" bigint NOT NULL,
    "avatar" varchar(512) DEFAULT NULL,
    "notice" varchar(2048) DEFAULT NULL,
    "banned" tinyint DEFAULT 0,
    "banned_reason" varchar(512) DEFAULT NULL,
    "banned_time" timestamp DEFAULT NULL,
    "status" tinyint NOT NULL,
    "dissolved_time" timestamp DEFAULT NULL,
    "muted_all" tinyint DEFAULT 0,
    "join_approval" tinyint NOT NULL DEFAULT 0,
    "pinned_message_ids" varchar(128) DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_group_member` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "group_id" bigint NOT NULL,
    "user_id" bigint NOT NULL,
    "display_user_name" varchar(64) DEFAULT NULL,
    "group_remark" varchar(64) DEFAULT NULL,
    "silent" tinyint DEFAULT 0,
    "status" tinyint NOT NULL,
    "role" tinyint NOT NULL DEFAULT 3,
    "join_time" timestamp DEFAULT NULL,
    "add_source" tinyint DEFAULT NULL,
    "inviter_user_id" bigint DEFAULT NULL,
    "quit_time" timestamp DEFAULT NULL,
    "mute_end_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_group_member" UNIQUE ("group_id", "user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_friend` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id" bigint NOT NULL,
    "friend_user_id" bigint NOT NULL,
    "silent" tinyint DEFAULT 0,
    "display_name" varchar(64) NOT NULL DEFAULT '',
    "add_source" tinyint DEFAULT NULL,
    "pinned" tinyint DEFAULT 0,
    "blocked" tinyint DEFAULT 0,
    "status" tinyint NOT NULL,
    "add_time" timestamp DEFAULT NULL,
    "delete_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_user_friend" UNIQUE ("user_id", "friend_user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_friend_request` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "from_user_id" bigint NOT NULL,
    "to_user_id" bigint NOT NULL,
    "handle_result" tinyint NOT NULL DEFAULT 0,
    "apply_content" varchar(255) DEFAULT NULL,
    "handle_content" varchar(255) DEFAULT NULL,
    "display_name" varchar(64) DEFAULT NULL,
    "add_source" tinyint DEFAULT NULL,
    "handle_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_friend_request" UNIQUE ("from_user_id", "to_user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_group_request` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "group_id" bigint NOT NULL,
    "user_id" bigint NOT NULL,
    "inviter_user_id" bigint DEFAULT NULL,
    "apply_content" varchar(255) DEFAULT NULL,
    "add_source" tinyint DEFAULT NULL,
    "handle_result" tinyint NOT NULL DEFAULT 0,
    "handle_user_id" bigint DEFAULT NULL,
    "handle_content" varchar(255) DEFAULT NULL,
    "handle_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_group_request" UNIQUE ("group_id", "user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_face_pack` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "name" varchar(64) NOT NULL,
    "icon" varchar(512) DEFAULT NULL,
    "sort" int NOT NULL DEFAULT 0,
    "status" tinyint NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_face_pack_item` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "pack_id" bigint NOT NULL,
    "url" varchar(512) NOT NULL,
    "name" varchar(64) DEFAULT NULL,
    "width" int NOT NULL DEFAULT 0,
    "height" int NOT NULL DEFAULT 0,
    "sort" int NOT NULL DEFAULT 0,
    "status" tinyint NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_rtc_call` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "room" varchar(64) NOT NULL,
    "conversation_type" tinyint NOT NULL,
    "media_type" tinyint NOT NULL,
    "inviter_user_id" bigint NOT NULL,
    "group_id" bigint DEFAULT NULL,
    "status" tinyint NOT NULL,
    "end_reason" tinyint DEFAULT NULL,
    "start_time" timestamp NOT NULL,
    "accept_time" timestamp DEFAULT NULL,
    "end_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_rtc_participant` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "call_id" bigint NOT NULL,
    "room" varchar(64) NOT NULL,
    "user_id" bigint NOT NULL,
    "role" tinyint NOT NULL,
    "status" tinyint NOT NULL,
    "invite_time" timestamp NOT NULL,
    "accept_time" timestamp DEFAULT NULL,
    "leave_time" timestamp DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_rtc_participant_room_user" UNIQUE ("room", "user_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_face_user_item` (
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
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_face_user_item_user_url_deleted" UNIQUE ("user_id", "url", "deleted"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_channel` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "code" varchar(64) NOT NULL,
    "name" varchar(64) NOT NULL,
    "avatar" varchar(512) DEFAULT NULL,
    "sort" int NOT NULL DEFAULT 0,
    "status" tinyint NOT NULL DEFAULT 0,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_channel_material` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "channel_id" bigint NOT NULL,
    "type" tinyint NOT NULL,
    "title" varchar(128) NOT NULL,
    "cover_url" varchar(512) DEFAULT NULL,
    "summary" varchar(255) DEFAULT NULL,
    "content" text DEFAULT NULL,
    "url" varchar(512) DEFAULT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_channel_message` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "channel_id" bigint NOT NULL,
    "material_id" bigint NOT NULL,
    "type" tinyint NOT NULL,
    "content" varchar(8192) DEFAULT NULL,
    "receiver_user_ids" text DEFAULT NULL,
    "send_time" timestamp NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_conversation_read` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id" bigint NOT NULL,
    "conversation_type" tinyint NOT NULL,
    "target_id" bigint NOT NULL,
    "message_id" bigint NOT NULL,
    "read_time" timestamp NOT NULL,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_conversation_read_user_target" UNIQUE ("user_id", "conversation_type", "target_id", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `im_sensitive_word` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "word" varchar(128) NOT NULL,
    "status" tinyint NOT NULL DEFAULT 0,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0,
    CONSTRAINT "uk_im_sensitive_word" UNIQUE ("word", "tenant_id"),
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_app` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "app_key"              varchar(64)   NOT NULL,
    "name"              varchar(64)   NOT NULL,
    "status"            tinyint       NOT NULL,
    "remark"            varchar(255)           DEFAULT NULL,
    "order_notify_url"    varchar(1024) NOT NULL,
    "refund_notify_url" varchar(1024) NOT NULL,
    "creator"           varchar(64)            DEFAULT '',
    "create_time"       timestamp      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"           varchar(64)            DEFAULT '',
    "update_time"       timestamp      NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"           tinyint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_channel` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "code"        varchar(32)    NOT NULL,
    "status"      tinyint     NOT NULL,
    "remark"      varchar(255)            DEFAULT NULL,
    "fee_rate"    double         NOT NULL DEFAULT 0,
    "app_id"      bigint     NOT NULL,
    "config"      varchar(10240) NOT NULL,
    "creator"     varchar(64)    NULL     DEFAULT '',
    "create_time" timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"     varchar(64)    NULL     DEFAULT '',
    "update_time" timestamp       NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"     tinyint         NOT NULL DEFAULT 0,
    "tenant_id" bigint not null DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_order` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "app_id"               bigint    NOT NULL,
    "channel_id"           bigint             DEFAULT NULL,
    "channel_code"         varchar(32)            DEFAULT NULL,
    "merchant_order_id"    varchar(64)   NOT NULL,
    "subject"              varchar(32)   NOT NULL,
    "body"                 varchar(128)  NOT NULL,
    "notify_url"           varchar(1024) NOT NULL,
    "price"                bigint    NOT NULL,
    "channel_fee_rate"     double                 DEFAULT 0,
    "channel_fee_price"    bigint             DEFAULT 0,
    "status"               tinyint    NOT NULL,
    "user_ip"              varchar(50)   NOT NULL,
    "user_id"              bigint             DEFAULT NULL,
    "user_type"            tinyint             DEFAULT NULL,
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
    "deleted"              tinyint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_order_extension` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "no"           varchar(64)         NOT NULL,
    "order_id"           bigint    NOT NULL,
    "channel_id"         bigint    NOT NULL,
    "channel_code"       varchar(32)   NOT NULL,
    "user_ip"            varchar(50)   NULL     DEFAULT NULL,
    "status"             tinyint    NOT NULL,
    "channel_extras"     varchar(1024) NULL     DEFAULT NULL,
    "channel_error_code"  varchar(64)  NULL,
    "channel_error_msg" varchar(64)    NULL,
    "channel_notify_data" varchar(1024)  NULL,
    "creator"            varchar(64)   NULL     DEFAULT '',
    "create_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"            varchar(64)   NULL     DEFAULT '',
    "update_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"            tinyint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_refund` (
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
    "status"             tinyint    NOT NULL,
    "pay_price"         bigint    NOT NULL,
    "refund_price"      bigint    NOT NULL,
    "reason"             varchar(256)  NOT NULL,
    "user_ip"            varchar(50)   NULL     DEFAULT NULL,
    "user_id"            bigint    NULL     DEFAULT NULL,
    "user_type"          tinyint    NULL     DEFAULT NULL,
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
    "deleted"            tinyint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_notify_task` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "app_id"             bigint    NOT NULL,
    "type"               tinyint    NOT NULL,
    "data_id"           bigint    NOT NULL,
    "merchant_order_id"           varchar(64)    NOT NULL,
    "status"             tinyint    NOT NULL,
    "next_notify_time"       timestamp(0)   NULL     DEFAULT NULL,
    "last_execute_time"       timestamp(0)   NULL     DEFAULT NULL,
    "notify_times"         int    NOT NULL,
    "max_notify_times"         int    NOT NULL,
    "notify_url"         varchar(1024) NOT NULL,
    "creator"            varchar(64)   NULL     DEFAULT '',
    "create_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"            varchar(64)   NULL     DEFAULT '',
    "update_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"            tinyint        NOT NULL DEFAULT 0,
    "tenant_id"           bigint    NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_notify_log` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "task_id"             bigint    NOT NULL,
    "notify_times"         int    NOT NULL,
    "response"         varchar(1024) NOT NULL,
    "status"             tinyint    NOT NULL,
    "creator"            varchar(64)   NULL     DEFAULT '',
    "create_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"            varchar(64)   NULL     DEFAULT '',
    "update_time"        timestamp(0)   NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"            tinyint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_transfer` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "no"                   varchar(64)   NOT NULL,
    "app_id"               bigint    NOT NULL,
    "channel_id"           bigint    NOT NULL,
    "channel_code"         varchar(32)   NOT NULL,
    "user_id"              bigint    NULL     DEFAULT NULL,
    "user_type"            tinyint    NULL     DEFAULT NULL,
    "merchant_transfer_id" varchar(64)   NOT NULL,
    "price"                bigint    NOT NULL,
    "subject"              varchar(256)  NOT NULL,
    "user_account"         varchar(256)  NOT NULL,
    "user_name"            varchar(64)   NULL     DEFAULT NULL,
    "status"               tinyint    NOT NULL,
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
    "deleted"              tinyint        NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_wallet` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "user_id"        bigint  NOT NULL,
    "user_type"      tinyint  NOT NULL,
    "balance"        int     NOT NULL DEFAULT 0,
    "freeze_price"   int     NOT NULL DEFAULT 0,
    "total_expense"  int     NOT NULL DEFAULT 0,
    "total_recharge" int     NOT NULL DEFAULT 0,
    "creator"        varchar(64) NULL     DEFAULT '',
    "create_time"    timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"        varchar(64) NULL     DEFAULT '',
    "update_time"    timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"        tinyint      NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `pay_wallet_transaction` (
    "id" bigint NOT NULL GENERATED BY DEFAULT AS IDENTITY,
    "no"          varchar(64)  NOT NULL,
    "wallet_id"   bigint   NOT NULL,
    "biz_type"    tinyint   NOT NULL,
    "biz_id"      varchar(64)  NOT NULL,
    "title"       varchar(128) NOT NULL,
    "price"       int      NOT NULL,
    "balance"     int      NOT NULL,
    "creator"     varchar(64)  NULL     DEFAULT '',
    "create_time" timestamp(0)  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater"     varchar(64)  NULL     DEFAULT '',
    "update_time" timestamp(0)  NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    "deleted"     tinyint       NOT NULL DEFAULT 0,
    ,    PRIMARY KEY ("id")
);

CREATE TABLE `bpm_process_definition_info` (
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
    "visible" tinyint,
    "sort" bigint,
    "start_user_ids" bigint,
    "start_dept_ids" text,
    "manager_user_ids" bigint,
    "allow_cancel_running_process" tinyint,
    "allow_withdraw_task" tinyint,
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `bpm_process_instance_copy` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `pay_demo_order` (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "spu_id" bigint,
    "spu_name" text,
    "price" int,
    "pay_status" tinyint,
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `pay_demo_withdraw` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `pay_wallet_recharge` (
    "id" bigint NOT NULL,
    "wallet_id" bigint,
    "total_price" int,
    "pay_price" int,
    "bonus_price" int,
    "package_id" bigint,
    "pay_status" tinyint,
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `pay_wallet_recharge_package` (
    "id" bigint NOT NULL,
    "name" text,
    "pay_price" int,
    "bonus_price" int,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_account` (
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
    "deleted" tinyint NOT NULL DEFAULT 0,
    "tenant_id" bigint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_auto_reply` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_material` (
    "id" bigint NOT NULL,
    "account_id" bigint,
    "app_id" text,
    "media_id" text,
    "type" text,
    "permanent" tinyint,
    "url" text,
    "name" text,
    "mp_url" text,
    "title" text,
    "introduction" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_menu` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_message` (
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
    "location_x" double,
    "location_y" double,
    "scale" double,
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_message_template` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_tag` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `mp_user` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_api_key` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_chat_conversation` (
    "id" bigint NOT NULL,
    "user_id" bigint,
    "title" text,
    "pinned" tinyint,
    "pinned_time" timestamp,
    "role_id" bigint,
    "model_id" bigint,
    "model" text,
    "system_message" text,
    "temperature" double,
    "max_tokens" int,
    "max_contexts" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_chat_message` (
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
    "use_context" tinyint,
    "segment_ids" text,
    "web_search_pages" text,
    "attachment_urls" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_chat_role` (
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
    "public_status" tinyint,
    "sort" int,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_image` (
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
    "public_status" tinyint,
    "options" text,
    "buttons" text,
    "task_id" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_knowledge` (
    "id" bigint NOT NULL,
    "name" text,
    "description" text,
    "embedding_model_id" bigint,
    "embedding_model" text,
    "top_k" int,
    "similarity_threshold" double,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_knowledge_document` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_knowledge_segment` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_mind_map` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_model` (
    "id" bigint NOT NULL,
    "key_id" bigint,
    "name" text,
    "model" text,
    "platform" text,
    "type" int,
    "sort" int,
    "status" int,
    "temperature" double,
    "max_tokens" int,
    "max_contexts" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_music` (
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
    "duration" double,
    "public_status" tinyint,
    "task_id" text,
    "error_message" text,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_tool` (
    "id" bigint NOT NULL,
    "name" text,
    "description" text,
    "status" int,
    "creator" varchar(64) DEFAULT '',
    "create_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updater" varchar(64) DEFAULT '',
    "update_time" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_workflow` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `ai_write` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE TABLE `report_go_view_project` (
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
    "deleted" tinyint NOT NULL DEFAULT 0
);

CREATE SEQUENCE `act_evt_log_log_nr__seq`  START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `act_hi_tsk_log_id__seq`  START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_api_access_log_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_api_error_log_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_codegen_column_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_codegen_table_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_config_seq` START WITH 14 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_data_source_config_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_file_config_seq` START WITH 36 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_file_content_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_file_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_job_log_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `infra_job_seq` START WITH 12909 INCREMENT BY 1   ;

CREATE SEQUENCE `system_dept_seq` START WITH 118 INCREMENT BY 1   ;

CREATE SEQUENCE `system_dict_data_seq` START WITH 1635 INCREMENT BY 1   ;

CREATE SEQUENCE `system_dict_type_seq` START WITH 353 INCREMENT BY 1   ;

CREATE SEQUENCE `system_login_log_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_mail_account_seq` START WITH 5 INCREMENT BY 1   ;

CREATE SEQUENCE `system_mail_log_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_mail_template_seq` START WITH 16 INCREMENT BY 1   ;

CREATE SEQUENCE `system_menu_seq` START WITH 12940 INCREMENT BY 1   ;

CREATE SEQUENCE `system_notice_seq` START WITH 5 INCREMENT BY 1   ;

CREATE SEQUENCE `system_notify_message_seq` START WITH 97 INCREMENT BY 1   ;

CREATE SEQUENCE `system_notify_template_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_oauth2_access_token_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_oauth2_approve_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_oauth2_client_seq` START WITH 43 INCREMENT BY 1   ;

CREATE SEQUENCE `system_oauth2_code_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_oauth2_refresh_token_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_operate_log_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_post_seq` START WITH 8 INCREMENT BY 1   ;

CREATE SEQUENCE `system_role_menu_seq` START WITH 9100 INCREMENT BY 1   ;

CREATE SEQUENCE `system_role_seq` START WITH 163 INCREMENT BY 1   ;

CREATE SEQUENCE `system_sms_channel_seq` START WITH 8 INCREMENT BY 1   ;

CREATE SEQUENCE `system_sms_code_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_sms_log_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_sms_template_seq` START WITH 20 INCREMENT BY 1   ;

CREATE SEQUENCE `system_social_client_seq` START WITH 48 INCREMENT BY 1   ;

CREATE SEQUENCE `system_social_user_bind_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_social_user_seq` START WITH 1 INCREMENT BY 1   ;

CREATE SEQUENCE `system_tenant_package_seq` START WITH 114 INCREMENT BY 1   ;

CREATE SEQUENCE `system_tenant_seq` START WITH 123 INCREMENT BY 1   ;

CREATE SEQUENCE `system_user_post_seq` START WITH 130 INCREMENT BY 1   ;

CREATE SEQUENCE `system_user_role_seq` START WITH 84 INCREMENT BY 1   ;

CREATE SEQUENCE `system_users_seq` START WITH 241 INCREMENT BY 1   ;

CREATE SEQUENCE `bpm_process_definition_info_seq` ALTER SEQUENCE "bpm_process_definition_info_seq" OWNED BY "bpm_process_definition_info"."id";

CREATE SEQUENCE `bpm_process_instance_copy_seq` ALTER SEQUENCE "bpm_process_instance_copy_seq" OWNED BY "bpm_process_instance_copy"."id";

CREATE SEQUENCE `pay_demo_order_seq` ALTER SEQUENCE "pay_demo_order_seq" OWNED BY "pay_demo_order"."id";

CREATE SEQUENCE `pay_demo_withdraw_seq` ALTER SEQUENCE "pay_demo_withdraw_seq" OWNED BY "pay_demo_withdraw"."id";

CREATE SEQUENCE `pay_wallet_recharge_seq` ALTER SEQUENCE "pay_wallet_recharge_seq" OWNED BY "pay_wallet_recharge"."id";

CREATE SEQUENCE `pay_wallet_recharge_package_seq` ALTER SEQUENCE "pay_wallet_recharge_package_seq" OWNED BY "pay_wallet_recharge_package"."id";

CREATE SEQUENCE `mp_account_seq` ALTER SEQUENCE "mp_account_seq" OWNED BY "mp_account"."id";

CREATE SEQUENCE `mp_auto_reply_seq` ALTER SEQUENCE "mp_auto_reply_seq" OWNED BY "mp_auto_reply"."id";

CREATE SEQUENCE `mp_material_seq` ALTER SEQUENCE "mp_material_seq" OWNED BY "mp_material"."id";

CREATE SEQUENCE `mp_menu_seq` ALTER SEQUENCE "mp_menu_seq" OWNED BY "mp_menu"."id";

CREATE SEQUENCE `mp_message_seq` ALTER SEQUENCE "mp_message_seq" OWNED BY "mp_message"."id";

CREATE SEQUENCE `mp_message_template_seq` ALTER SEQUENCE "mp_message_template_seq" OWNED BY "mp_message_template"."id";

CREATE SEQUENCE `mp_tag_seq` ALTER SEQUENCE "mp_tag_seq" OWNED BY "mp_tag"."id";

CREATE SEQUENCE `mp_user_seq` ALTER SEQUENCE "mp_user_seq" OWNED BY "mp_user"."id";

CREATE SEQUENCE `ai_api_key_seq` ALTER SEQUENCE "ai_api_key_seq" OWNED BY "ai_api_key"."id";

CREATE SEQUENCE `ai_chat_conversation_seq` ALTER SEQUENCE "ai_chat_conversation_seq" OWNED BY "ai_chat_conversation"."id";

CREATE SEQUENCE `ai_chat_message_seq` ALTER SEQUENCE "ai_chat_message_seq" OWNED BY "ai_chat_message"."id";

CREATE SEQUENCE `ai_chat_role_seq` ALTER SEQUENCE "ai_chat_role_seq" OWNED BY "ai_chat_role"."id";

CREATE SEQUENCE `ai_image_seq` ALTER SEQUENCE "ai_image_seq" OWNED BY "ai_image"."id";

CREATE SEQUENCE `ai_knowledge_seq` ALTER SEQUENCE "ai_knowledge_seq" OWNED BY "ai_knowledge"."id";

CREATE SEQUENCE `ai_knowledge_document_seq` ALTER SEQUENCE "ai_knowledge_document_seq" OWNED BY "ai_knowledge_document"."id";

CREATE SEQUENCE `ai_knowledge_segment_seq` ALTER SEQUENCE "ai_knowledge_segment_seq" OWNED BY "ai_knowledge_segment"."id";

CREATE SEQUENCE `ai_mind_map_seq` ALTER SEQUENCE "ai_mind_map_seq" OWNED BY "ai_mind_map"."id";

CREATE SEQUENCE `ai_model_seq` ALTER SEQUENCE "ai_model_seq" OWNED BY "ai_model"."id";

CREATE SEQUENCE `ai_music_seq` ALTER SEQUENCE "ai_music_seq" OWNED BY "ai_music"."id";

CREATE SEQUENCE `ai_tool_seq` ALTER SEQUENCE "ai_tool_seq" OWNED BY "ai_tool"."id";

CREATE SEQUENCE `ai_workflow_seq` ALTER SEQUENCE "ai_workflow_seq" OWNED BY "ai_workflow"."id";

CREATE SEQUENCE `ai_write_seq` ALTER SEQUENCE "ai_write_seq" OWNED BY "ai_write"."id";

CREATE SEQUENCE `report_go_view_project_seq` ALTER SEQUENCE "report_go_view_project_seq" OWNED BY "report_go_view_project"."id";

ALTER TABLE `flw_channel_definition` ADD CONSTRAINT "FLW_CHANNEL_DEFINITION_pkey" PRIMARY KEY (id_);

ALTER TABLE `flw_event_definition` ADD CONSTRAINT "FLW_EVENT_DEFINITION_pkey" PRIMARY KEY (id_);

ALTER TABLE `flw_event_deployment` ADD CONSTRAINT "FLW_EVENT_DEPLOYMENT_pkey" PRIMARY KEY (id_);

ALTER TABLE `flw_event_resource` ADD CONSTRAINT "FLW_EVENT_RESOURCE_pkey" PRIMARY KEY (id_);

ALTER TABLE `act_evt_log` ADD CONSTRAINT act_evt_log_pkey PRIMARY KEY (log_nr_);

ALTER TABLE `act_ge_bytearray` ADD CONSTRAINT act_ge_bytearray_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ge_property` ADD CONSTRAINT act_ge_property_pkey PRIMARY KEY (name_);

ALTER TABLE `act_hi_actinst` ADD CONSTRAINT act_hi_actinst_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_attachment` ADD CONSTRAINT act_hi_attachment_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_comment` ADD CONSTRAINT act_hi_comment_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_detail` ADD CONSTRAINT act_hi_detail_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_entitylink` ADD CONSTRAINT act_hi_entitylink_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_identitylink` ADD CONSTRAINT act_hi_identitylink_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_procinst` ADD CONSTRAINT act_hi_procinst_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_procinst` ADD CONSTRAINT act_hi_procinst_proc_inst_id__key UNIQUE (proc_inst_id_);

ALTER TABLE `act_hi_taskinst` ADD CONSTRAINT act_hi_taskinst_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_tsk_log` ADD CONSTRAINT act_hi_tsk_log_pkey PRIMARY KEY (id_);

ALTER TABLE `act_hi_varinst` ADD CONSTRAINT act_hi_varinst_pkey PRIMARY KEY (id_);

ALTER TABLE `act_id_bytearray` ADD CONSTRAINT act_id_bytearray_pkey PRIMARY KEY (id_);

ALTER TABLE `act_id_group` ADD CONSTRAINT act_id_group_pkey PRIMARY KEY (id_);

ALTER TABLE `act_id_info` ADD CONSTRAINT act_id_info_pkey PRIMARY KEY (id_);

ALTER TABLE `act_id_membership` ADD CONSTRAINT act_id_membership_pkey PRIMARY KEY (user_id_, group_id_);

ALTER TABLE `act_id_priv_mapping` ADD CONSTRAINT act_id_priv_mapping_pkey PRIMARY KEY (id_);

ALTER TABLE `act_id_priv` ADD CONSTRAINT act_id_priv_pkey PRIMARY KEY (id_);

ALTER TABLE `act_id_property` ADD CONSTRAINT act_id_property_pkey PRIMARY KEY (name_);

ALTER TABLE `act_id_token` ADD CONSTRAINT act_id_token_pkey PRIMARY KEY (id_);

ALTER TABLE `act_id_user` ADD CONSTRAINT act_id_user_pkey PRIMARY KEY (id_);

ALTER TABLE `act_procdef_info` ADD CONSTRAINT act_procdef_info_pkey PRIMARY KEY (id_);

ALTER TABLE `act_re_deployment` ADD CONSTRAINT act_re_deployment_pkey PRIMARY KEY (id_);

ALTER TABLE `act_re_model` ADD CONSTRAINT act_re_model_pkey PRIMARY KEY (id_);

ALTER TABLE `act_re_procdef` ADD CONSTRAINT act_re_procdef_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_actinst` ADD CONSTRAINT act_ru_actinst_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_deadletter_job` ADD CONSTRAINT act_ru_deadletter_job_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_entitylink` ADD CONSTRAINT act_ru_entitylink_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_event_subscr` ADD CONSTRAINT act_ru_event_subscr_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_execution` ADD CONSTRAINT act_ru_execution_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_external_job` ADD CONSTRAINT act_ru_external_job_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_history_job` ADD CONSTRAINT act_ru_history_job_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_identitylink` ADD CONSTRAINT act_ru_identitylink_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_job` ADD CONSTRAINT act_ru_job_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_suspended_job` ADD CONSTRAINT act_ru_suspended_job_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_task` ADD CONSTRAINT act_ru_task_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_timer_job` ADD CONSTRAINT act_ru_timer_job_pkey PRIMARY KEY (id_);

ALTER TABLE `act_ru_variable` ADD CONSTRAINT act_ru_variable_pkey PRIMARY KEY (id_);

ALTER TABLE `act_procdef_info` ADD CONSTRAINT act_uniq_info_procdef UNIQUE (proc_def_id_);

ALTER TABLE `act_id_priv` ADD CONSTRAINT act_uniq_priv_name UNIQUE (name_);

ALTER TABLE `act_re_procdef` ADD CONSTRAINT act_uniq_procdef UNIQUE (key_, version_, derived_version_, tenant_id_);

ALTER TABLE `flw_ru_batch_part` ADD CONSTRAINT flw_ru_batch_part_pkey PRIMARY KEY (id_);

ALTER TABLE `flw_ru_batch` ADD CONSTRAINT flw_ru_batch_pkey PRIMARY KEY (id_);

ALTER TABLE `infra_api_access_log` ADD CONSTRAINT pk_infra_api_access_log PRIMARY KEY (id);

ALTER TABLE `infra_api_error_log` ADD CONSTRAINT pk_infra_api_error_log PRIMARY KEY (id);

ALTER TABLE `infra_codegen_column` ADD CONSTRAINT pk_infra_codegen_column PRIMARY KEY (id);

ALTER TABLE `infra_codegen_table` ADD CONSTRAINT pk_infra_codegen_table PRIMARY KEY (id);

ALTER TABLE `infra_config` ADD CONSTRAINT pk_infra_config PRIMARY KEY (id);

ALTER TABLE `infra_data_source_config` ADD CONSTRAINT pk_infra_data_source_config PRIMARY KEY (id);

ALTER TABLE `infra_file` ADD CONSTRAINT pk_infra_file PRIMARY KEY (id);

ALTER TABLE `infra_file_config` ADD CONSTRAINT pk_infra_file_config PRIMARY KEY (id);

ALTER TABLE `infra_file_content` ADD CONSTRAINT pk_infra_file_content PRIMARY KEY (id);

ALTER TABLE `infra_job` ADD CONSTRAINT pk_infra_job PRIMARY KEY (id);

ALTER TABLE `infra_job_log` ADD CONSTRAINT pk_infra_job_log PRIMARY KEY (id);

ALTER TABLE `system_dept` ADD CONSTRAINT pk_system_dept PRIMARY KEY (id);

ALTER TABLE `system_dict_data` ADD CONSTRAINT pk_system_dict_data PRIMARY KEY (id);

ALTER TABLE `system_dict_type` ADD CONSTRAINT pk_system_dict_type PRIMARY KEY (id);

ALTER TABLE `system_login_log` ADD CONSTRAINT pk_system_login_log PRIMARY KEY (id);

ALTER TABLE `system_mail_account` ADD CONSTRAINT pk_system_mail_account PRIMARY KEY (id);

ALTER TABLE `system_mail_log` ADD CONSTRAINT pk_system_mail_log PRIMARY KEY (id);

ALTER TABLE `system_mail_template` ADD CONSTRAINT pk_system_mail_template PRIMARY KEY (id);

ALTER TABLE `system_menu` ADD CONSTRAINT pk_system_menu PRIMARY KEY (id);

ALTER TABLE `system_notice` ADD CONSTRAINT pk_system_notice PRIMARY KEY (id);

ALTER TABLE `system_notify_message` ADD CONSTRAINT pk_system_notify_message PRIMARY KEY (id);

ALTER TABLE `system_notify_template` ADD CONSTRAINT pk_system_notify_template PRIMARY KEY (id);

ALTER TABLE `system_oauth2_access_token` ADD CONSTRAINT pk_system_oauth2_access_token PRIMARY KEY (id);

ALTER TABLE `system_oauth2_approve` ADD CONSTRAINT pk_system_oauth2_approve PRIMARY KEY (id);

ALTER TABLE `system_oauth2_client` ADD CONSTRAINT pk_system_oauth2_client PRIMARY KEY (id);

ALTER TABLE `system_oauth2_code` ADD CONSTRAINT pk_system_oauth2_code PRIMARY KEY (id);

ALTER TABLE `system_oauth2_refresh_token` ADD CONSTRAINT pk_system_oauth2_refresh_token PRIMARY KEY (id);

ALTER TABLE `system_operate_log` ADD CONSTRAINT pk_system_operate_log PRIMARY KEY (id);

ALTER TABLE `system_post` ADD CONSTRAINT pk_system_post PRIMARY KEY (id);

ALTER TABLE `system_role` ADD CONSTRAINT pk_system_role PRIMARY KEY (id);

ALTER TABLE `system_role_menu` ADD CONSTRAINT pk_system_role_menu PRIMARY KEY (id);

ALTER TABLE `system_sms_channel` ADD CONSTRAINT pk_system_sms_channel PRIMARY KEY (id);

ALTER TABLE `system_sms_code` ADD CONSTRAINT pk_system_sms_code PRIMARY KEY (id);

ALTER TABLE `system_sms_log` ADD CONSTRAINT pk_system_sms_log PRIMARY KEY (id);

ALTER TABLE `system_sms_template` ADD CONSTRAINT pk_system_sms_template PRIMARY KEY (id);

ALTER TABLE `system_social_client` ADD CONSTRAINT pk_system_social_client PRIMARY KEY (id);

ALTER TABLE `system_social_user` ADD CONSTRAINT pk_system_social_user PRIMARY KEY (id);

ALTER TABLE `system_social_user_bind` ADD CONSTRAINT pk_system_social_user_bind PRIMARY KEY (id);

ALTER TABLE `system_tenant` ADD CONSTRAINT pk_system_tenant PRIMARY KEY (id);

ALTER TABLE `system_tenant_package` ADD CONSTRAINT pk_system_tenant_package PRIMARY KEY (id);

ALTER TABLE `system_user_post` ADD CONSTRAINT pk_system_user_post PRIMARY KEY (id);

ALTER TABLE `system_user_role` ADD CONSTRAINT pk_system_user_role PRIMARY KEY (id);

ALTER TABLE `system_users` ADD CONSTRAINT pk_system_users PRIMARY KEY (id);

ALTER TABLE `act_ru_identitylink` ADD CONSTRAINT act_fk_athrz_procedef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ge_bytearray` ADD CONSTRAINT act_fk_bytearr_depl FOREIGN KEY (deployment_id_) REFERENCES act_re_deployment(id_);

ALTER TABLE `act_ru_deadletter_job` ADD CONSTRAINT act_fk_deadletter_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_deadletter_job` ADD CONSTRAINT act_fk_deadletter_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_deadletter_job` ADD CONSTRAINT act_fk_deadletter_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_deadletter_job` ADD CONSTRAINT act_fk_deadletter_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ru_deadletter_job` ADD CONSTRAINT act_fk_deadletter_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_event_subscr` ADD CONSTRAINT act_fk_event_exec FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_execution` ADD CONSTRAINT act_fk_exe_parent FOREIGN KEY (parent_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_execution` ADD CONSTRAINT act_fk_exe_procdef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ru_execution` ADD CONSTRAINT act_fk_exe_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_execution` ADD CONSTRAINT act_fk_exe_super FOREIGN KEY (super_exec_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_external_job` ADD CONSTRAINT act_fk_external_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_external_job` ADD CONSTRAINT act_fk_external_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_identitylink` ADD CONSTRAINT act_fk_idl_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_procdef_info` ADD CONSTRAINT act_fk_info_json_ba FOREIGN KEY (info_json_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_procdef_info` ADD CONSTRAINT act_fk_info_procdef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ru_job` ADD CONSTRAINT act_fk_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_job` ADD CONSTRAINT act_fk_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_job` ADD CONSTRAINT act_fk_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_job` ADD CONSTRAINT act_fk_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ru_job` ADD CONSTRAINT act_fk_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_id_membership` ADD CONSTRAINT act_fk_memb_group FOREIGN KEY (group_id_) REFERENCES act_id_group(id_);

ALTER TABLE `act_id_membership` ADD CONSTRAINT act_fk_memb_user FOREIGN KEY (user_id_) REFERENCES act_id_user(id_);

ALTER TABLE `act_re_model` ADD CONSTRAINT act_fk_model_deployment FOREIGN KEY (deployment_id_) REFERENCES act_re_deployment(id_);

ALTER TABLE `act_re_model` ADD CONSTRAINT act_fk_model_source FOREIGN KEY (editor_source_value_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_re_model` ADD CONSTRAINT act_fk_model_source_extra FOREIGN KEY (editor_source_extra_value_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_id_priv_mapping` ADD CONSTRAINT act_fk_priv_mapping FOREIGN KEY (priv_id_) REFERENCES act_id_priv(id_);

ALTER TABLE `act_ru_suspended_job` ADD CONSTRAINT act_fk_suspended_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_suspended_job` ADD CONSTRAINT act_fk_suspended_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_suspended_job` ADD CONSTRAINT act_fk_suspended_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_suspended_job` ADD CONSTRAINT act_fk_suspended_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ru_suspended_job` ADD CONSTRAINT act_fk_suspended_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_task` ADD CONSTRAINT act_fk_task_exe FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_task` ADD CONSTRAINT act_fk_task_procdef FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ru_task` ADD CONSTRAINT act_fk_task_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_timer_job` ADD CONSTRAINT act_fk_timer_job_custom_values FOREIGN KEY (custom_values_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_timer_job` ADD CONSTRAINT act_fk_timer_job_exception FOREIGN KEY (exception_stack_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_timer_job` ADD CONSTRAINT act_fk_timer_job_execution FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_timer_job` ADD CONSTRAINT act_fk_timer_job_proc_def FOREIGN KEY (proc_def_id_) REFERENCES act_re_procdef(id_);

ALTER TABLE `act_ru_timer_job` ADD CONSTRAINT act_fk_timer_job_process_instance FOREIGN KEY (process_instance_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_identitylink` ADD CONSTRAINT act_fk_tskass_task FOREIGN KEY (task_id_) REFERENCES act_ru_task(id_);

ALTER TABLE `act_ru_variable` ADD CONSTRAINT act_fk_var_bytearray FOREIGN KEY (bytearray_id_) REFERENCES act_ge_bytearray(id_);

ALTER TABLE `act_ru_variable` ADD CONSTRAINT act_fk_var_exe FOREIGN KEY (execution_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `act_ru_variable` ADD CONSTRAINT act_fk_var_procinst FOREIGN KEY (proc_inst_id_) REFERENCES act_ru_execution(id_);

ALTER TABLE `flw_ru_batch_part` ADD CONSTRAINT flw_fk_batch_part_parent FOREIGN KEY (batch_id_) REFERENCES flw_ru_batch(id_);

ALTER TABLE `flw_event_resource` ADD CONSTRAINT flw_fk_event_rsrc_dpl FOREIGN KEY (deployment_id_) REFERENCES flw_event_deployment(id_);

CREATE INDEX `act_idx_act_hi_tsk_log_task` ON `act_hi_tsk_log` (task_id_);

CREATE INDEX `act_idx_athrz_procedef` ON `act_ru_identitylink` (proc_def_id_);

CREATE INDEX `act_idx_bytear_depl` ON `act_ge_bytearray` (deployment_id_);

CREATE UNIQUE INDEX `act_idx_channel_def_uniq` ON `flw_channel_definition` (key_, version_, tenant_id_);

CREATE INDEX `act_idx_deadletter_job_correlation_id` ON `act_ru_deadletter_job` (correlation_id_);

CREATE INDEX `act_idx_deadletter_job_custom_values_id` ON `act_ru_deadletter_job` (custom_values_id_);

CREATE INDEX `act_idx_deadletter_job_exception_stack_id` ON `act_ru_deadletter_job` (exception_stack_id_);

CREATE INDEX `act_idx_deadletter_job_execution_id` ON `act_ru_deadletter_job` (execution_id_);

CREATE INDEX `act_idx_deadletter_job_proc_def_id` ON `act_ru_deadletter_job` (proc_def_id_);

CREATE INDEX `act_idx_deadletter_job_process_instance_id` ON `act_ru_deadletter_job` (process_instance_id_);

CREATE INDEX `act_idx_djob_scope` ON `act_ru_deadletter_job` (scope_id_, scope_type_);

CREATE INDEX `act_idx_djob_scope_def` ON `act_ru_deadletter_job` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_djob_sub_scope` ON `act_ru_deadletter_job` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_ejob_scope` ON `act_ru_external_job` (scope_id_, scope_type_);

CREATE INDEX `act_idx_ejob_scope_def` ON `act_ru_external_job` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_ejob_sub_scope` ON `act_ru_external_job` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_ent_lnk_ref_scope` ON `act_ru_entitylink` (ref_scope_id_, ref_scope_type_, link_type_);

CREATE INDEX `act_idx_ent_lnk_root_scope` ON `act_ru_entitylink` (root_scope_id_, root_scope_type_, link_type_);

CREATE INDEX `act_idx_ent_lnk_scope` ON `act_ru_entitylink` (scope_id_, scope_type_, link_type_);

CREATE INDEX `act_idx_ent_lnk_scope_def` ON `act_ru_entitylink` (scope_definition_id_, scope_type_, link_type_);

CREATE UNIQUE INDEX `act_idx_event_def_uniq` ON `flw_event_definition` (key_, version_, tenant_id_);

CREATE INDEX `act_idx_event_subscr` ON `act_ru_event_subscr` (execution_id_);

CREATE INDEX `act_idx_event_subscr_config_` ON `act_ru_event_subscr` (configuration_);

CREATE INDEX `act_idx_event_subscr_proc_id` ON `act_ru_event_subscr` (proc_inst_id_);

CREATE INDEX `act_idx_event_subscr_scoperef_` ON `act_ru_event_subscr` (scope_id_, scope_type_);

CREATE INDEX `act_idx_exe_parent` ON `act_ru_execution` (parent_id_);

CREATE INDEX `act_idx_exe_procdef` ON `act_ru_execution` (proc_def_id_);

CREATE INDEX `act_idx_exe_procinst` ON `act_ru_execution` (proc_inst_id_);

CREATE INDEX `act_idx_exe_root` ON `act_ru_execution` (root_proc_inst_id_);

CREATE INDEX `act_idx_exe_super` ON `act_ru_execution` (super_exec_);

CREATE INDEX `act_idx_exec_buskey` ON `act_ru_execution` (business_key_);

CREATE INDEX `act_idx_exec_ref_id_` ON `act_ru_execution` (reference_id_);

CREATE INDEX `act_idx_external_job_correlation_id` ON `act_ru_external_job` (correlation_id_);

CREATE INDEX `act_idx_external_job_custom_values_id` ON `act_ru_external_job` (custom_values_id_);

CREATE INDEX `act_idx_external_job_exception_stack_id` ON `act_ru_external_job` (exception_stack_id_);

CREATE INDEX `act_idx_hi_act_inst_end` ON `act_hi_actinst` (end_time_);

CREATE INDEX `act_idx_hi_act_inst_exec` ON `act_hi_actinst` (execution_id_, act_id_);

CREATE INDEX `act_idx_hi_act_inst_procinst` ON `act_hi_actinst` (proc_inst_id_, act_id_);

CREATE INDEX `act_idx_hi_act_inst_start` ON `act_hi_actinst` (start_time_);

CREATE INDEX `act_idx_hi_detail_act_inst` ON `act_hi_detail` (act_inst_id_);

CREATE INDEX `act_idx_hi_detail_name` ON `act_hi_detail` (name_);

CREATE INDEX `act_idx_hi_detail_proc_inst` ON `act_hi_detail` (proc_inst_id_);

CREATE INDEX `act_idx_hi_detail_task_id` ON `act_hi_detail` (task_id_);

CREATE INDEX `act_idx_hi_detail_time` ON `act_hi_detail` (time_);

CREATE INDEX `act_idx_hi_ent_lnk_ref_scope` ON `act_hi_entitylink` (ref_scope_id_, ref_scope_type_, link_type_);

CREATE INDEX `act_idx_hi_ent_lnk_root_scope` ON `act_hi_entitylink` (root_scope_id_, root_scope_type_, link_type_);

CREATE INDEX `act_idx_hi_ent_lnk_scope` ON `act_hi_entitylink` (scope_id_, scope_type_, link_type_);

CREATE INDEX `act_idx_hi_ent_lnk_scope_def` ON `act_hi_entitylink` (scope_definition_id_, scope_type_, link_type_);

CREATE INDEX `act_idx_hi_ident_lnk_procinst` ON `act_hi_identitylink` (proc_inst_id_);

CREATE INDEX `act_idx_hi_ident_lnk_scope` ON `act_hi_identitylink` (scope_id_, scope_type_);

CREATE INDEX `act_idx_hi_ident_lnk_scope_def` ON `act_hi_identitylink` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_hi_ident_lnk_sub_scope` ON `act_hi_identitylink` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_hi_ident_lnk_task` ON `act_hi_identitylink` (task_id_);

CREATE INDEX `act_idx_hi_ident_lnk_user` ON `act_hi_identitylink` (user_id_);

CREATE INDEX `act_idx_hi_pro_i_buskey` ON `act_hi_procinst` (business_key_);

CREATE INDEX `act_idx_hi_pro_inst_end` ON `act_hi_procinst` (end_time_);

CREATE INDEX `act_idx_hi_pro_super_procinst` ON `act_hi_procinst` (super_process_instance_id_);

CREATE INDEX `act_idx_hi_procvar_exe` ON `act_hi_varinst` (execution_id_);

CREATE INDEX `act_idx_hi_procvar_name_type` ON `act_hi_varinst` (name_, var_type_);

CREATE INDEX `act_idx_hi_procvar_proc_inst` ON `act_hi_varinst` (proc_inst_id_);

CREATE INDEX `act_idx_hi_procvar_task_id` ON `act_hi_varinst` (task_id_);

CREATE INDEX `act_idx_hi_task_inst_procinst` ON `act_hi_taskinst` (proc_inst_id_);

CREATE INDEX `act_idx_hi_task_scope` ON `act_hi_taskinst` (scope_id_, scope_type_);

CREATE INDEX `act_idx_hi_task_scope_def` ON `act_hi_taskinst` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_hi_task_sub_scope` ON `act_hi_taskinst` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_hi_var_scope_id_type` ON `act_hi_varinst` (scope_id_, scope_type_);

CREATE INDEX `act_idx_hi_var_sub_id_type` ON `act_hi_varinst` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_ident_lnk_group` ON `act_ru_identitylink` (group_id_);

CREATE INDEX `act_idx_ident_lnk_scope` ON `act_ru_identitylink` (scope_id_, scope_type_);

CREATE INDEX `act_idx_ident_lnk_scope_def` ON `act_ru_identitylink` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_ident_lnk_sub_scope` ON `act_ru_identitylink` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_ident_lnk_user` ON `act_ru_identitylink` (user_id_);

CREATE INDEX `act_idx_idl_procinst` ON `act_ru_identitylink` (proc_inst_id_);

CREATE INDEX `act_idx_job_correlation_id` ON `act_ru_job` (correlation_id_);

CREATE INDEX `act_idx_job_custom_values_id` ON `act_ru_job` (custom_values_id_);

CREATE INDEX `act_idx_job_exception_stack_id` ON `act_ru_job` (exception_stack_id_);

CREATE INDEX `act_idx_job_execution_id` ON `act_ru_job` (execution_id_);

CREATE INDEX `act_idx_job_proc_def_id` ON `act_ru_job` (proc_def_id_);

CREATE INDEX `act_idx_job_process_instance_id` ON `act_ru_job` (process_instance_id_);

CREATE INDEX `act_idx_job_scope` ON `act_ru_job` (scope_id_, scope_type_);

CREATE INDEX `act_idx_job_scope_def` ON `act_ru_job` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_job_sub_scope` ON `act_ru_job` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_memb_group` ON `act_id_membership` (group_id_);

CREATE INDEX `act_idx_memb_user` ON `act_id_membership` (user_id_);

CREATE INDEX `act_idx_model_deployment` ON `act_re_model` (deployment_id_);

CREATE INDEX `act_idx_model_source` ON `act_re_model` (editor_source_value_id_);

CREATE INDEX `act_idx_model_source_extra` ON `act_re_model` (editor_source_extra_value_id_);

CREATE INDEX `act_idx_priv_group` ON `act_id_priv_mapping` (group_id_);

CREATE INDEX `act_idx_priv_mapping` ON `act_id_priv_mapping` (priv_id_);

CREATE INDEX `act_idx_priv_user` ON `act_id_priv_mapping` (user_id_);

CREATE INDEX `act_idx_procdef_info_json` ON `act_procdef_info` (info_json_id_);

CREATE INDEX `act_idx_procdef_info_proc` ON `act_procdef_info` (proc_def_id_);

CREATE INDEX `act_idx_ru_acti_end` ON `act_ru_actinst` (end_time_);

CREATE INDEX `act_idx_ru_acti_exec` ON `act_ru_actinst` (execution_id_);

CREATE INDEX `act_idx_ru_acti_exec_act` ON `act_ru_actinst` (execution_id_, act_id_);

CREATE INDEX `act_idx_ru_acti_proc` ON `act_ru_actinst` (proc_inst_id_);

CREATE INDEX `act_idx_ru_acti_proc_act` ON `act_ru_actinst` (proc_inst_id_, act_id_);

CREATE INDEX `act_idx_ru_acti_start` ON `act_ru_actinst` (start_time_);

CREATE INDEX `act_idx_ru_acti_task` ON `act_ru_actinst` (task_id_);

CREATE INDEX `act_idx_ru_var_scope_id_type` ON `act_ru_variable` (scope_id_, scope_type_);

CREATE INDEX `act_idx_ru_var_sub_id_type` ON `act_ru_variable` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_sjob_scope` ON `act_ru_suspended_job` (scope_id_, scope_type_);

CREATE INDEX `act_idx_sjob_scope_def` ON `act_ru_suspended_job` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_sjob_sub_scope` ON `act_ru_suspended_job` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_suspended_job_correlation_id` ON `act_ru_suspended_job` (correlation_id_);

CREATE INDEX `act_idx_suspended_job_custom_values_id` ON `act_ru_suspended_job` (custom_values_id_);

CREATE INDEX `act_idx_suspended_job_exception_stack_id` ON `act_ru_suspended_job` (exception_stack_id_);

CREATE INDEX `act_idx_suspended_job_execution_id` ON `act_ru_suspended_job` (execution_id_);

CREATE INDEX `act_idx_suspended_job_proc_def_id` ON `act_ru_suspended_job` (proc_def_id_);

CREATE INDEX `act_idx_suspended_job_process_instance_id` ON `act_ru_suspended_job` (process_instance_id_);

CREATE INDEX `act_idx_task_create` ON `act_ru_task` (create_time_);

CREATE INDEX `act_idx_task_exec` ON `act_ru_task` (execution_id_);

CREATE INDEX `act_idx_task_procdef` ON `act_ru_task` (proc_def_id_);

CREATE INDEX `act_idx_task_procinst` ON `act_ru_task` (proc_inst_id_);

CREATE INDEX `act_idx_task_scope` ON `act_ru_task` (scope_id_, scope_type_);

CREATE INDEX `act_idx_task_scope_def` ON `act_ru_task` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_task_sub_scope` ON `act_ru_task` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_timer_job_correlation_id` ON `act_ru_timer_job` (correlation_id_);

CREATE INDEX `act_idx_timer_job_custom_values_id` ON `act_ru_timer_job` (custom_values_id_);

CREATE INDEX `act_idx_timer_job_duedate` ON `act_ru_timer_job` (duedate_);

CREATE INDEX `act_idx_timer_job_exception_stack_id` ON `act_ru_timer_job` (exception_stack_id_);

CREATE INDEX `act_idx_timer_job_execution_id` ON `act_ru_timer_job` (execution_id_);

CREATE INDEX `act_idx_timer_job_proc_def_id` ON `act_ru_timer_job` (proc_def_id_);

CREATE INDEX `act_idx_timer_job_process_instance_id` ON `act_ru_timer_job` (process_instance_id_);

CREATE INDEX `act_idx_tjob_scope` ON `act_ru_timer_job` (scope_id_, scope_type_);

CREATE INDEX `act_idx_tjob_scope_def` ON `act_ru_timer_job` (scope_definition_id_, scope_type_);

CREATE INDEX `act_idx_tjob_sub_scope` ON `act_ru_timer_job` (sub_scope_id_, scope_type_);

CREATE INDEX `act_idx_tskass_task` ON `act_ru_identitylink` (task_id_);

CREATE INDEX `act_idx_var_bytearray` ON `act_ru_variable` (bytearray_id_);

CREATE INDEX `act_idx_var_exe` ON `act_ru_variable` (execution_id_);

CREATE INDEX `act_idx_var_procinst` ON `act_ru_variable` (proc_inst_id_);

CREATE INDEX `act_idx_variable_task_id` ON `act_ru_variable` (task_id_);

CREATE INDEX `flw_idx_batch_part` ON `flw_ru_batch_part` (batch_id_);

CREATE INDEX `flw_idx_event_rsrc_dpl` ON `flw_event_resource` (deployment_id_);

CREATE INDEX `idx_infra_api_access_log_01` ON `infra_api_access_log` (create_time);

CREATE INDEX `idx_infra_api_error_log_01` ON `infra_api_error_log` (create_time);

CREATE INDEX `idx_infra_codegen_column_01` ON `infra_codegen_column` (table_id);

CREATE INDEX `idx_infra_config_01` ON `infra_config` (config_key);

CREATE INDEX `idx_infra_file_content_01` ON `infra_file_content` (config_id, path);

CREATE INDEX `idx_infra_job_log_01` ON `infra_job_log` (job_id);

CREATE INDEX `idx_infra_job_log_02` ON `infra_job_log` (create_time);

CREATE INDEX `idx_system_login_log_01` ON `system_login_log` (username);

CREATE INDEX `idx_system_login_log_02` ON `system_login_log` (create_time);

CREATE INDEX `idx_system_notify_message_01` ON `system_notify_message` (user_id, user_type, read_status);

CREATE INDEX `idx_system_oauth2_access_token_01` ON `system_oauth2_access_token` (access_token);

CREATE INDEX `idx_system_oauth2_access_token_02` ON `system_oauth2_access_token` (refresh_token);

CREATE INDEX `idx_system_oauth2_approve_01` ON `system_oauth2_approve` (user_id, user_type, client_id);

CREATE INDEX `idx_system_oauth2_client_01` ON `system_oauth2_client` (client_id);

CREATE INDEX `idx_system_oauth2_code_01` ON `system_oauth2_code` (code);

CREATE INDEX `idx_system_oauth2_refresh_token_01` ON `system_oauth2_refresh_token` (refresh_token);

CREATE INDEX `idx_system_operate_log_01` ON `system_operate_log` (user_id);

CREATE INDEX `idx_system_operate_log_02` ON `system_operate_log` (create_time);

CREATE INDEX `idx_system_role_menu_01` ON `system_role_menu` (role_id);

CREATE INDEX `idx_system_sms_code_01` ON `system_sms_code` (mobile);

CREATE INDEX `idx_system_social_user_01` ON `system_social_user` (type, openid);

CREATE INDEX `idx_system_social_user_02` ON `system_social_user` (type, code, state);

CREATE INDEX `idx_system_social_user_bind_01` ON `system_social_user_bind` (user_type, social_user_id);

CREATE INDEX `idx_system_user_role_01` ON `system_user_role` (user_id);

CREATE INDEX `idx_system_users_01` ON `system_users` (username);

CREATE INDEX `idx_system_users_02` ON `system_users` (mobile);

CREATE INDEX `idx_system_users_03` ON `system_users` (email);

CREATE INDEX `idx_system_users_04` ON `system_users` (dept_id);

-- ---------- 字段/表注释（按需执行，不影响结构） ----------
-- ALTER TABLE `dual` COMMENT='数据库连接的表';
-- ALTER TABLE `infra_api_access_log` COMMENT='API 访问日志表';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `id` COMMENT '日志主键';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `trace_id` COMMENT '链路追踪编号';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `application_name` COMMENT '应用名';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `request_method` COMMENT '请求方法名';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `request_url` COMMENT '请求地址';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `request_params` COMMENT '请求参数';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `response_body` COMMENT '响应结果';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `user_ip` COMMENT '用户 IP';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `user_agent` COMMENT '浏览器 UA';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `operate_module` COMMENT '操作模块';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `operate_name` COMMENT '操作名';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `operate_type` COMMENT '操作分类';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `begin_time` COMMENT '开始请求时间';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `end_time` COMMENT '结束请求时间';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `duration` COMMENT '执行时长';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `result_code` COMMENT '结果码';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `result_msg` COMMENT '结果提示';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_api_access_log` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `infra_api_error_log` COMMENT='系统异常日志';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `trace_id` COMMENT '链路追踪编号';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `application_name` COMMENT '应用名';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `request_method` COMMENT '请求方法名';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `request_url` COMMENT '请求地址';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `request_params` COMMENT '请求参数';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `user_ip` COMMENT '用户 IP';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `user_agent` COMMENT '浏览器 UA';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_time` COMMENT '异常发生时间';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_name` COMMENT '异常名';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_message` COMMENT '异常导致的消息';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_root_cause_message` COMMENT '异常导致的根消息';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_stack_trace` COMMENT '异常的栈轨迹';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_class_name` COMMENT '异常发生的类全名';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_file_name` COMMENT '异常发生的类文件';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_method_name` COMMENT '异常发生的方法名';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `exception_line_number` COMMENT '异常发生的方法所在行';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `process_status` COMMENT '处理状态';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `process_time` COMMENT '处理时间';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `process_user_id` COMMENT '处理用户编号';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_api_error_log` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `infra_codegen_column` COMMENT='代码生成表字段定义';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `table_id` COMMENT '表编号';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `column_name` COMMENT '字段名';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `data_type` COMMENT '字段类型';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `column_comment` COMMENT '字段描述';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `nullable` COMMENT '是否允许为空';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `primary_key` COMMENT '是否主键';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `ordinal_position` COMMENT '排序';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `java_type` COMMENT 'Java 属性类型';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `java_field` COMMENT 'Java 属性名';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `dict_type` COMMENT '字典类型';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `example` COMMENT '数据示例';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `create_operation` COMMENT '是否为 Create 创建操作的字段';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `update_operation` COMMENT '是否为 Update 更新操作的字段';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `list_operation` COMMENT '是否为 List 查询操作的字段';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `list_operation_condition` COMMENT 'List 查询操作的条件类型';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `list_operation_result` COMMENT '是否为 List 查询操作的返回字段';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `html_type` COMMENT '显示类型';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_codegen_column` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_codegen_table` COMMENT='代码生成表定义';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `data_source_config_id` COMMENT '数据源配置的编号';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `scene` COMMENT '生成场景';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `table_name` COMMENT '表名称';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `table_comment` COMMENT '表描述';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `module_name` COMMENT '模块名';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `business_name` COMMENT '业务名';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `class_name` COMMENT '类名称';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `class_comment` COMMENT '类描述';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `author` COMMENT '作者';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `template_type` COMMENT '模板类型';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `front_type` COMMENT '前端类型';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `parent_menu_id` COMMENT '父菜单编号';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `master_table_id` COMMENT '主表的编号';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `sub_join_column_id` COMMENT '子表关联主表的字段编号';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `sub_join_many` COMMENT '主表与子表是否一对多';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `tree_parent_column_id` COMMENT '树表的父字段编号';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `tree_name_column_id` COMMENT '树表的名字字段编号';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_codegen_table` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_config` COMMENT='参数配置表';
-- ALTER TABLE `infra_config` MODIFY COLUMN `id` COMMENT '参数主键';
-- ALTER TABLE `infra_config` MODIFY COLUMN `category` COMMENT '参数分组';
-- ALTER TABLE `infra_config` MODIFY COLUMN `type` COMMENT '参数类型';
-- ALTER TABLE `infra_config` MODIFY COLUMN `name` COMMENT '参数名称';
-- ALTER TABLE `infra_config` MODIFY COLUMN `config_key` COMMENT '参数键名';
-- ALTER TABLE `infra_config` MODIFY COLUMN `value` COMMENT '参数键值';
-- ALTER TABLE `infra_config` MODIFY COLUMN `visible` COMMENT '是否可见';
-- ALTER TABLE `infra_config` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `infra_config` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_config` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_config` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_config` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_config` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_data_source_config` COMMENT='数据源配置表';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `id` COMMENT '主键编号';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `name` COMMENT '参数名称';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `url` COMMENT '数据源连接';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `username` COMMENT '用户名';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `password` COMMENT '密码';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_data_source_config` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_file` COMMENT='文件表';
-- ALTER TABLE `infra_file` MODIFY COLUMN `id` COMMENT '文件编号';
-- ALTER TABLE `infra_file` MODIFY COLUMN `config_id` COMMENT '配置编号';
-- ALTER TABLE `infra_file` MODIFY COLUMN `name` COMMENT '文件名';
-- ALTER TABLE `infra_file` MODIFY COLUMN `path` COMMENT '文件路径';
-- ALTER TABLE `infra_file` MODIFY COLUMN `url` COMMENT '文件 URL';
-- ALTER TABLE `infra_file` MODIFY COLUMN `type` COMMENT '文件类型';
-- ALTER TABLE `infra_file` MODIFY COLUMN `size` COMMENT '文件大小';
-- ALTER TABLE `infra_file` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_file` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_file` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_file` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_file` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_file_config` COMMENT='文件配置表';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `name` COMMENT '配置名';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `storage` COMMENT '存储器';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `master` COMMENT '是否为主配置';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `config` COMMENT '存储配置';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_file_config` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_file_content` COMMENT='文件表';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `config_id` COMMENT '配置编号';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `path` COMMENT '文件路径';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `content` COMMENT '文件内容';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_file_content` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_job` COMMENT='定时任务表';
-- ALTER TABLE `infra_job` MODIFY COLUMN `id` COMMENT '任务编号';
-- ALTER TABLE `infra_job` MODIFY COLUMN `name` COMMENT '任务名称';
-- ALTER TABLE `infra_job` MODIFY COLUMN `status` COMMENT '任务状态';
-- ALTER TABLE `infra_job` MODIFY COLUMN `handler_name` COMMENT '处理器的名字';
-- ALTER TABLE `infra_job` MODIFY COLUMN `handler_param` COMMENT '处理器的参数';
-- ALTER TABLE `infra_job` MODIFY COLUMN `cron_expression` COMMENT 'CRON 表达式';
-- ALTER TABLE `infra_job` MODIFY COLUMN `retry_count` COMMENT '重试次数';
-- ALTER TABLE `infra_job` MODIFY COLUMN `retry_interval` COMMENT '重试间隔';
-- ALTER TABLE `infra_job` MODIFY COLUMN `monitor_timeout` COMMENT '监控超时时间';
-- ALTER TABLE `infra_job` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_job` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_job` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_job` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_job` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `infra_job_log` COMMENT='定时任务日志表';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `id` COMMENT '日志编号';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `job_id` COMMENT '任务编号';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `handler_name` COMMENT '处理器的名字';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `handler_param` COMMENT '处理器的参数';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `execute_index` COMMENT '第几次执行';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `begin_time` COMMENT '开始执行时间';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `end_time` COMMENT '结束执行时间';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `duration` COMMENT '执行时长';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `status` COMMENT '任务状态';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `result` COMMENT '结果数据';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `infra_job_log` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_dept` COMMENT='部门表';
-- ALTER TABLE `system_dept` MODIFY COLUMN `id` COMMENT '部门id';
-- ALTER TABLE `system_dept` MODIFY COLUMN `name` COMMENT '部门名称';
-- ALTER TABLE `system_dept` MODIFY COLUMN `parent_id` COMMENT '父部门id';
-- ALTER TABLE `system_dept` MODIFY COLUMN `sort` COMMENT '显示顺序';
-- ALTER TABLE `system_dept` MODIFY COLUMN `leader_user_id` COMMENT '负责人';
-- ALTER TABLE `system_dept` MODIFY COLUMN `phone` COMMENT '联系电话';
-- ALTER TABLE `system_dept` MODIFY COLUMN `email` COMMENT '邮箱';
-- ALTER TABLE `system_dept` MODIFY COLUMN `status` COMMENT '部门状态（0正常 1停用）';
-- ALTER TABLE `system_dept` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_dept` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_dept` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_dept` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_dept` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_dept` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_dict_data` COMMENT='字典数据表';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `id` COMMENT '字典编码';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `sort` COMMENT '字典排序';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `label` COMMENT '字典标签';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `value` COMMENT '字典键值';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `dict_type` COMMENT '字典类型';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `status` COMMENT '状态（0正常 1停用）';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `color_type` COMMENT '颜色类型';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `css_class` COMMENT 'css 样式';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_dict_data` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_dict_type` COMMENT='字典类型表';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `id` COMMENT '字典主键';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `name` COMMENT '字典名称';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `type` COMMENT '字典类型';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `status` COMMENT '状态（0正常 1停用）';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_dict_type` MODIFY COLUMN `deleted_time` COMMENT '删除时间';
-- ALTER TABLE `system_login_log` COMMENT='系统访问记录';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `id` COMMENT '访问ID';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `log_type` COMMENT '日志类型';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `trace_id` COMMENT '链路追踪编号';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `username` COMMENT '用户账号';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `result` COMMENT '登陆结果';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `user_ip` COMMENT '用户 IP';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `user_agent` COMMENT '浏览器 UA';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_login_log` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_mail_account` COMMENT='邮箱账号表';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `id` COMMENT '主键';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `mail` COMMENT '邮箱';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `username` COMMENT '用户名';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `password` COMMENT '密码';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `host` COMMENT 'SMTP 服务器域名';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `port` COMMENT 'SMTP 服务器端口';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `ssl_enable` COMMENT '是否开启 SSL';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `starttls_enable` COMMENT '是否开启 STARTTLS';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_mail_account` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_mail_log` COMMENT='邮件日志表';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `to_mails` COMMENT '接收邮箱地址';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `cc_mails` COMMENT '抄送邮箱地址';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `bcc_mails` COMMENT '密送邮箱地址';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `account_id` COMMENT '邮箱账号编号';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `from_mail` COMMENT '发送邮箱地址';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `template_id` COMMENT '模板编号';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `template_code` COMMENT '模板编码';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `template_nickname` COMMENT '模版发送人名称';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `template_title` COMMENT '邮件标题';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `template_content` COMMENT '邮件内容';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `template_params` COMMENT '邮件参数';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `send_status` COMMENT '发送状态';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `send_time` COMMENT '发送时间';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `send_message_id` COMMENT '发送返回的消息 ID';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `send_exception` COMMENT '发送异常';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_mail_log` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_mail_template` COMMENT='邮件模版表';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `name` COMMENT '模板名称';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `code` COMMENT '模板编码';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `account_id` COMMENT '发送的邮箱账号编号';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `nickname` COMMENT '发送人名称';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `title` COMMENT '模板标题';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `content` COMMENT '模板内容';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `params` COMMENT '参数数组';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `status` COMMENT '开启状态';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_mail_template` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_menu` COMMENT='菜单权限表';
-- ALTER TABLE `system_menu` MODIFY COLUMN `id` COMMENT '菜单ID';
-- ALTER TABLE `system_menu` MODIFY COLUMN `name` COMMENT '菜单名称';
-- ALTER TABLE `system_menu` MODIFY COLUMN `permission` COMMENT '权限标识';
-- ALTER TABLE `system_menu` MODIFY COLUMN `type` COMMENT '菜单类型';
-- ALTER TABLE `system_menu` MODIFY COLUMN `sort` COMMENT '显示顺序';
-- ALTER TABLE `system_menu` MODIFY COLUMN `parent_id` COMMENT '父菜单ID';
-- ALTER TABLE `system_menu` MODIFY COLUMN `path` COMMENT '路由地址';
-- ALTER TABLE `system_menu` MODIFY COLUMN `icon` COMMENT '菜单图标';
-- ALTER TABLE `system_menu` MODIFY COLUMN `component` COMMENT '组件路径';
-- ALTER TABLE `system_menu` MODIFY COLUMN `component_name` COMMENT '组件名';
-- ALTER TABLE `system_menu` MODIFY COLUMN `status` COMMENT '菜单状态';
-- ALTER TABLE `system_menu` MODIFY COLUMN `visible` COMMENT '是否可见';
-- ALTER TABLE `system_menu` MODIFY COLUMN `keep_alive` COMMENT '是否缓存';
-- ALTER TABLE `system_menu` MODIFY COLUMN `always_show` COMMENT '是否总是显示';
-- ALTER TABLE `system_menu` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_menu` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_menu` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_menu` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_menu` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_notice` COMMENT='通知公告表';
-- ALTER TABLE `system_notice` MODIFY COLUMN `id` COMMENT '公告ID';
-- ALTER TABLE `system_notice` MODIFY COLUMN `title` COMMENT '公告标题';
-- ALTER TABLE `system_notice` MODIFY COLUMN `content` COMMENT '公告内容';
-- ALTER TABLE `system_notice` MODIFY COLUMN `type` COMMENT '公告类型（1通知 2公告）';
-- ALTER TABLE `system_notice` MODIFY COLUMN `status` COMMENT '公告状态（0正常 1关闭）';
-- ALTER TABLE `system_notice` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_notice` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_notice` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_notice` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_notice` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_notice` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_notify_message` COMMENT='站内信消息表';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `id` COMMENT '用户ID';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `user_id` COMMENT '用户id';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `template_id` COMMENT '模版编号';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `template_code` COMMENT '模板编码';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `template_nickname` COMMENT '模版发送人名称';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `template_content` COMMENT '模版内容';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `template_type` COMMENT '模版类型';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `template_params` COMMENT '模版参数';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `read_status` COMMENT '是否已读';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `read_time` COMMENT '阅读时间';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_notify_message` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_notify_template` COMMENT='站内信模板表';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `id` COMMENT '主键';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `name` COMMENT '模板名称';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `code` COMMENT '模版编码';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `nickname` COMMENT '发送人名称';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `content` COMMENT '模版内容';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `type` COMMENT '类型';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `params` COMMENT '参数数组';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `status` COMMENT '状态';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_notify_template` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_oauth2_access_token` COMMENT='OAuth2 访问令牌';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `user_info` COMMENT '用户信息';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `access_token` COMMENT '访问令牌';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `refresh_token` COMMENT '刷新令牌';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `client_id` COMMENT '客户端编号';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `scopes` COMMENT '授权范围';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `expires_time` COMMENT '过期时间';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_oauth2_access_token` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_oauth2_approve` COMMENT='OAuth2 批准表';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `client_id` COMMENT '客户端编号';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `scope` COMMENT '授权范围';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `approved` COMMENT '是否接受';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `expires_time` COMMENT '过期时间';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_oauth2_approve` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_oauth2_client` COMMENT='OAuth2 客户端表';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `client_id` COMMENT '客户端编号';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `secret` COMMENT '客户端密钥';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `name` COMMENT '应用名';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `logo` COMMENT '应用图标';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `description` COMMENT '应用描述';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `status` COMMENT '状态';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `access_token_validity_seconds` COMMENT '访问令牌的有效期';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `refresh_token_validity_seconds` COMMENT '刷新令牌的有效期';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `redirect_uris` COMMENT '可重定向的 URI 地址';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `authorized_grant_types` COMMENT '授权类型';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `scopes` COMMENT '授权范围';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `auto_approve_scopes` COMMENT '自动通过的授权范围';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `authorities` COMMENT '权限';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `resource_ids` COMMENT '资源';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `additional_information` COMMENT '附加信息';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_oauth2_client` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_oauth2_code` COMMENT='OAuth2 授权码表';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `code` COMMENT '授权码';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `client_id` COMMENT '客户端编号';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `scopes` COMMENT '授权范围';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `expires_time` COMMENT '过期时间';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `redirect_uri` COMMENT '可重定向的 URI 地址';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `state` COMMENT '状态';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_oauth2_code` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_oauth2_refresh_token` COMMENT='OAuth2 刷新令牌';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `refresh_token` COMMENT '刷新令牌';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `client_id` COMMENT '客户端编号';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `scopes` COMMENT '授权范围';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `expires_time` COMMENT '过期时间';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_oauth2_refresh_token` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_operate_log` COMMENT='操作日志记录 V2 版本';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `id` COMMENT '日志主键';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `trace_id` COMMENT '链路追踪编号';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `type` COMMENT '操作模块类型';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `sub_type` COMMENT '操作名';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `biz_id` COMMENT '操作数据模块编号';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `action` COMMENT '操作内容';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `success` COMMENT '操作结果';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `extra` COMMENT '拓展字段';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `request_method` COMMENT '请求方法名';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `request_url` COMMENT '请求地址';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `user_ip` COMMENT '用户 IP';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `user_agent` COMMENT '浏览器 UA';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_operate_log` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_post` COMMENT='岗位信息表';
-- ALTER TABLE `system_post` MODIFY COLUMN `id` COMMENT '岗位ID';
-- ALTER TABLE `system_post` MODIFY COLUMN `code` COMMENT '岗位编码';
-- ALTER TABLE `system_post` MODIFY COLUMN `name` COMMENT '岗位名称';
-- ALTER TABLE `system_post` MODIFY COLUMN `sort` COMMENT '显示顺序';
-- ALTER TABLE `system_post` MODIFY COLUMN `status` COMMENT '状态（0正常 1停用）';
-- ALTER TABLE `system_post` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_post` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_post` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_post` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_post` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_post` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_post` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_role` COMMENT='角色信息表';
-- ALTER TABLE `system_role` MODIFY COLUMN `id` COMMENT '角色ID';
-- ALTER TABLE `system_role` MODIFY COLUMN `name` COMMENT '角色名称';
-- ALTER TABLE `system_role` MODIFY COLUMN `code` COMMENT '角色权限字符串';
-- ALTER TABLE `system_role` MODIFY COLUMN `sort` COMMENT '显示顺序';
-- ALTER TABLE `system_role` MODIFY COLUMN `data_scope` COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）';
-- ALTER TABLE `system_role` MODIFY COLUMN `data_scope_dept_ids` COMMENT '数据范围(指定部门数组)';
-- ALTER TABLE `system_role` MODIFY COLUMN `status` COMMENT '角色状态（0正常 1停用）';
-- ALTER TABLE `system_role` MODIFY COLUMN `type` COMMENT '角色类型';
-- ALTER TABLE `system_role` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_role` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_role` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_role` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_role` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_role` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_role` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_role_menu` COMMENT='角色和菜单关联表';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `id` COMMENT '自增编号';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `role_id` COMMENT '角色ID';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `menu_id` COMMENT '菜单ID';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_role_menu` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_sms_channel` COMMENT='短信渠道';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `signature` COMMENT '短信签名';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `code` COMMENT '渠道编码';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `status` COMMENT '开启状态';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `api_key` COMMENT '短信 API 的账号';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `api_secret` COMMENT '短信 API 的秘钥';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `callback_url` COMMENT '短信发送回调 URL';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_sms_channel` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_sms_code` COMMENT='手机验证码';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `mobile` COMMENT '手机号';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `code` COMMENT '验证码';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `create_ip` COMMENT '创建 IP';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `scene` COMMENT '发送场景';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `today_index` COMMENT '今日发送的第几条';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `used` COMMENT '是否使用';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `used_time` COMMENT '使用时间';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `used_ip` COMMENT '使用 IP';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_sms_code` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_sms_log` COMMENT='短信日志';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `channel_id` COMMENT '短信渠道编号';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `channel_code` COMMENT '短信渠道编码';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `template_id` COMMENT '模板编号';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `template_code` COMMENT '模板编码';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `template_type` COMMENT '短信类型';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `template_content` COMMENT '短信内容';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `template_params` COMMENT '短信参数';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `api_template_id` COMMENT '短信 API 的模板编号';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `mobile` COMMENT '手机号';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `send_status` COMMENT '发送状态';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `send_time` COMMENT '发送时间';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `api_send_code` COMMENT '短信 API 发送结果的编码';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `api_send_msg` COMMENT '短信 API 发送失败的提示';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `api_request_id` COMMENT '短信 API 发送返回的唯一请求 ID';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `api_serial_no` COMMENT '短信 API 发送返回的序号';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `receive_status` COMMENT '接收状态';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `receive_time` COMMENT '接收时间';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `api_receive_code` COMMENT 'API 接收结果的编码';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `api_receive_msg` COMMENT 'API 接收结果的说明';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_sms_log` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_sms_template` COMMENT='短信模板';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `type` COMMENT '模板类型';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `status` COMMENT '开启状态';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `code` COMMENT '模板编码';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `name` COMMENT '模板名称';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `content` COMMENT '模板内容';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `params` COMMENT '参数数组';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `api_template_id` COMMENT '短信 API 的模板编号';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `channel_id` COMMENT '短信渠道编号';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `channel_code` COMMENT '短信渠道编码';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_sms_template` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_social_client` COMMENT='社交客户端表';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `id` COMMENT '编号';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `name` COMMENT '应用名';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `social_type` COMMENT '社交平台的类型';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `client_id` COMMENT '客户端编号';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `client_secret` COMMENT '客户端密钥';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `agent_id` COMMENT '代理编号';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `public_key` COMMENT 'publicKey 公钥';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `status` COMMENT '状态';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_social_client` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_social_user` COMMENT='社交用户表';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `id` COMMENT '主键(自增策略)';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `type` COMMENT '社交平台的类型';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `openid` COMMENT '社交 openid';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `token` COMMENT '社交 token';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `raw_token_info` COMMENT '原始 Token 数据，一般是 JSON 格式';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `nickname` COMMENT '用户昵称';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `avatar` COMMENT '用户头像';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `raw_user_info` COMMENT '原始用户数据，一般是 JSON 格式';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `code` COMMENT '最后一次的认证 code';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `state` COMMENT '最后一次的认证 state';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_social_user` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_social_user_bind` COMMENT='社交绑定表';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `id` COMMENT '主键(自增策略)';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `user_id` COMMENT '用户编号';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `user_type` COMMENT '用户类型';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `social_type` COMMENT '社交平台的类型';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `social_user_id` COMMENT '社交用户的编号';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_social_user_bind` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_tenant` COMMENT='租户表';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `id` COMMENT '租户编号';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `name` COMMENT '租户名';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `contact_user_id` COMMENT '联系人的用户编号';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `contact_name` COMMENT '联系人';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `contact_mobile` COMMENT '联系手机';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `status` COMMENT '租户状态';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `websites` COMMENT '绑定域名数组';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `package_id` COMMENT '租户套餐编号';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `expire_time` COMMENT '过期时间';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `account_count` COMMENT '账号数量';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_tenant` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_tenant_package` COMMENT='租户套餐表';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `id` COMMENT '套餐编号';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `name` COMMENT '套餐名';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `status` COMMENT '租户状态（0正常 1停用）';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `menu_ids` COMMENT '关联的菜单编号';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_tenant_package` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_user_post` COMMENT='用户岗位表';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `id` COMMENT 'id';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `user_id` COMMENT '用户ID';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `post_id` COMMENT '岗位ID';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_user_post` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_user_role` COMMENT='用户和角色关联表';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `id` COMMENT '自增编号';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `user_id` COMMENT '用户ID';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `role_id` COMMENT '角色ID';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_user_role` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `system_users` COMMENT='用户信息表';
-- ALTER TABLE `system_users` MODIFY COLUMN `id` COMMENT '用户ID';
-- ALTER TABLE `system_users` MODIFY COLUMN `username` COMMENT '用户账号';
-- ALTER TABLE `system_users` MODIFY COLUMN `password` COMMENT '密码';
-- ALTER TABLE `system_users` MODIFY COLUMN `nickname` COMMENT '用户昵称';
-- ALTER TABLE `system_users` MODIFY COLUMN `remark` COMMENT '备注';
-- ALTER TABLE `system_users` MODIFY COLUMN `dept_id` COMMENT '部门ID';
-- ALTER TABLE `system_users` MODIFY COLUMN `post_ids` COMMENT '岗位编号数组';
-- ALTER TABLE `system_users` MODIFY COLUMN `email` COMMENT '用户邮箱';
-- ALTER TABLE `system_users` MODIFY COLUMN `mobile` COMMENT '手机号码';
-- ALTER TABLE `system_users` MODIFY COLUMN `sex` COMMENT '用户性别';
-- ALTER TABLE `system_users` MODIFY COLUMN `avatar` COMMENT '头像地址';
-- ALTER TABLE `system_users` MODIFY COLUMN `status` COMMENT '帐号状态（0正常 1停用）';
-- ALTER TABLE `system_users` MODIFY COLUMN `login_ip` COMMENT '最后登录IP';
-- ALTER TABLE `system_users` MODIFY COLUMN `login_date` COMMENT '最后登录时间';
-- ALTER TABLE `system_users` MODIFY COLUMN `creator` COMMENT '创建者';
-- ALTER TABLE `system_users` MODIFY COLUMN `create_time` COMMENT '创建时间';
-- ALTER TABLE `system_users` MODIFY COLUMN `updater` COMMENT '更新者';
-- ALTER TABLE `system_users` MODIFY COLUMN `update_time` COMMENT '更新时间';
-- ALTER TABLE `system_users` MODIFY COLUMN `deleted` COMMENT '是否删除';
-- ALTER TABLE `system_users` MODIFY COLUMN `tenant_id` COMMENT '租户编号';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"client_message_id"` COMMENT '客户端消息编号';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"sender_id"` COMMENT '发送人编号';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"receiver_id"` COMMENT '接收人编号';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"type"` COMMENT '消息类型';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"content"` COMMENT '消息内容';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"status"` COMMENT '消息状态';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"receipt_status"` COMMENT '回执状态';
-- ALTER TABLE `"im_private_message"` MODIFY COLUMN `"send_time"` COMMENT '发送时间';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"client_message_id"` COMMENT '客户端消息编号';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"sender_id"` COMMENT '发送人编号';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"group_id"` COMMENT '群编号';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"type"` COMMENT '消息类型';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"content"` COMMENT '消息内容';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"status"` COMMENT '消息状态';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"send_time"` COMMENT '发送时间';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"receiver_user_ids"` COMMENT '定向接收用户编号列表';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"at_user_ids"` COMMENT '@ 目标用户编号列表';
-- ALTER TABLE `"im_group_message"` MODIFY COLUMN `"receipt_status"` COMMENT '回执状态';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"name"` COMMENT '群名称';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"owner_user_id"` COMMENT '群主用户编号';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"avatar"` COMMENT '群头像';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"notice"` COMMENT '群公告';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"banned"` COMMENT '是否封禁';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"banned_reason"` COMMENT '封禁原因';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"banned_time"` COMMENT '封禁时间';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"status"` COMMENT '群状态';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"dissolved_time"` COMMENT '解散时间';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"muted_all"` COMMENT '是否全群禁言';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"join_approval"` COMMENT '进群是否需群主 / 管理员审批；false 自由进群，true 需审批';
-- ALTER TABLE `"im_group"` MODIFY COLUMN `"pinned_message_ids"` COMMENT '群置顶消息编号列表，逗号分隔';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"group_id"` COMMENT '群编号';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"display_user_name"` COMMENT '组内显示名';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"group_remark"` COMMENT '群备注';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"silent"` COMMENT '是否免打扰';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"status"` COMMENT '成员状态';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"role"` COMMENT '成员角色：1=群主 2=管理员 3=普通成员';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"join_time"` COMMENT '入群时间';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"add_source"` COMMENT '加入来源';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"inviter_user_id"` COMMENT '邀请人用户编号；用户主动申请进群时为 NULL';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"quit_time"` COMMENT '退群时间';
-- ALTER TABLE `"im_group_member"` MODIFY COLUMN `"mute_end_time"` COMMENT '禁言到期时间';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"friend_user_id"` COMMENT '好友用户编号';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"silent"` COMMENT '是否免打扰';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"display_name"` COMMENT '好友展示备注（仅自己可见）';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"add_source"` COMMENT '添加来源';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"pinned"` COMMENT '是否置顶联系人';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"blocked"` COMMENT '是否拉黑';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"status"` COMMENT '好友状态';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"add_time"` COMMENT '添加好友时间';
-- ALTER TABLE `"im_friend"` MODIFY COLUMN `"delete_time"` COMMENT '删除好友时间';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"from_user_id"` COMMENT '发起方用户编号';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"to_user_id"` COMMENT '接收方用户编号';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"handle_result"` COMMENT '处理结果；0未处理；1同意；2拒绝';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"apply_content"` COMMENT '申请理由';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"handle_content"` COMMENT '处理理由';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"display_name"` COMMENT '发起方对接收方的备注';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"add_source"` COMMENT '添加来源';
-- ALTER TABLE `"im_friend_request"` MODIFY COLUMN `"handle_time"` COMMENT '处理时间';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"group_id"` COMMENT '群编号';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"user_id"` COMMENT '申请人 / 被邀请人用户编号';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"inviter_user_id"` COMMENT '邀请人用户编号；NULL=主动申请；非NULL=被邀请待审批';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"apply_content"` COMMENT '申请理由';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"add_source"` COMMENT '加入来源';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"handle_result"` COMMENT '处理结果；0未处理；1同意；2拒绝';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"handle_user_id"` COMMENT '处理人用户编号';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"handle_content"` COMMENT '处理理由';
-- ALTER TABLE `"im_group_request"` MODIFY COLUMN `"handle_time"` COMMENT '处理时间';
-- ALTER TABLE `"im_face_pack"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_face_pack"` MODIFY COLUMN `"name"` COMMENT '表情包名称';
-- ALTER TABLE `"im_face_pack"` MODIFY COLUMN `"icon"` COMMENT '表情包图标（面板底部 tab 显示）';
-- ALTER TABLE `"im_face_pack"` MODIFY COLUMN `"sort"` COMMENT '排序';
-- ALTER TABLE `"im_face_pack"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"pack_id"` COMMENT '所属表情包编号';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"url"` COMMENT '表情图 URL';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"name"` COMMENT '表情名（可选；如「狗头」「捂脸」）';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"width"` COMMENT '渲染宽度（像素）';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"height"` COMMENT '渲染高度（像素）';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"sort"` COMMENT '排序';
-- ALTER TABLE `"im_face_pack_item"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"room"` COMMENT '业务通话编号';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"conversation_type"` COMMENT '会话类型';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"media_type"` COMMENT '媒体类型';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"inviter_user_id"` COMMENT '发起人用户编号';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"group_id"` COMMENT '群编号';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"status"` COMMENT '通话状态';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"end_reason"` COMMENT '结束原因';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"start_time"` COMMENT '发起时间';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"accept_time"` COMMENT '接通时间';
-- ALTER TABLE `"im_rtc_call"` MODIFY COLUMN `"end_time"` COMMENT '结束时间';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"call_id"` COMMENT '通话编号';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"room"` COMMENT '业务通话编号';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"user_id"` COMMENT '参与者用户编号';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"role"` COMMENT '参与角色';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"status"` COMMENT '参与状态';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"invite_time"` COMMENT '被邀请时间';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"accept_time"` COMMENT '接听时间';
-- ALTER TABLE `"im_rtc_participant"` MODIFY COLUMN `"leave_time"` COMMENT '离开时间';
-- ALTER TABLE `"im_face_user_item"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_face_user_item"` MODIFY COLUMN `"user_id"` COMMENT '所属用户编号';
-- ALTER TABLE `"im_face_user_item"` MODIFY COLUMN `"url"` COMMENT '表情图 URL';
-- ALTER TABLE `"im_face_user_item"` MODIFY COLUMN `"name"` COMMENT '表情名（可选）';
-- ALTER TABLE `"im_face_user_item"` MODIFY COLUMN `"width"` COMMENT '渲染宽度（像素）';
-- ALTER TABLE `"im_face_user_item"` MODIFY COLUMN `"height"` COMMENT '渲染高度（像素）';
-- ALTER TABLE `"im_face_user_item"` MODIFY COLUMN `"sort"` COMMENT '排序';
-- ALTER TABLE `"im_channel"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_channel"` MODIFY COLUMN `"code"` COMMENT '频道业务码；唯一';
-- ALTER TABLE `"im_channel"` MODIFY COLUMN `"name"` COMMENT '频道名称';
-- ALTER TABLE `"im_channel"` MODIFY COLUMN `"avatar"` COMMENT '频道头像';
-- ALTER TABLE `"im_channel"` MODIFY COLUMN `"sort"` COMMENT '排序';
-- ALTER TABLE `"im_channel"` MODIFY COLUMN `"status"` COMMENT '状态；0 启用 1 停用';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"channel_id"` COMMENT '频道编号';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"type"` COMMENT '内容类型；1 站内富文本 2 外链';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"title"` COMMENT '标题';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"cover_url"` COMMENT '封面图';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"summary"` COMMENT '摘要';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"content"` COMMENT '正文；富文本 HTML';
-- ALTER TABLE `"im_channel_material"` MODIFY COLUMN `"url"` COMMENT '跳转链接；为空时点击在客户端内置详情页拉 content；非空则跳 url';
-- ALTER TABLE `"im_channel_message"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_channel_message"` MODIFY COLUMN `"channel_id"` COMMENT '频道编号；冗余 im_channel_material.channel_id 便于检索';
-- ALTER TABLE `"im_channel_message"` MODIFY COLUMN `"material_id"` COMMENT '关联素材编号';
-- ALTER TABLE `"im_channel_message"` MODIFY COLUMN `"type"` COMMENT '消息类型';
-- ALTER TABLE `"im_channel_message"` MODIFY COLUMN `"content"` COMMENT '消息内容；推送时 payload JSON 快照；不含富文本正文';
-- ALTER TABLE `"im_channel_message"` MODIFY COLUMN `"receiver_user_ids"` COMMENT '接收人编号列表；逗号分隔；为空表示全员';
-- ALTER TABLE `"im_channel_message"` MODIFY COLUMN `"send_time"` COMMENT '发送时间';
-- ALTER TABLE `"im_conversation_read"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_conversation_read"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"im_conversation_read"` MODIFY COLUMN `"conversation_type"` COMMENT '会话类型';
-- ALTER TABLE `"im_conversation_read"` MODIFY COLUMN `"target_id"` COMMENT '目标编号';
-- ALTER TABLE `"im_conversation_read"` MODIFY COLUMN `"message_id"` COMMENT '最大已读消息编号';
-- ALTER TABLE `"im_conversation_read"` MODIFY COLUMN `"read_time"` COMMENT '最近已读时间';
-- ALTER TABLE `"im_sensitive_word"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"im_sensitive_word"` MODIFY COLUMN `"word"` COMMENT '敏感词';
-- ALTER TABLE `"im_sensitive_word"` MODIFY COLUMN `"status"` COMMENT '状态；0 启用 1 停用';
-- ALTER TABLE `"pay_app"` COMMENT='支付应用';
-- ALTER TABLE `"pay_channel"` COMMENT='支付渠道';
-- ALTER TABLE `"pay_order"` COMMENT='支付订单';
-- ALTER TABLE `"pay_order_extension"` COMMENT='支付订单拓展';
-- ALTER TABLE `"pay_refund"` COMMENT='退款订单';
-- ALTER TABLE `"pay_notify_task"` COMMENT='支付通知任务';
-- ALTER TABLE `"pay_notify_log"` COMMENT='支付通知日志';
-- ALTER TABLE `"pay_transfer"` COMMENT='转账单';
-- ALTER TABLE `"pay_wallet"` COMMENT='会员钱包';
-- ALTER TABLE `"pay_wallet_transaction"` COMMENT='会员钱包流水';
-- ALTER TABLE `"bpm_process_definition_info"` COMMENT='BPM 流程定义的拓信息';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"process_definition_id"` COMMENT '流程定义的编号';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"model_id"` COMMENT '流程模型的编号';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"model_type"` COMMENT '流程模型的类型';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"category"` COMMENT '流程分类的编码';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"icon"` COMMENT '图标';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"description"` COMMENT '描述';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"form_type"` COMMENT '表单类型';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"form_id"` COMMENT '动态表单编号';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"form_conf"` COMMENT '表单的配置';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"form_fields"` COMMENT '表单项的数组';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"form_custom_create_path"` COMMENT '自定义表单的提交路径，使用 Vue 的路由地址';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"form_custom_view_path"` COMMENT '自定义表单的查看路径，使用 Vue 的路由地址';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"simple_model"` COMMENT 'SIMPLE 设计器模型数据 json 格式';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"visible"` COMMENT '是否可见';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"sort"` COMMENT '排序值';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"start_dept_ids"` COMMENT '可发起部门编号数组';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"allow_cancel_running_process"` COMMENT '是否允许撤销审批中的申请';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"allow_withdraw_task"` COMMENT '是否允许审批人撤回任务';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"process_id_rule"` COMMENT '流程 ID 规则';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"auto_approval_type"` COMMENT '自动去重类型';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"title_setting"` COMMENT '标题设置';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"summary_setting"` COMMENT '摘要设置';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"process_before_trigger_setting"` COMMENT '流程前置通知设置';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"process_after_trigger_setting"` COMMENT '流程后置通知设置';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"task_before_trigger_setting"` COMMENT '任务前置通知设置';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"task_after_trigger_setting"` COMMENT '任务后置通知设置';
-- ALTER TABLE `"bpm_process_definition_info"` MODIFY COLUMN `"print_template_setting"` COMMENT '自定义打印模板设置';
-- ALTER TABLE `"bpm_process_instance_copy"` COMMENT='流程抄送 DO';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"start_user_id"` COMMENT '发起人 Id';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"process_instance_name"` COMMENT '流程名';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"process_instance_id"` COMMENT '流程实例的编号';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"process_definition_id"` COMMENT '流程实例的流程定义编号';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"category"` COMMENT '流程分类';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"activity_id"` COMMENT '流程活动的编号';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"activity_name"` COMMENT '流程活动的名字';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"task_id"` COMMENT '流程活动的编号';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"user_id"` COMMENT '用户编号（被抄送的用户编号）';
-- ALTER TABLE `"bpm_process_instance_copy"` MODIFY COLUMN `"reason"` COMMENT '抄送意见';
-- ALTER TABLE `"pay_demo_order"` COMMENT='示例订单';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"id"` COMMENT '订单编号，自增';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"spu_id"` COMMENT '商品编号';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"spu_name"` COMMENT '商品名称';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"price"` COMMENT '价格，单位：分';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"pay_status"` COMMENT '是否支付';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"pay_order_id"` COMMENT '支付订单编号';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"pay_time"` COMMENT '付款时间';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"pay_channel_code"` COMMENT '支付渠道';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"pay_refund_id"` COMMENT '支付退款单号';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"refund_price"` COMMENT '退款金额，单位：分';
-- ALTER TABLE `"pay_demo_order"` MODIFY COLUMN `"refund_time"` COMMENT '退款完成时间';
-- ALTER TABLE `"pay_demo_withdraw"` COMMENT='示例提现订单';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"id"` COMMENT '提现单编号，自增';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"subject"` COMMENT '提现标题';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"price"` COMMENT '提现金额，单位：分';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"user_account"` COMMENT '收款人账号';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"user_name"` COMMENT '收款人姓名';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"type"` COMMENT '提现方式';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"status"` COMMENT '提现状态';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"pay_transfer_id"` COMMENT '转账单编号';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"transfer_channel_code"` COMMENT '转账渠道';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"transfer_time"` COMMENT '转账成功时间';
-- ALTER TABLE `"pay_demo_withdraw"` MODIFY COLUMN `"transfer_error_msg"` COMMENT '转账错误提示';
-- ALTER TABLE `"pay_wallet_recharge"` COMMENT='会员钱包充值';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"wallet_id"` COMMENT '钱包编号';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"total_price"` COMMENT '用户实际到账余额';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"pay_price"` COMMENT '实际支付金额';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"bonus_price"` COMMENT '钱包赠送金额';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"package_id"` COMMENT '充值套餐编号';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"pay_status"` COMMENT '是否已支付';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"pay_order_id"` COMMENT '支付订单编号';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"pay_channel_code"` COMMENT '支付成功的支付渠道';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"pay_time"` COMMENT '订单支付时间';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"pay_refund_id"` COMMENT '支付退款单编号';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"refund_total_price"` COMMENT '退款金额，包含赠送金额';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"refund_pay_price"` COMMENT '退款支付金额';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"refund_bonus_price"` COMMENT '退款钱包赠送金额';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"refund_time"` COMMENT '退款时间';
-- ALTER TABLE `"pay_wallet_recharge"` MODIFY COLUMN `"refund_status"` COMMENT '退款状态';
-- ALTER TABLE `"pay_wallet_recharge_package"` COMMENT='会员钱包充值套餐 DO';
-- ALTER TABLE `"pay_wallet_recharge_package"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"pay_wallet_recharge_package"` MODIFY COLUMN `"name"` COMMENT '套餐名';
-- ALTER TABLE `"pay_wallet_recharge_package"` MODIFY COLUMN `"pay_price"` COMMENT '支付金额';
-- ALTER TABLE `"pay_wallet_recharge_package"` MODIFY COLUMN `"bonus_price"` COMMENT '赠送金额';
-- ALTER TABLE `"pay_wallet_recharge_package"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"mp_account"` COMMENT='公众号账号 DO';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"name"` COMMENT '公众号名称';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"account"` COMMENT '公众号账号';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appid';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"app_secret"` COMMENT '公众号密钥';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"token"` COMMENT '公众号token';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"aes_key"` COMMENT '消息加解密密钥';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"qr_code_url"` COMMENT '二维码图片 URL';
-- ALTER TABLE `"mp_account"` MODIFY COLUMN `"remark"` COMMENT '备注';
-- ALTER TABLE `"mp_auto_reply"` COMMENT='公众号消息自动回复 DO';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"id"` COMMENT '主键';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"account_id"` COMMENT '公众号账号的编号';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appId';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"type"` COMMENT '回复类型';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"request_keyword"` COMMENT '请求的关键字';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"request_match"` COMMENT '请求的关键字的匹配';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"request_message_type"` COMMENT '请求的消息类型';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_message_type"` COMMENT '回复的消息类型';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_content"` COMMENT '回复的消息内容';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_media_id"` COMMENT '回复的媒体 id';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_media_url"` COMMENT '回复的媒体 URL';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_title"` COMMENT '回复的标题';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_description"` COMMENT '回复的描述';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_thumb_media_id"` COMMENT '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_thumb_media_url"` COMMENT '回复的缩略图的媒体 URL';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_articles"` COMMENT '回复的图文消息';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_music_url"` COMMENT '回复的音乐链接';
-- ALTER TABLE `"mp_auto_reply"` MODIFY COLUMN `"response_hq_music_url"` COMMENT '回复的高质量音乐链接';
-- ALTER TABLE `"mp_material"` COMMENT='公众号素材 DO';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"id"` COMMENT '主键';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"account_id"` COMMENT '公众号账号的编号';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appId';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"media_id"` COMMENT '公众号素材 id';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"type"` COMMENT '文件类型';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"permanent"` COMMENT '是否永久';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"url"` COMMENT '文件服务器的 URL';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"name"` COMMENT '名字';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"mp_url"` COMMENT '公众号文件 URL';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"title"` COMMENT '视频素材的标题';
-- ALTER TABLE `"mp_material"` MODIFY COLUMN `"introduction"` COMMENT '视频素材的描述';
-- ALTER TABLE `"mp_menu"` COMMENT='公众号菜单 DO';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"account_id"` COMMENT '公众号账号的编号';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appId';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"name"` COMMENT '菜单名称';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"menu_key"` COMMENT '菜单标识';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"parent_id"` COMMENT '父菜单编号';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"type"` COMMENT '按钮类型';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"url"` COMMENT '网页链接';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"mini_program_app_id"` COMMENT '小程序的 appId';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"mini_program_page_path"` COMMENT '小程序的页面路径';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"article_id"` COMMENT '跳转图文的媒体编号';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_message_type"` COMMENT '消息类型';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_content"` COMMENT '回复的消息内容';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_media_id"` COMMENT '回复的媒体 id';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_media_url"` COMMENT '回复的媒体 URL';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_title"` COMMENT '回复的标题';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_description"` COMMENT '回复的描述';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_thumb_media_id"` COMMENT '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_thumb_media_url"` COMMENT '回复的缩略图的媒体 URL';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_articles"` COMMENT '回复的图文消息数组';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_music_url"` COMMENT '回复的音乐链接';
-- ALTER TABLE `"mp_menu"` MODIFY COLUMN `"reply_hq_music_url"` COMMENT '回复的高质量音乐链接';
-- ALTER TABLE `"mp_message"` COMMENT='公众号消息 DO';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"id"` COMMENT '主键';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"msg_id"` COMMENT '微信公众号消息 id';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"account_id"` COMMENT '公众号账号的 ID';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appid';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"user_id"` COMMENT '公众号粉丝的编号';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"openid"` COMMENT '公众号粉丝标志';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"type"` COMMENT '消息类型';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"send_from"` COMMENT '消息来源';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"content"` COMMENT '消息内容';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"media_id"` COMMENT '媒体文件的编号';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"media_url"` COMMENT '媒体文件的 URL';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"recognition"` COMMENT '语音识别后文本';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"format"` COMMENT '语音格式，如 amr，speex 等';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"title"` COMMENT '标题';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"description"` COMMENT '描述';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"thumb_media_id"` COMMENT '缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"thumb_media_url"` COMMENT '缩略图的媒体 URL';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"url"` COMMENT '点击图文消息跳转链接';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"location_x"` COMMENT '地理位置维度';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"location_y"` COMMENT '地理位置经度';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"scale"` COMMENT '地图缩放大小';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"label"` COMMENT '详细地址';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"articles"` COMMENT '图文消息数组';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"music_url"` COMMENT '音乐链接';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"hq_music_url"` COMMENT '高质量音乐链接';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"event"` COMMENT '事件类型';
-- ALTER TABLE `"mp_message"` MODIFY COLUMN `"event_key"` COMMENT '事件 Key';
-- ALTER TABLE `"mp_message_template"` COMMENT='公众号模版消息 DO';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"id"` COMMENT '主键';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"account_id"` COMMENT '公众号账号的编号';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appId';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"template_id"` COMMENT '公众号模板 ID';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"title"` COMMENT '标题';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"content"` COMMENT '模板内容';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"example"` COMMENT '模板示例';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"primary_industry"` COMMENT '模板所属行业的一级行业';
-- ALTER TABLE `"mp_message_template"` MODIFY COLUMN `"deputy_industry"` COMMENT '模板所属行业的二级行业';
-- ALTER TABLE `"mp_tag"` COMMENT='公众号标签 DO';
-- ALTER TABLE `"mp_tag"` MODIFY COLUMN `"id"` COMMENT '主键';
-- ALTER TABLE `"mp_tag"` MODIFY COLUMN `"tag_id"` COMMENT '公众号标签 id';
-- ALTER TABLE `"mp_tag"` MODIFY COLUMN `"name"` COMMENT '标签名';
-- ALTER TABLE `"mp_tag"` MODIFY COLUMN `"count"` COMMENT '此标签下粉丝数';
-- ALTER TABLE `"mp_tag"` MODIFY COLUMN `"account_id"` COMMENT '公众号账号的编号';
-- ALTER TABLE `"mp_tag"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appId';
-- ALTER TABLE `"mp_user"` COMMENT='微信公众号粉丝 DO';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"openid"` COMMENT '粉丝标识';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"union_id"` COMMENT '微信生态唯一标识';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"subscribe_status"` COMMENT '关注状态';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"subscribe_time"` COMMENT '关注时间';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"unsubscribe_time"` COMMENT '取消关注时间';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"nickname"` COMMENT '昵称';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"head_image_url"` COMMENT '头像地址';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"language"` COMMENT '语言';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"country"` COMMENT '国家';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"province"` COMMENT '省份';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"city"` COMMENT '城市';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"remark"` COMMENT '备注';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"tag_ids"` COMMENT '标签编号数组';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"account_id"` COMMENT '公众号账号的编号';
-- ALTER TABLE `"mp_user"` MODIFY COLUMN `"app_id"` COMMENT '公众号 appId';
-- ALTER TABLE `"ai_api_key"` COMMENT='AI API 秘钥 DO';
-- ALTER TABLE `"ai_api_key"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_api_key"` MODIFY COLUMN `"name"` COMMENT '名称';
-- ALTER TABLE `"ai_api_key"` MODIFY COLUMN `"api_key"` COMMENT '密钥';
-- ALTER TABLE `"ai_api_key"` MODIFY COLUMN `"platform"` COMMENT '平台';
-- ALTER TABLE `"ai_api_key"` MODIFY COLUMN `"url"` COMMENT 'API 地址';
-- ALTER TABLE `"ai_api_key"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_chat_conversation"` COMMENT='AI Chat 对话 DO';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"id"` COMMENT 'ID 编号，自增';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"title"` COMMENT '对话标题';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"pinned"` COMMENT '是否置顶';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"pinned_time"` COMMENT '置顶时间';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"role_id"` COMMENT '角色编号';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"model_id"` COMMENT '模型编号';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"model"` COMMENT '模型标志';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"system_message"` COMMENT '角色设定';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"temperature"` COMMENT '温度参数';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"max_tokens"` COMMENT '单条回复的最大 Token 数量';
-- ALTER TABLE `"ai_chat_conversation"` MODIFY COLUMN `"max_contexts"` COMMENT '上下文的最大 Message 数量';
-- ALTER TABLE `"ai_chat_message"` COMMENT='AI Chat 消息 DO';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"id"` COMMENT '编号，作为每条聊天记录的唯一标识符';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"conversation_id"` COMMENT '对话编号';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"reply_id"` COMMENT '回复消息编号';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"type"` COMMENT '消息类型';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"role_id"` COMMENT '角色编号';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"model"` COMMENT '模型标志';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"model_id"` COMMENT '模型编号';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"content"` COMMENT '聊天内容';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"reasoning_content"` COMMENT '推理内容';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"use_context"` COMMENT '是否携带上下文';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"segment_ids"` COMMENT '知识库段落编号数组';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"web_search_pages"` COMMENT '联网搜索的网页内容数组';
-- ALTER TABLE `"ai_chat_message"` MODIFY COLUMN `"attachment_urls"` COMMENT '附件 URL 数组';
-- ALTER TABLE `"ai_chat_role"` COMMENT='AI 聊天角色 DO';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"name"` COMMENT '角色名称';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"avatar"` COMMENT '角色头像';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"category"` COMMENT '角色分类';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"description"` COMMENT '角色描述';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"system_message"` COMMENT '角色设定';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"model_id"` COMMENT '模型编号';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"knowledge_ids"` COMMENT '引用的知识库编号列表';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"tool_ids"` COMMENT '引用的工具编号列表';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"mcp_client_names"` COMMENT '引用的 MCP Client 名字列表';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"public_status"` COMMENT '是否公开';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"sort"` COMMENT '排序值';
-- ALTER TABLE `"ai_chat_role"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_image"` COMMENT='AI 绘画 DO';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"prompt"` COMMENT '提示词';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"platform"` COMMENT '平台';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"model_id"` COMMENT '模型编号';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"model"` COMMENT '模型标识';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"width"` COMMENT '图片宽度';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"height"` COMMENT '图片高度';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"status"` COMMENT '生成状态';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"finish_time"` COMMENT '完成时间';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"error_message"` COMMENT '绘画错误信息';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"pic_url"` COMMENT '图片地址';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"public_status"` COMMENT '是否公开';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"options"` COMMENT '绘制参数，不同 platform 的不同参数';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"buttons"` COMMENT 'mj buttons 按钮';
-- ALTER TABLE `"ai_image"` MODIFY COLUMN `"task_id"` COMMENT '任务编号';
-- ALTER TABLE `"ai_knowledge"` COMMENT='AI 知识库 DO';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"name"` COMMENT '知识库名称';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"description"` COMMENT '知识库描述';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"embedding_model_id"` COMMENT '向量模型编号';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"embedding_model"` COMMENT '模型标识';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"top_k"` COMMENT 'topK';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"similarity_threshold"` COMMENT '相似度阈值';
-- ALTER TABLE `"ai_knowledge"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_knowledge_document"` COMMENT='AI 知识库-文档 DO';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"knowledge_id"` COMMENT '知识库编号';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"name"` COMMENT '文档名称';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"url"` COMMENT '文件 URL';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"content"` COMMENT '内容';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"content_length"` COMMENT '文档长度';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"tokens"` COMMENT '文档 token 数量';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"segment_max_tokens"` COMMENT '分片最大 Token 数';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"retrieval_count"` COMMENT '召回次数';
-- ALTER TABLE `"ai_knowledge_document"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_knowledge_segment"` COMMENT='AI 知识库-文档分段 DO';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"knowledge_id"` COMMENT '知识库编号';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"document_id"` COMMENT '文档编号';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"content"` COMMENT '切片内容';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"content_length"` COMMENT '切片内容长度';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"vector_id"` COMMENT '向量库的编号';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"tokens"` COMMENT 'token 数量';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"retrieval_count"` COMMENT '召回次数';
-- ALTER TABLE `"ai_knowledge_segment"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_mind_map"` COMMENT='AI 思维导图 DO';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"platform"` COMMENT '平台';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"model_id"` COMMENT '模型编号';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"model"` COMMENT '模型';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"prompt"` COMMENT '生成内容提示';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"generated_content"` COMMENT '生成的内容';
-- ALTER TABLE `"ai_mind_map"` MODIFY COLUMN `"error_message"` COMMENT '错误信息';
-- ALTER TABLE `"ai_model"` COMMENT='AI 模型 DO';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"key_id"` COMMENT 'API 秘钥编号';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"name"` COMMENT '模型名称';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"model"` COMMENT '模型标志';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"platform"` COMMENT '平台';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"type"` COMMENT '类型';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"sort"` COMMENT '排序值';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"temperature"` COMMENT '温度参数';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"max_tokens"` COMMENT '单条回复的最大 Token 数量';
-- ALTER TABLE `"ai_model"` MODIFY COLUMN `"max_contexts"` COMMENT '上下文的最大 Message 数量';
-- ALTER TABLE `"ai_music"` COMMENT='AI 音乐 DO';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"title"` COMMENT '音乐名称';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"lyric"` COMMENT '歌词';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"image_url"` COMMENT '图片地址';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"audio_url"` COMMENT '音频地址';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"video_url"` COMMENT '视频地址';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"status"` COMMENT '音乐状态';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"generate_mode"` COMMENT '生成模式';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"description"` COMMENT '描述词';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"platform"` COMMENT '平台';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"model"` COMMENT '模型';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"tags"` COMMENT '音乐风格标签';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"duration"` COMMENT '音乐时长';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"public_status"` COMMENT '是否公开';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"task_id"` COMMENT '任务编号';
-- ALTER TABLE `"ai_music"` MODIFY COLUMN `"error_message"` COMMENT '错误信息';
-- ALTER TABLE `"ai_tool"` COMMENT='AI 工具 DO';
-- ALTER TABLE `"ai_tool"` MODIFY COLUMN `"id"` COMMENT '工具编号';
-- ALTER TABLE `"ai_tool"` MODIFY COLUMN `"name"` COMMENT '工具名称';
-- ALTER TABLE `"ai_tool"` MODIFY COLUMN `"description"` COMMENT '工具描述';
-- ALTER TABLE `"ai_tool"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_workflow"` COMMENT='AI 工作流 DO';
-- ALTER TABLE `"ai_workflow"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_workflow"` MODIFY COLUMN `"name"` COMMENT '工作流名称';
-- ALTER TABLE `"ai_workflow"` MODIFY COLUMN `"code"` COMMENT '工作流标识';
-- ALTER TABLE `"ai_workflow"` MODIFY COLUMN `"graph"` COMMENT '工作流模型 JSON 数据';
-- ALTER TABLE `"ai_workflow"` MODIFY COLUMN `"remark"` COMMENT '备注';
-- ALTER TABLE `"ai_workflow"` MODIFY COLUMN `"status"` COMMENT '状态';
-- ALTER TABLE `"ai_write"` COMMENT='AI 写作 DO';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"id"` COMMENT '编号';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"user_id"` COMMENT '用户编号';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"type"` COMMENT '写作类型';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"platform"` COMMENT '平台';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"model_id"` COMMENT '模型编号';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"model"` COMMENT '模型';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"prompt"` COMMENT '生成内容提示';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"generated_content"` COMMENT '生成的内容';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"original_content"` COMMENT '原文';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"length"` COMMENT '长度提示词';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"format"` COMMENT '格式提示词';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"tone"` COMMENT '语气提示词';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"language"` COMMENT '语言提示词';
-- ALTER TABLE `"ai_write"` MODIFY COLUMN `"error_message"` COMMENT '错误信息';
-- ALTER TABLE `"report_go_view_project"` COMMENT='GoView 项目表';
-- ALTER TABLE `"report_go_view_project"` MODIFY COLUMN `"id"` COMMENT '编号，数据库自增';
-- ALTER TABLE `"report_go_view_project"` MODIFY COLUMN `"name"` COMMENT '项目名称';
-- ALTER TABLE `"report_go_view_project"` MODIFY COLUMN `"pic_url"` COMMENT '预览图片 URL';
-- ALTER TABLE `"report_go_view_project"` MODIFY COLUMN `"content"` COMMENT '报表内容';
-- ALTER TABLE `"report_go_view_project"` MODIFY COLUMN `"status"` COMMENT '发布状态';
-- ALTER TABLE `"report_go_view_project"` MODIFY COLUMN `"remark"` COMMENT '项目备注';