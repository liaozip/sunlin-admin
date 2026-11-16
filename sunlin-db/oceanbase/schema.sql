-- ========================================================================
-- SunLin-DIT 标准库 · OceanBase（MySQL 模式） 方言 Schema
-- 基线：我方 PG 标准库 sunlin-db/postgresql/01_schema.sql（89 表）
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