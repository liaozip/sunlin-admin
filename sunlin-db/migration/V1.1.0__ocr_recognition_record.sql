-- OCR 识别记录与权限菜单（PostgreSQL 原生语法，可重复执行）
CREATE SEQUENCE IF NOT EXISTS ocr_recognition_record_seq START 1;

CREATE TABLE IF NOT EXISTS ocr_recognition_record (
  id              bigint PRIMARY KEY DEFAULT nextval('ocr_recognition_record_seq'),
  tenant_id       bigint,
  biz_id          bigint        NOT NULL,
  request_id      varchar(64)   NOT NULL,
  user_id         bigint,
  file_name       varchar(256),
  file_type       varchar(128),
  file_size       bigint        NOT NULL,
  content_sha256  varchar(64)   NOT NULL,
  lang            varchar(128)  NOT NULL,
  with_box        smallint      NOT NULL DEFAULT 0,
  with_preview    smallint      NOT NULL DEFAULT 0,
  page_count      integer,
  status          varchar(16)   NOT NULL,
  error_code      varchar(64),
  cache_hit       smallint      NOT NULL DEFAULT 0,
  duration_ms     bigint        NOT NULL,
  result_ref      varchar(512),
  preview_url     varchar(1024),
  detail_url      varchar(1024),
  creator         varchar(64)   DEFAULT '' NOT NULL,
  create_time     timestamp     DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updater         varchar(64)   DEFAULT '' NOT NULL,
  update_time     timestamp     DEFAULT CURRENT_TIMESTAMP NOT NULL,
  deleted         smallint      DEFAULT 0 NOT NULL
);

COMMENT ON TABLE ocr_recognition_record IS 'OCR 识别记录';
COMMENT ON COLUMN ocr_recognition_record.result_ref IS '缓存键（含摘要/lang/withBox/withPreview）';
COMMENT ON COLUMN ocr_recognition_record.status IS 'SUCCESS / FAIL';

CREATE INDEX IF NOT EXISTS idx_ocr_record_creator_time
  ON ocr_recognition_record (creator, create_time DESC);
CREATE INDEX IF NOT EXISTS idx_ocr_record_request_id
  ON ocr_recognition_record (request_id);
CREATE INDEX IF NOT EXISTS idx_ocr_record_biz_id
  ON ocr_recognition_record (biz_id);
CREATE INDEX IF NOT EXISTS idx_ocr_record_cache_key
  ON ocr_recognition_record (content_sha256, lang, with_box, with_preview);

-- 菜单三级结构：目录(5000) → 菜单(5001, 指向 ocr/recognize/index) → 按钮(5002)
-- id 5000~5002 实施前确认未占用（基线 03_menu.sql 最大 1475）
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component,
                         component_name, status, visible, keep_alive, always_show,
                         creator, create_time, updater, update_time, deleted)
VALUES (5000, 'OCR 管理', '', 1, 1, 0, '/ocr', 'ep:document', NULL,
        NULL, 0, 'true', 'true', 'true', '1', now(), '1', now(), 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component,
                         component_name, status, visible, keep_alive, always_show,
                         creator, create_time, updater, update_time, deleted)
VALUES (5001, 'OCR 识别', 'ocr:recognize', 2, 1, 5000, 'recognize', 'ep:search',
        'ocr/recognize/index', 'OcrRecognize', 0, 'true', 'true', 'false', '1', now(), '1', now(), 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component,
                         component_name, status, visible, keep_alive, always_show,
                         creator, create_time, updater, update_time, deleted)
VALUES (5002, 'OCR 识别请求', 'ocr:recognize:create', 3, 1, 5001, '', '', NULL,
        NULL, 0, 'true', 'true', 'true', '1', now(), '1', now(), 0)
ON CONFLICT (id) DO NOTHING;
