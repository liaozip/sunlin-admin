#!/usr/bin/env python3
"""SunLin-Admin 品牌桥接核心脚本（双向、幂等、可重放）。

用途：
  apply  —— 把"上游命名"重放为 "sunlin 命名"（跟版 merge 上游之后执行）
  revert —— 把"sunlin 命名"还原为"上游命名"（跟版 merge 之前，在临时分支上执行）
scope：
  pkg —— Java 包路径（目录迁移 + package/import 文本）+ Maven 坐标（groupId/artifactId/module/revision）+ yudao-* 目录改名
  cfg —— 配置项前缀 yudao.* ↔ sunlin.*（yaml/properties/@Value/@ConfigurationProperties/logback 等）
  all —— 以上全部

注意：
  1. 文案类（芋道/燊霖数智/界面标题）不在本脚本范围，merge 冲突时人工处理。
  2. 数据库表前缀（system_/infra_/bpm_）与 Token Header 永远不在替换范围。
  3. 脚本只操作 git 跟踪的文本文件与 git mv，全程可用 git revert 回退。
"""
import re
import subprocess
import sys
from pathlib import Path

TEXT_EXTS = {".java", ".xml", ".yaml", ".yml", ".properties", ".imports", ".factories",
             ".md", ".txt", ".sh", ".json", ".html", ".vm", ".ftl", ".sql", ".bnf", ""}

def git(*args):
    return subprocess.run(["git", *args], capture_output=True, text=True, check=True).stdout

def tracked_text_files():
    for line in git("ls-files").splitlines():
        p = Path(line)
        # 注意：SPI 注册文件名含点（如 com.anji.captcha...CaptchaCacheService），
        # Path.suffix 会误判，故对 META-INF/services 目录一律纳入
        if p.suffix in TEXT_EXTS or p.name == "pom.xml" or p.parent.name == "services":
            yield p

def is_binary(p: Path) -> bool:
    try:
        return b"\x00" in p.read_bytes()[:8192]
    except Exception:
        return True

# ---------------------------------------------------------------- 目录迁移
def migrate_dirs(direction: str):
    """direction=apply: cn/iocoder/yudao → com/sunlin/dit；revert 相反。返回迁移计数。"""
    n = 0
    if direction == "apply":
        pat, tgt_chain = "*/src/*/java/cn/iocoder/yudao", ["com", "sunlin", "dit"]
    else:
        pat, tgt_chain = "*/src/*/java/com/sunlin/dit", ["cn", "iocoder", "yudao"]
    roots = subprocess.run(["find", ".", "-path", pat, "-not", "-path", "*/target/*", "-type", "d"],
                           capture_output=True, text=True).stdout.split()
    for root in roots:
        root = Path(root)
        # root 形如 .../src/main/java/cn/iocoder/yudao，java 目录=root 上三级
        java = root.parents[2]
        target = java.joinpath(*tgt_chain)
        target.parent.mkdir(parents=True, exist_ok=True)
        if target.exists():
            # 目标已存在（幂等重放）：把子目录逐一搬入
            for child in root.iterdir():
                dst = target / child.name
                if dst.exists():
                    for sub in child.iterdir():
                        subprocess.run(["git", "mv", str(sub), str(dst)], check=True)
                else:
                    subprocess.run(["git", "mv", str(child), str(dst)], check=True)
        else:
            subprocess.run(["git", "mv", str(root), str(target)], check=True)
        n += 1
        # 清理残留空目录 cn/iocoder（或 com/sunlin）
        for empty in [java / tgt_chain[0] / tgt_chain[1] if direction == "apply" else java / tgt_chain[0],
                      java / tgt_chain[0]]:
            try:
                empty.rmdir()
            except OSError:
                pass
    return n

def rename_yudao_dirs(direction: str):
    """剩余 yudao-*（或 sunlin-*）目录改名。"""
    name = "yudao-*" if direction == "apply" else "sunlin-*"
    n = 0
    roots = subprocess.run(["find", ".", "-type", "d", "-name", name, "-not", "-path", "*/target/*"],
                           capture_output=True, text=True).stdout.split()
    for root in roots:
        src = Path(root)
        dst = src.parent / ("sunlin-" + src.name.split("-", 1)[1] if direction == "apply"
                            else "yudao-" + src.name.split("-", 1)[1])
        if dst.exists():
            continue
        subprocess.run(["git", "mv", str(src), str(dst)], check=True)
        n += 1
    return n

# ---------------------------------------------------------------- 文本替换
# revision 的两端不对称：
#   apply  必须匹配"任意上游版本"（v2026.11 是 2026.11-jdk25-SNAPSHOT，v2026.12 将是 2026.12-…），
#          否则跟版后 revision 停在 2026.NN-jdk25-SNAPSHOT 而不回到 1.0.0-SNAPSHOT；
#   revert 必须写出"确定值"，取当前基线锚点（baseline/1.0.0 = 上游 v2026.10）的 revision。
#          跟版时 merge base 即该锚点，故 revert 写回该值与 base 一致，revision 行不产生冲突。
BASELINE_UPSTREAM_REVISION = "2026.10-jdk25-SNAPSHOT"

PKG_APPLY = [
    (r"cn\.iocoder\.yudao", "com.sunlin.dit"),
    (r"cn\.iocoder\.boot", "com.sunlin.dit"),
    (r"<artifactId>yudao-", "<artifactId>sunlin-"),
    (r"<artifactId>yudao</artifactId>", "<artifactId>sunlin</artifactId>"),
    (r"<module>yudao-", "<module>sunlin-"),
    (r"<groupId>yudao</groupId>", "<groupId>sunlin</groupId>"),
    (r"<revision>\d{4}\.\d{2}-jdk25-SNAPSHOT</revision>", "<revision>1.0.0-SNAPSHOT</revision>"),
]
PKG_REVERT = [
    (r"<groupId>com\.sunlin\.dit</groupId>", "<groupId>cn.iocoder.boot</groupId>"),
    (r"com\.sunlin\.dit", "cn.iocoder.yudao"),
    (r"<artifactId>sunlin-", "<artifactId>yudao-"),
    (r"<artifactId>sunlin</artifactId>", "<artifactId>yudao</artifactId>"),
    (r"<module>sunlin-", "<module>yudao-"),
    (r"<groupId>sunlin</groupId>", "<groupId>yudao</groupId>"),
    (r"<revision>1\.0\.0-SNAPSHOT</revision>", f"<revision>{BASELINE_UPSTREAM_REVISION}</revision>"),
]
CFG_APPLY = [
    (r"(?<![\w.])yudao\.(?=[a-zA-Z])", "sunlin."),
    (r"(?<![\w.])yudao:(?=\s)", "sunlin:"),
]
CFG_REVERT = [
    (r"(?<!com\.)\bsunlin\.(?=[a-zA-Z])", "yudao."),
    (r"(?<![\w.])sunlin:(?=\s)", "yudao:"),
]

def replace_text(direction: str, scope: str):
    rules = []
    if scope in ("pkg", "all"):
        rules += PKG_APPLY if direction == "apply" else PKG_REVERT
    if scope in ("cfg", "all"):
        rules += CFG_APPLY if direction == "apply" else CFG_REVERT
    files = 0
    hits_total = 0
    for p in tracked_text_files():
        if is_binary(p):
            continue
        try:
            text = p.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        new, hits = text, 0
        for pat, rep in rules:
            new, k = re.subn(pat, rep, new)
            hits += k
        if hits:
            p.write_text(new, encoding="utf-8")
            files += 1
            hits_total += hits
    return files, hits_total

def main():
    direction = sys.argv[1] if len(sys.argv) > 1 else "apply"
    scope = sys.argv[2] if len(sys.argv) > 2 else "all"
    assert direction in ("apply", "revert") and scope in ("pkg", "cfg", "all")
    if scope in ("pkg", "all"):
        m1 = migrate_dirs(direction)
        m2 = rename_yudao_dirs(direction)
        print(f"[dirs] java-root migrated={m1}, renamed={m2}")
    f, h = replace_text(direction, scope)
    print(f"[text] files={f}, replacements={h}")

if __name__ == "__main__":
    main()
