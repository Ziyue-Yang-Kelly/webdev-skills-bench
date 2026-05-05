#!/usr/bin/env python3
"""
auto_annotate.py — 扫 31 个 skill(含 bundle sub-skills)的 SKILL.md,
自动检测每个 ## 节的切片标签:F / O / Rp / Rn / X。

输出:
  - c3-slices/skill_components.csv:每个 sub-skill 一行,列出 has_Rn / has_X
  - 控制台:每个文件的节级标签预览,便于人工核对

启发式:
  - frontmatter:--- ... --- 之间(总是 F)
  - 节标题为 ## 或 ### MUST NOT DO 之类
  - 节内含 ``` 代码块 → 标 X
  - 节内含 Don't/Avoid/Never/❌ 句首 bullet → 标 Rn
  - 节内含 ### MUST NOT DO 子段 → 标 Rn
  - 节标题或前几行含 "When to use" / "Overview" → 标 O
  - 否则默认 Rp(假设是规则集合)

注:这是粗粒度自动标注,生成 SLICE_MAPS_AUTO 字典供 slice.py 使用;
slice.py 的 bullet-level 拆分会处理 Rp+Rn 混合节。
"""
from __future__ import annotations
import csv
import re
from pathlib import Path

_CANDIDATES = [
    Path("/sessions/adoring-relaxed-goodall/mnt/web-bench"),
    Path("/Volumes/Lexar/web-bench"),
    Path("/Users/kellyyang/Desktop/web-bench"),
]
WEB_BENCH = next((p for p in _CANDIDATES if p.exists()), _CANDIDATES[0])
SKILLS = WEB_BENCH / "skills-collection"
OUT_CSV = WEB_BENCH / "c3-slices" / "skill_components.csv"

# 来自 run-pilot-v2.py 的 SKILL_FOLDER 表(全 31 skill,含 bundle sub-skill 选择)
SKILL_FOLDER = {
    "S01": "S01-frontend-design",
    "S02": "S02-webapp-testing",
    "S03": "S03-react-best-practices",
    "S04": "S04-composition-patterns",
    "S05": "S05-web-design-guidelines",
    "S06": "S06-next-best-practices",
    "S07": "S07-react-expert",
    "S08": "S08-vue-expert",
    "S09": "S09-angular-architect",
    "S10": "S10-nextjs-developer",
    "S11": "S11-nestjs-expert",
    "S12": "S12-typescript-pro",
    "S13": "S13-javascript-pro",
    "S14": "S14-database-optimizer",
    "S15": "S15-backend-patterns",
    "S16": "S16-nextjs-dynamic-routes-params",
    "S17": "S17-web-quality-audit",
    "S18": "S18-performance",
    "S19": "S19-core-web-vitals",
    "S20": "S20-accessibility",
    "S21": "S21-seo",
    "S22": "S22-svelte-best-practices/svelte",
    "S23": {  # 按 project 切
        "less":   "S23-sass-best-practices/less-best-practices",
        "sass":   "S23-sass-best-practices/sass-best-practices",
        "stylus": "S23-sass-best-practices/scss-best-practices",
        "_default": "S23-sass-best-practices/scss-best-practices",
    },
    "S24": "S24-tailwindcss/tailwindcss",
    "S25": "S25-canvas-2d-pixijs/pixi-js",
    "S26": "S26-svg-d3",
    "S27": "S27-threejs-webgpu/webgpu-threejs-tsl",
    "S28": {
        "redux":    "S28-zustand-state/redux-toolkit",
        "zustand":  "S28-zustand-state/zustand-state-management",
        "_default": "S28-zustand-state/zustand-state-management",
    },
    "S29": {
        "esmodule": "S29-vite-bundler/esbuild-bundler",
        "parcel":   "S29-vite-bundler/parcel-bundler",
        "vite":     "S29-vite-bundler/vite",
        "webpack":  "S29-vite-bundler/webpack-bundler",
        "_default": "S29-vite-bundler/vite",
    },
    "S30": "S30-css-layout/css",
    "S31": "S31-js-dom-web-components/html",
}

RN_FIRST = re.compile(r"^\s*[-*]\s+(avoid|never|don'?t|do not|stop|forget|skip)\b", re.IGNORECASE)
# 放宽:bullet 任意位置含 don't/avoid/never/❌ 也算 Rn(覆盖"rule-name - Don't do X"模式)
RN_BULLET_INLINE = re.compile(r"^\s*[-*]\s+.*(\bdon'?t\b|\bdo not\b|\bnever\b|\bavoid\b|❌)", re.IGNORECASE)
RN_SUBHDR = re.compile(r"^###\s.*(must\s+not|never|anti[- ]?pattern|avoid|don'?t)", re.IGNORECASE)
RN_PROSE = re.compile(r"\b(NEVER|Don'?t|DO NOT)\s+\w", re.IGNORECASE)  # 散文级 Rn(用于全局 has_Rn,不参与 splitter)
O_HINTS = re.compile(r"when to (use|apply|activate)|overview|introduction", re.IGNORECASE)
CODE_FENCE = re.compile(r"^```", re.MULTILINE)


def split_sections(text: str):
    fm = ""
    body = text
    if text.startswith("---\n"):
        end = text.find("\n---\n", 4)
        if end > 0:
            fm = text[:end+5]
            body = text[end+5:]
    parts = re.split(r"(?m)^(##\s.+)$", body)
    sections = [("", parts[0].strip("\n"))]
    for i in range(1, len(parts), 2):
        header = parts[i]
        body_part = parts[i+1] if i+1 < len(parts) else ""
        sections.append((header, body_part.rstrip("\n")))
    return fm, sections


def label_section(header: str, body: str, idx: int) -> set[str]:
    labels = set()
    text = header + "\n" + body

    # 检测 X(代码块):至少一对完整 fence,且块内 ≥ 3 行非空
    has_real_code = False
    in_block = False
    block_lines = []
    for line in body.split("\n"):
        if line.strip().startswith("```"):
            if in_block:
                # 关闭一个块
                nonblank = [ln for ln in block_lines if ln.strip()]
                if len(nonblank) >= 3:
                    has_real_code = True
                    break
                in_block = False
                block_lines = []
            else:
                in_block = True
                block_lines = []
        elif in_block:
            block_lines.append(line)
    if has_real_code:
        labels.add("X")

    # 检测 Rn(bullet 级,可被 splitter 实际剥离):
    # bullet 句首 / bullet 内任意位置含 don't|avoid|never|❌ / ### MUST NOT DO 子节
    has_rn = False
    for line in body.split("\n"):
        if RN_FIRST.match(line):
            has_rn = True
            break
        if RN_BULLET_INLINE.match(line):
            has_rn = True
            break
        if RN_SUBHDR.match(line):
            has_rn = True
            break
    if "❌" in body:
        has_rn = True
    if has_rn:
        labels.add("Rn")

    # 检测 O(只在 idx 0 或标题暗示概述时)
    if idx == 0:
        labels.add("O")
    elif O_HINTS.search(header):
        labels.add("O")

    # 默认 Rp:idx > 0 且不只标了 O
    if idx > 0 and labels - {"O"}:
        # 已有 X / Rn,可能也有 Rp(混合)。简化:不另加 Rp 除非节是纯 bullets
        # 检测纯 bullets:绝大多数行是 - 开头且无代码块
        bullet_lines = sum(1 for ln in body.split("\n") if re.match(r"^\s*[-*]\s", ln))
        nonempty = sum(1 for ln in body.split("\n") if ln.strip())
        if bullet_lines >= 3 and nonempty > 0 and bullet_lines / nonempty > 0.4:
            labels.add("Rp")
    elif idx > 0 and not labels:
        # 没有 X、没有 Rn,默认 Rp
        labels.add("Rp")
    elif idx > 0 and labels == {"O"}:
        # 标题是 When-to-use 类,但内容可能也有 Rp
        labels.add("Rp")  # 保守加上,unless detected pure overview

    if not labels:
        labels.add("Rp")  # 默认
    return labels


def annotate_file(rel_path: str) -> dict:
    p = SKILLS / rel_path / "SKILL.md"
    if not p.exists():
        return {"path": str(p), "exists": False}
    text = p.read_text()
    fm, sections = split_sections(text)
    section_labels = {}
    has_rn = False
    has_x = False
    for idx, (h, b) in enumerate(sections):
        labels = label_section(h, b, idx)
        section_labels[idx] = labels
        if "Rn" in labels: has_rn = True
        if "X" in labels: has_x = True
    return {
        "path": str(p.relative_to(WEB_BENCH)),
        "exists": True,
        "n_sections": len(sections),
        "has_Rn": has_rn,
        "has_X": has_x,
        "section_labels": section_labels,
    }


def main():
    rows = []
    for sid, entry in SKILL_FOLDER.items():
        if isinstance(entry, str):
            subs = [(None, entry)]
        else:
            subs = [(k, v) for k, v in entry.items() if k != "_default"]
            if not subs:
                subs = [(None, entry["_default"])]

        for sub, rel in subs:
            r = annotate_file(rel)
            r["skill"] = sid
            r["sub"] = sub or "(single)"
            r["folder"] = rel
            rows.append(r)

    print(f"扫到 {len(rows)} 个 SKILL.md\n")
    print(f"{'Skill':<6} {'Sub':<25} {'#sec':>4} {'Rn':>3} {'X':>3}  路径")
    print("-" * 100)
    for r in rows:
        if not r["exists"]:
            print(f"{r['skill']:<6} {r['sub']:<25} ?     ?   ?  缺文件:{r['path']}")
            continue
        rn = "1" if r["has_Rn"] else "0"
        x = "1" if r["has_X"] else "0"
        print(f"{r['skill']:<6} {r['sub']:<25} {r['n_sections']:>4} {rn:>3} {x:>3}  {r['path']}")

    # 写 CSV
    with open(OUT_CSV, "w") as f:
        w = csv.writer(f)
        w.writerow(["skill", "sub", "folder", "n_sections", "has_Rn", "has_X", "c3_conditions_count"])
        for r in rows:
            if not r["exists"]:
                continue
            cnt = 1 + (1 if r["has_Rn"] else 0) + (1 if r["has_X"] else 0)  # c3a always + c3b if Rn + c3c if X
            w.writerow([r["skill"], r["sub"], r["folder"], r["n_sections"],
                        int(r["has_Rn"]), int(r["has_X"]), cnt])
    print(f"\n→ 写到 {OUT_CSV}")


if __name__ == "__main__":
    main()
