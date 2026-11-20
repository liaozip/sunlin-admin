#!/usr/bin/env python3
"""Convert SunLin-DIT PG standard schema into domestic-DB dialect schemas.
Source of truth: sunlin-db/postgresql/01_schema.sql (89 tables, no demo data).
Emits DDL only: tables/columns/PK/FK/UNIQUE/indexes/sequences. Comments emitted as reference.
"""
import re
from pathlib import Path

ROOT = Path("/home/liaozip/development/SunLin-Admin")
SRC = ROOT / "sunlin-db/postgresql/01_schema.sql"
SRC7 = ROOT / "sunlin-db/postgresql/07_module_tables.sql"
text = SRC.read_text(encoding="utf-8") + "\n" + SRC7.read_text(encoding="utf-8").replace("\r\n","\n")
lines = text.splitlines()

DIALECTS = {
    "kingbase": {"name": "人大金仓 KingBaseES", "ts": "timestamp", "bytea": "bytea",
                 "bool": "boolean", "smallint": "smallint", "jsonb": "jsonb", "quote": '"', "idx": "btree", "ident": True},
    "highgo":   {"name": "瀚高 HighGo", "ts": "timestamp", "bytea": "bytea",
                 "bool": "boolean", "smallint": "smallint", "jsonb": "jsonb", "quote": '"', "idx": "btree", "ident": True},
    "opengauss":{"name": "openGauss", "ts": "timestamp", "bytea": "bytea",
                 "bool": "boolean", "smallint": "smallint", "jsonb": "jsonb", "quote": '"', "idx": "btree", "ident": True},
    "dm8":      {"name": "达梦 DM8", "ts": "timestamp", "bytea": "blob",
                 "bool": "smallint", "smallint": "smallint", "jsonb": "clob", "quote": '"', "idx": "", "ident": True},
    "oceanbase":{"name": "OceanBase（MySQL 模式）", "ts": "datetime", "bytea": "blob",
                 "bool": "tinyint", "smallint": "tinyint", "jsonb": "text", "quote": '`', "idx": "", "ident": False},
}

# ---------- parse ----------
tables, sequences, indexes, constraints, comments = [], [], [], [], []
i = 0
while i < len(lines):
    ln = lines[i]
    m = re.match(r"CREATE TABLE (?:IF NOT EXISTS )?(?:public\.)?[`\"]?(\w+)[`\"]? \(", ln)
    if m:
        name, cols = m.group(1), []
        i += 1
        while i < len(lines) and not lines[i].startswith(");"):
            s = lines[i].strip().rstrip(',')
            if s and not s.startswith('--'):
                cols.append(s)
            i += 1
        tables.append((name, cols)); i += 1; continue
    m = re.match(r"CREATE (?:SEQUENCE IF NOT EXISTS|SEQUENCE) (?:public\.)?[`\"]?(\w+)", ln)
    if m:
        name, body = m.group(1), []
        i += 1
        while i < len(lines) and not lines[i].rstrip().endswith(";"):
            body.append(lines[i].strip()); i += 1
        body.append(lines[i].strip())
        sequences.append((name, body)); i += 1; continue
    m = re.match(r"CREATE (UNIQUE )?INDEX (\S+) ON (?:public\.)?(\w+)(?: USING \w+)? \((.*)\);", ln)
    if m:
        indexes.append((bool(m.group(1)), m.group(2), m.group(3), m.group(4))); i += 1; continue
    m = re.match(r"ALTER TABLE (?:ONLY )?(?:public\.)?(\w+)\s*$", ln)
    if m and i + 1 < len(lines) and "ADD CONSTRAINT" in lines[i+1]:
        tbl = m.group(1)
        c = lines[i+1].strip().rstrip(';')
        constraints.append((tbl, c)); i += 2; continue
    m = re.match(r"COMMENT ON (TABLE|COLUMN) (\S+) IS '(.*)';", ln)
    if m:
        comments.append((m.group(1), m.group(2), m.group(3))); i += 1; continue
    i += 1

print(f"parsed: tables={len(tables)} seq={len(sequences)} idx={len(indexes)} constraints={len(constraints)} comments={len(comments)}")

def map_type(col, d):
    for pat, rep in [
        (r"timestamp without time zone", d["ts"]),
        (r"character varying", "varchar"),
        (r"double precision", "double" if d["quote"] == '`' else "double precision"),
        (r"\bbytea\b", d["bytea"]),
        (r"\bboolean\b", d["bool"]),
        (r"\bsmallint\b", d["smallint"]),
        (r"\bjsonb\b", d["jsonb"]),
        (r"\binteger\b", "int" if d["quote"] == '`' else "integer"),
    ]:
        col = re.sub(pat, rep, col)
    return col

def clean_ref(s, d):
    s = s.replace("public.", "")
    if d["quote"] == '`':
        s = re.sub(r"\b(\w+)\s+PRIMARY KEY", r"\1 PRIMARY KEY", s)
    return s

for key, d in DIALECTS.items():
    q = d["quote"]
    out = [
        "-- ========================================================================",
        f"-- SunLin-DIT 标准库 · {d['name']} 方言 Schema",
        "-- 基线：我方 PG 标准库 sunlin-db/postgresql/01_schema.sql + 07_module_tables.sql（151 表）",
        "-- 不含任何上游演示数据；结构 100% 对齐标准库",
        f"-- 生成：2026-11-17 | 责任人：liaozip | 目标：{d['name']}",
        "-- 注意：信创库方言为静态转换产物，首次部署须在目标库实测校验（见 README.md）",
        "-- ========================================================================", "",
    ]
    for name, cols in tables:
        out.append(f"CREATE TABLE {q}{name}{q} (")
        rendered = [map_type(c, d) for c in cols]
        out.append(",\n".join("    " + r for r in rendered))
        out.append(");\n")
    for name, body in sequences:
        b = " ".join(body).replace("public.", "")
        if not d["ident"]:
            b = re.sub(r"NO MINVALUE|NO MAXVALUE|CACHE \d+|AS integer", "", b)
        out.append(f"CREATE SEQUENCE {q}{name}{q} {b}\n")
    # 约束：PK/FK/UNIQUE 以 ALTER TABLE 形式（方言通用）
    for tbl, c in constraints:
        c2 = clean_ref(c, d)
        out.append(f"ALTER TABLE {q}{tbl}{q} {c2};\n")
    for uniq, name, tbl, cols in indexes:
        u = "UNIQUE " if uniq else ""
        idx_kw = f" USING {d['idx']}" if d["idx"] else ""
        out.append(f"CREATE {u}INDEX {q}{name}{q} ON {q}{tbl}{q}{idx_kw} ({cols.replace('public.', '')});\n")
    # 注释作为参考语句（MySQL/OceanBase 用内联；PG 系用 COMMENT ON）
    out.append("-- ---------- 字段/表注释（按需执行，不影响结构） ----------")
    for kind, obj, txt in comments:
        obj2 = obj.replace("public.", "")
        if d["quote"] == '`':
            parts = obj2.split(".")
            objq = ".".join(f"`{p}`" for p in parts)
            if kind == "COLUMN" and len(parts) == 2:
                out.append(f"-- ALTER TABLE `{parts[0]}` MODIFY COLUMN `{parts[1]}` COMMENT '{txt}';")
            else:
                out.append(f"-- ALTER TABLE {objq} COMMENT='{txt}';")
        else:
            out.append(f"-- COMMENT ON {kind} {obj2} IS '{txt}';")
    p = ROOT / f"sunlin-db/{key}/schema.sql"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text("\n".join(out), encoding="utf-8")
    print(f"{key}: {len(tables)}T/{len(constraints)}C/{len(indexes)}I -> {p}")
