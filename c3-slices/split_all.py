#!/usr/bin/env python3
"""
split_all.py — 把所有 31 个 skill(含 bundle 的 37 个 SKILL.md)按 5 切片
自动切好,存到 c3-slices/source/all/<skill_id>(_sub).md。

每个 source 文件:
  - 文件头:YAML 头(原 frontmatter)
  - 后续:每节带 <!-- C3-LABELS: ... --> 注释,标出该节命中的切片标签
  - 内容:原节内容,Rp+Rn 混合节会被自动 bullet-split 到 (Positive Rules) /
    (Anti-Patterns) 两个虚拟子节(沿用 slice.py 的逻辑)

Kelly 的需求:把所有 skills 都按 components 分割好、另存——这个脚本就是
"分割结果可审阅"的统一存档,c3-slices/source/(主用) 与 c3-slices/source/all/(全集)
两层目录。
"""
from __future__ import annotations
import re
import sys
from pathlib import Path

_HERE = Path(__file__).parent
sys.path.insert(0, str(_HERE))
from slice import (  # 复用切片器的拆分逻辑
    split_sections, split_mixed_bullets, classify_bullet, assemble,
    SKILLS, WEB_BENCH,
)
from auto_annotate import (
    SKILL_FOLDER, RN_FIRST, RN_BULLET_INLINE, RN_SUBHDR, O_HINTS, CODE_FENCE,
    label_section,
)

OUT = WEB_BENCH / "c3-slices" / "source" / "all"


def make_slice_map(sections):
    """对所有节自动 label,返回 SLICE_MAPS 格式 dict"""
    return {idx: label_section(h, b, idx) for idx, (h, b) in enumerate(sections)}


def expand_mixed(fm, sections, slice_map):
    """对 Rp+Rn 混合节做 bullet-level 拆分,返回新 (sections, slice_map)"""
    new_sections, new_map, new_idx = [], {}, 0
    for old_idx, (header, body) in enumerate(sections):
        labels = slice_map.get(old_idx, set())
        if {"Rp", "Rn"}.issubset(labels) and header:
            rp_text, rn_text = split_mixed_bullets(header, body)
            other = labels - {"Rp", "Rn"}
            if rp_text:
                lines = rp_text.split("\n", 1)
                h = lines[0] if lines[0].startswith("##") else "## " + lines[0].lstrip("#").strip()
                b = lines[1] if len(lines) > 1 else ""
                new_sections.append((h, b))
                new_map[new_idx] = {"Rp"} | other
                new_idx += 1
            if rn_text:
                lines = rn_text.split("\n", 1)
                h = lines[0] if lines[0].startswith("##") else "## " + lines[0].lstrip("#").strip()
                b = lines[1] if len(lines) > 1 else ""
                new_sections.append((h, b))
                new_map[new_idx] = {"Rn"}
                new_idx += 1
        else:
            new_sections.append((header, body))
            new_map[new_idx] = labels
            new_idx += 1
    return new_sections, new_map


def write_annotated_source(skill_id, sub, src_path, fm, sections, slice_map, dest):
    """生成带 C3-LABELS 注释的 source/all 文件,便于人工核对"""
    out_lines = []
    if fm:
        out_lines.append(fm.rstrip())
    out_lines.append(f"<!-- 来源: {src_path} -->")
    out_lines.append(f"<!-- skill: {skill_id} sub: {sub or '(single)'} 节数: {len(sections)} -->")
    out_lines.append("")
    for idx, (h, body) in enumerate(sections):
        labels = sorted(slice_map.get(idx, {"?"}))
        out_lines.append(f"<!-- 节 [{idx}] 切片: {'+'.join(labels)} -->")
        if h:
            out_lines.append(h)
        if body.strip():
            out_lines.append(body)
        out_lines.append("")
    dest.write_text("\n".join(out_lines))


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    print(f"切全 31 skills(含 bundle subs)→ {OUT}\n")

    rows = []
    for sid, entry in SKILL_FOLDER.items():
        if isinstance(entry, str):
            subs = [(None, entry)]
        else:
            subs = [(k, v) for k, v in entry.items() if k != "_default"]

        for sub, rel in subs:
            src = SKILLS / rel / "SKILL.md"
            if not src.exists():
                print(f"❌ 缺 {src}")
                continue
            text = src.read_text()
            fm, sections = split_sections(text)
            raw_map = make_slice_map(sections)
            new_sections, new_map = expand_mixed(fm, sections, raw_map)

            stem = sid + (f"_{sub}" if sub else "")
            dest = OUT / f"{stem}.md"
            write_annotated_source(sid, sub, str(src.relative_to(WEB_BENCH)),
                                   fm, new_sections, new_map, dest)

            # 统计
            has_rn = any("Rn" in lbls for lbls in new_map.values())
            has_x  = any("X"  in lbls for lbls in new_map.values())
            cnt = 1 + (1 if has_rn else 0) + (1 if has_x else 0)
            rows.append((sid, sub or "-", len(new_sections), int(has_rn), int(has_x), cnt, dest.name))

    # 控制台总览
    print(f"{'Skill':<5} {'Sub':<25} {'#sec':>4} {'Rn':>3} {'X':>3} {'#cond':>5}  文件")
    print("-" * 90)
    for r in rows:
        print(f"{r[0]:<5} {r[1]:<25} {r[2]:>4} {r[3]:>3} {r[4]:>3} {r[5]:>5}  {r[6]}")
    print(f"\n共 {len(rows)} 个 source/all/*.md 已生成")


if __name__ == "__main__":
    main()
