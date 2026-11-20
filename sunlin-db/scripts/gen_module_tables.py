#!/usr/bin/env python3
"""Generate sunlin-db/postgresql/07_module_tables.sql
保留模块业务表（bpm/im/pay/mp/ai/report）的 PG 建表脚本。

来源（两类，均已在文件头注释标注）：
  A) 上游 master-jdk25 分支各模块 src/test/resources/sql/create_tables.sql
     （H2/PG 兼容语法，逐条转换为 PG 方言；git show FETCH_HEAD 提取）
  B) 我方 DO 实体推导（上游未提供 SQL 的模块与差异表，
     @TableName/@KeySequence/@TableField 逐字段映射，驼峰转蛇形）

背景：上游主仓库任何分支的 SQL 基线都只含 system/infra 核心表，模块表需自持。
上游设计：业务表统一物理带 tenant_id 列（租户插件统一注入；BaseDO 表同样带列，
见 im 17 张与 pay_channel 的测试 SQL 原样）。向量存储在外部向量库，PG 不建 vector 列。

已知转换修补（历史踩坑，改动前先读）：
  - CRLF 归一化；块尾兼容 `);` 与 `) COMMENT = '...';`
  - 列内联 COMMENT '...' 剥离 → COMMENT ON COLUMN
  - 类型：number→bigint、tinyint(n)/tinyint→smallint、bigint(n)→bigint、
    int(n)→int、double(n)→double precision、decimal(n,m)→numeric、
    datetime→timestamp、bit(n)/bit→smallint、clob→text、double→double precision
  - ON UPDATE CURRENT_TIMESTAMP 剥离；DEFAULT FALSE/TRUE→0/1；bigint 列 DEFAULT 'n'→n
  - DO 内部静态类（如 MpMessageDO.News）字段剥离；static/@TableField(exist=false) 跳过
  - typeHandler 字段（Jackson/LongList）→ text；统一补 tenant_id 列
"""
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "sunlin-db/postgresql/07_module_tables.sql"
FETCH_REF = "FETCH_HEAD"  # 需先: git fetch upstream-gitee master-jdk25 --depth 1

# ---------------------------------------------------------------- helpers

def git_show(path: str) -> str:
    return subprocess.run(
        ["git", "show", f"{FETCH_REF}:{path}"],
        capture_output=True, text=True, check=True, cwd=ROOT,
    ).stdout.replace("\r\n", "\n")

def strip_inner_classes(t: str) -> str:
    """剥离嵌套静态类（如 MpMessageDO.News），其字段不属于主表。"""
    out, skipping, depth = [], False, 0
    for l in t.splitlines(keepends=True):
        if not skipping and re.search(r"(public|private|protected)\s+static\s+class\s", l):
            skipping, depth = True, 0
        if skipping:
            depth += l.count("{") - l.count("}")
            if depth <= 0:
                skipping = False
            continue
        out.append(l)
    return "\n".join(out)

# ---------------------------------------------------------------- Part A: H2 -> PG

def convert_h2(sql_text: str):
    stmts = []
    blocks = re.findall(r"(CREATE TABLE IF NOT EXISTS [`\"].*?;\n)", sql_text, re.S)
    for blk in blocks:
        m = re.match(r'CREATE TABLE IF NOT EXISTS [`"]?([a-z_]+)[`"]? \(', blk)
        tbl = m.group(1)
        if tbl == "system_users":  # im 测试脚本附带的主用户表，归属 01
            continue
        mc = re.search(r"\)\s*COMMENT\s*=\s*'([^']*)'\s*;", blk)
        comment = mc.group(1) if mc else None
        end = blk.rfind("\n)")
        body = blk[m.end():end]
        col_comments, lines = [], []
        for raw in body.splitlines():
            s = raw.strip().rstrip(",")
            if not s or s.upper().startswith("PRIMARY KEY"):
                lines.append(s)
                continue
            s = re.sub(r"`([a-z_0-9]+)`", r'"\1"', s)
            for pat, rep in [
                (r"\bnumber\b(?!\()", "bigint"),
                (r"\btinyint\(\d+\)", "smallint"),
                (r"\btinyint\b", "smallint"),
                (r"\bbigint\(\d+\)", "bigint"),
                (r"\bint\(\d+\)", "int"),
                (r"\binteger\(\d+\)", "int"),
                (r"\bdouble\(\d+(?:,\d+)?\)", "double precision"),
                (r"\bdecimal\(\d+(?:,\d+)?\)", "numeric"),
                (r"\bdatetime\b", "timestamp"),
                (r"\bbit\(\d+\)", "smallint"),
                (r"\bbit\b", "smallint"),
                (r"\bclob\b", "text"),
                (r"\bdouble\b", "double precision"),
            ]:
                s = re.sub(pat, rep, s, flags=re.I)
            s = re.sub(r"ON UPDATE CURRENT_TIMESTAMP", "", s, flags=re.I)
            s = re.sub(r"DEFAULT\s+FALSE", "DEFAULT 0", s, flags=re.I)
            s = re.sub(r"DEFAULT\s+TRUE", "DEFAULT 1", s, flags=re.I)
            if re.search(r"\bbigint\b", s, re.I) and re.search(r"DEFAULT\s+'(-?\d+)'", s, re.I):
                s = re.sub(r"DEFAULT\s+'(-?\d+)'", r"DEFAULT \1", s, flags=re.I)
            col_cm = re.search(r"COMMENT\s*'((?:[^']|'')*)'\s*$", s)
            if col_cm:
                col_comments.append((re.match(r'["]?([a-z_0-9]+)', s).group(1), col_cm.group(1)))
                s = s[: col_cm.start()].rstrip()
            lines.append(s)
        cols = [l for l in lines if l]
        pk = [l for l in cols if l.upper().startswith("PRIMARY KEY")]
        cols = [l for l in cols if not l.upper().startswith("PRIMARY KEY")]
        if not any(re.match(r'"tenant_id"', c) for c in cols):
            cols.append('"tenant_id" bigint NOT NULL DEFAULT 0')
        stmt = [f'CREATE TABLE IF NOT EXISTS "{tbl}" (', ",\n".join("    " + c for c in cols)]
        if pk:
            stmt.append(",    " + pk[0])
        stmt.append(");")
        stmts.append("\n".join(stmt))
        if comment:
            stmts.append(f'COMMENT ON TABLE "{tbl}" IS \'{comment}\';')
        for col, txt in col_comments:
            stmts.append(f'COMMENT ON COLUMN "{tbl}"."{col}" IS \'{txt}\';')
    return stmts

# ---------------------------------------------------------------- Part B: DO 推导

TYPE_MAP = [
    (r"\bLocalDateTime\b", "timestamp"),
    (r"\bLocalDate\b", "date"),
    (r"\bLong\b", "bigint"),
    (r"\bInteger\b", "int"),
    (r"\bBoolean\b", "smallint"),
    (r"\bBigDecimal\b", "numeric"),
    (r"\bDouble\b", "double precision"),
    (r"\bFloat\b", "double precision"),
    (r"\bbyte\[\]", "bytea"),
    (r"\bShort\b", "smallint"),
]
HANDLER_TEXT = re.compile(r"Jackson\d?TypeHandler|LongListTypeHandler|StringListTypeHandler")
BASE_COLS = [
    ('creator', 'varchar(64)', "DEFAULT ''"),
    ("create_time", "timestamp", "NOT NULL DEFAULT CURRENT_TIMESTAMP"),
    ("updater", "varchar(64)", "DEFAULT ''"),
    ("update_time", "timestamp", "NOT NULL DEFAULT CURRENT_TIMESTAMP"),
    ("deleted", "smallint", "NOT NULL DEFAULT 0"),
]
TENANT_COL = ("tenant_id", "bigint", "NOT NULL DEFAULT 0")

def camel_to_snake(n: str) -> str:
    return re.sub(r"(?<!^)(?=[A-Z])", "_", n).lower()

def parse_do(path: Path):
    t = strip_inner_classes(path.read_text(encoding="utf-8"))
    tm = re.search(r'@TableName\((?:value\s*=\s*)?"([a-z_]+)"', t)
    km = re.search(r'@KeySequence\("([a-z_]+)"\)', t)
    ext = re.search(r"public class \w+ extends (\w+)", t)
    parent = ext.group(1) if ext else ""
    jd = re.search(r"/\*\*\s*\n\s*\*\s*([^\n@]+)", t)
    table_comment = jd.group(1).strip() if jd else None
    cols = []
    for m in re.finditer(
        r"((?:\s*/\*\*[^*]*(?:\*(?!/)[^*]*)*\*/\s*)?(?:@\w+\([^)]*\)\s*|@\w+\s*)*)private\s+(static\s+)?([\w.<>\[\], ]+?)\s+(\w+)\s*;",
        t,
    ):
        decl_type, fname = m.group(3).strip(), m.group(4)
        pre = m.group(1) or ""
        if m.group(2) or fname == "serialVersionUID":
            continue
        if "exist = false" in pre or "exist=false" in pre:
            continue
        cm = re.search(r"/\*\*\s*\n\s*\*\s*([^\n@]+)", pre)
        col_comment = cm.group(1).strip() if cm else None
        em = re.search(r'@TableField\(\s*(?:value\s*=\s*)?"([a-z_0-9]+)"', pre)
        col = em.group(1) if em else camel_to_snake(fname)
        typ = "String" if HANDLER_TEXT.search(pre) else decl_type
        pg = "text"
        for pat, rep in TYPE_MAP:
            if re.search(pat, typ):
                pg = rep
                break
        cols.append({"col": col, "pg": pg, "comment": col_comment,
                     "id": "@TableId" in pre, "name": fname})
    return {"table": tm.group(1), "seq": km.group(1) if km else None,
            "parent": parent, "comment": table_comment, "cols": cols}

def render_do(do):
    tbl, seq = do["table"], do["seq"]
    coldefs, comments = [], []
    for c in do["cols"]:
        d = f'    "{c["col"]}" {c["pg"]}'
        if c["id"]:
            d += " NOT NULL"
        coldefs.append(d)
        if c["comment"]:
            comments.append((c["col"], c["comment"].replace("'", "''")))
    if do["parent"] in ("BaseDO", "TenantBaseDO"):
        coldefs += [f'    "{cn}" {ct} {cd}' for cn, ct, cd in BASE_COLS]
    if not any(c["col"] == TENANT_COL[0] for c in do["cols"]):
        coldefs.append(f'    "{TENANT_COL[0]}" {TENANT_COL[1]} {TENANT_COL[2]}')
    stmt = [f'CREATE TABLE IF NOT EXISTS "{tbl}" (', ",\n".join(coldefs), ");"]
    if seq:
        stmt.append(f'CREATE SEQUENCE IF NOT EXISTS "{seq}" START WITH 1 INCREMENT BY 1 CACHE 1;')
        stmt.append(f'ALTER SEQUENCE "{seq}" OWNED BY "{tbl}"."id";')
    if do["comment"]:
        stmt.append(f"COMMENT ON TABLE \"{tbl}\" IS '{do['comment'].replace(chr(39), chr(39)*2)}';")
    for col, txt in comments:
        stmt.append(f'COMMENT ON COLUMN "{tbl}"."{col}" IS \'{txt}\';')
    return "\n".join(stmt)

# ---------------------------------------------------------------- main

PART_B_TARGETS = {
    "bpm": ["bpm_process_definition_info", "bpm_process_instance_copy"],
    "pay": ["pay_demo_order", "pay_demo_withdraw", "pay_wallet_recharge",
            "pay_wallet_recharge_package"],
    "mp": ["mp_account", "mp_auto_reply", "mp_material", "mp_menu", "mp_message",
           "mp_message_template", "mp_tag", "mp_user"],
    "ai": ["ai_api_key", "ai_chat_conversation", "ai_chat_message", "ai_chat_role",
           "ai_image", "ai_knowledge", "ai_knowledge_document", "ai_knowledge_segment",
           "ai_mind_map", "ai_model", "ai_music", "ai_tool", "ai_workflow", "ai_write"],
    "report": ["report_go_view_project"],
}

def main():
    parts, counts = [], {}
    for mod in ["bpm", "im", "pay"]:
        stmts = convert_h2(git_show(f"yudao-module-{mod}/src/test/resources/sql/create_tables.sql"))
        no = {"bpm": 1, "im": 2, "pay": 3}[mod]
        parts.append(f"-- ---------- Part A.{no} {mod} 模块（上游测试建表脚本转换，{sum(1 for s in stmts if s.startswith('CREATE TABLE'))} 表） ----------")
        parts += stmts
        counts[f"A.{mod}"] = sum(1 for s in stmts if s.startswith("CREATE TABLE"))
    found = {}
    files = subprocess.run(
        ["bash", "-c", "grep -rl @TableName --include='*DO.java' "
         "sunlin-module-mp/src/main/java sunlin-module-ai/src/main/java "
         "sunlin-module-report/src/main/java sunlin-module-bpm/src/main/java "
         "sunlin-module-pay/src/main/java"],
        capture_output=True, text=True, check=True, cwd=ROOT).stdout.splitlines()
    for f in files:
        try:
            do = parse_do(ROOT / f)
        except Exception as e:
            print("PARSE FAIL", f, e)
            continue
        target_mod = next((m for m, tbls in PART_B_TARGETS.items() if do["table"] in tbls), None)
        if target_mod and do["table"] not in found:
            found[do["table"]] = do
    missing = [t for m in PART_B_TARGETS for t in PART_B_TARGETS[m] if t not in found]
    if missing:
        raise SystemExit(f"MISSING DO for tables: {missing}")
    rev = {tbl: m for m, tbls in PART_B_TARGETS.items() for tbl in tbls}
    by_mod = {}
    for tbl, do in found.items():
        by_mod.setdefault(rev[tbl], []).append(do)
    for i, mod in enumerate(["bpm", "pay", "mp", "ai", "report"], start=4):
        dos = sorted(by_mod.get(mod, []), key=lambda d: d["table"])
        parts.append(f"-- ---------- Part B.{i} {mod} 模块（DO 实体推导，{len(dos)} 表） ----------")
        for do in dos:
            parts.append(render_do(do))
        counts[f"B.{mod}"] = len(dos)
    header = [
        "-- ========================================================================",
        "-- 07 模块业务表：bpm/im/pay/mp/ai/report（保留模块补篇，共 62 表）",
        "-- 来源：A) 上游 master-jdk25 各模块 src/test/resources/sql/create_tables.sql（H2 兼容语法转换）",
        "--       B) 我方 DO 实体推导（上游未提供 SQL 的表，@TableName/@KeySequence 逐字段映射）",
        "-- 重新生成：python3 sunlin-db/scripts/gen_module_tables.py（需先 git fetch upstream-gitee master-jdk25 --depth 1）",
        "-- 背景：上游主仓库 SQL 基线仅含 system/infra 核心表，模块表需自持（docs/guide/sql-bootstrap.md）",
        "-- 设计：业务表统一物理带 tenant_id（租户插件统一注入，对齐 im/pay_channel 测试 SQL 原样）；",
        "--       向量存储在外部向量库，PG 不建 vector 列；A 部分无二级索引，生产可按需补建",
        "-- 生成：2026-11-17 | 更新：2026-11-20 | 责任人：liaozip",
        "-- ========================================================================", "",
    ]
    OUT.write_text("\n".join(header + parts) + "\n", encoding="utf-8")
    print("counts:", counts, "total:", sum(counts.values()), "missing:", missing)

main()
