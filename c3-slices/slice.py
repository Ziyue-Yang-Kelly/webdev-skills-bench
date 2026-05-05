#!/usr/bin/env python3
"""
slice.py v2 — 按 7 切片(F/O/Rp/Rn/X/L/S) 派生 C3a–e 变体
                带 bullet-level 预处理:对混合 Rp+Rn 的节,按句首启发式
                把 bullets 拆到 Rp/Rn 两堆,生成两个虚拟子节。

输入:
  - skills-collection/<skill>/.../SKILL.md (原始,不修改)
  - 本脚本顶部的 SLICE_MAPS dict (每个 skill 的 section→slice 标注)

输出:
  - c3-slices/source/<skill_id>.md  (预处理后的完整 SKILL.md;混合节已拆)
  - c3-slices/derived/<skill_id>/c3{a,b,c,d,e}.md  (5 个变体)

变体配方:
  C3a: F + O + Rp
  C3b: F + O + Rp + Rn
  C3c: F + O + X
  C3d: F + O + Rp + L
  C3e: F + O + Rp + Rn + X

退化规则:若某 skill 缺某切片,则相邻变体生成同一份内容。
"""
from __future__ import annotations
import re
from pathlib import Path

_CANDIDATES = [
    Path("/sessions/adoring-relaxed-goodall/mnt/web-bench"),
    Path("/Volumes/Lexar/web-bench"),
    Path("/Users/kellyyang/Desktop/web-bench"),
]
WEB_BENCH = next((p for p in _CANDIDATES if p.exists()), _CANDIDATES[0])
SKILLS = WEB_BENCH / "skills-collection"
SOURCE_OUT = WEB_BENCH / "c3-slices" / "source"
DERIVED_OUT = WEB_BENCH / "c3-slices" / "derived"

WINNERS = [
    # v7.7 锁定:10 个正收益对,每对 ≥ 2 个 C3 条件可对比
    # rank, skill, project, src
    ("S29-vite",          "vite",          "S29-vite-bundler/vite/SKILL.md"),
    ("S30-float",         "float",         "S30-css-layout/css/SKILL.md"),
    ("S13-svg",           "svg",           "S13-javascript-pro/SKILL.md"),
    ("S23-stylus",        "stylus",        "S23-sass-best-practices/scss-best-practices/SKILL.md"),
    ("S31-esmodule",      "esmodule",      "S31-js-dom-web-components/html/SKILL.md"),
    ("S04-jotai",         "jotai",         "S04-composition-patterns/SKILL.md"),
    ("S15-fastify",       "fastify",       "S15-backend-patterns/SKILL.md"),
    ("S07-fastify-react", "fastify-react", "S07-react-expert/SKILL.md"),
    # v7.7 新增:替换原 v7.6 的 S05-survey、S22-svelte(只 1 个 C3 条件,不合格)
    ("S01-unocss",        "unocss",        "S01-frontend-design/SKILL.md"),
    ("S03-nextjs",        "nextjs",        "S03-react-best-practices/SKILL.md"),
]

# section_idx → 切片标签集合。带 {Rp, Rn} 的会触发 bullet-level 拆分。
SLICE_MAPS = {
    "S29-vite": {
        0: {"O"},
        1: {"Rp"},  # ## Key Principles
        2: {"X"}, 3: {"X"}, 4: {"X"}, 5: {"X"}, 6: {"X"}, 7: {"X"},
        8: {"X"}, 9: {"X"}, 10: {"X"}, 11: {"X"}, 12: {"X"}, 13: {"X"},
        14: {"Rp"},  # ## Best Practices
    },
    "S30-float": {
        0: {"O"},
        1: {"Rp"},                 # ## Core Principles
        2: {"Rp"},                 # ## Layout Techniques
        3: {"Rp", "Rn"},           # ## Units and Typography
        4: {"Rp"},                 # ## CSS Variables
        5: {"Rp", "Rn"},           # ## Naming Conventions
        6: {"Rp", "Rn"},           # ## Specificity Management
        7: {"Rp"},                 # ## Responsive Design
        8: {"Rp", "Rn"},           # ## Performance
        9: {"Rp"},                 # ## Modern CSS Features
        10: {"Rp"},                # ## Organization
        11: {"Rp"},                # ## Browser Compatibility
        12: {"Rp", "Rn"},          # ## Accessibility
    },
    "S13-svg": {
        0: {"O"},
        1: {"O"},                  # ## When to Use This Skill
        2: {"Rp"},                 # ## Core Workflow
        3: {"Rp"},                 # ## Reference Guide(原标 S,实为"load these references"祈使句)
        4: {"Rp", "Rn"},           # ## Constraints (MUST DO/MUST NOT DO);ES2023+ 版本归入 Rp
        5: {"X"},                  # ## Key Patterns with Examples
        6: {"Rp"},                 # ## Output Templates
    },
    "S23-stylus": {
        0: {"O"},
        1: {"Rp"},                 # ## Key Principles(只有"DRY"在括号里,不算 Rn)
        2: {"X"}, 3: {"X"}, 4: {"X"}, 5: {"X"}, 6: {"X"}, 7: {"X"},
        8: {"X"}, 9: {"X"},
        10: {"Rp", "Rn"},          # ## Performance Best Practices(纯 bullets,有 Avoid/Never)
        11: {"X"},                 # ## Modern SCSS Features
        12: {"Rp"},                # ## Code Style(纯 bullets,正向规则)
    },
    "S31-esmodule": {
        0: {"O"},
        1: {"Rp"},
        2: {"Rp"},
        3: {"Rp", "Rn"},           # ## Interactive Elements
        4: {"Rp"},
        5: {"Rp"},
        6: {"Rp", "Rn"},           # ## Best Practices(Deprecated Elements 子段)
        7: {"Rp"},
        8: {"Rp"},
        9: {"Rp"},
    },
    "S04-jotai": {
        0: {"O"},
        1: {"O"},                  # ## When to Apply
        2: {"Rp"},                 # ## Rule Categories by Priority(表格,纯介绍)
        3: {"Rp", "Rn"},           # ## Quick Reference(rule list 含 Don't;React 19+ 标记归入 Rp)
        4: {"Rp"},                 # ## How to Use(原标 S,实为指向 rules/ 的祈使句)
        5: {"Rp"},                 # ## Full Compiled Document(同上,指向 AGENTS.md)
    },
    # === top-7 到 top-10 新增 ===
    "S05-survey": {
        0: {"O"},                  # 小段引言
        1: {"Rp"},                 # ## How It Works(4 步流程)
        2: {"Rp"},                 # ## Guidelines Source(含 GitHub URL,实为"fetch this URL"祈使句)
        3: {"Rp"},                 # ## Usage(4 步流程)
    },
    "S15-fastify": {
        0: {"O"},
        1: {"O"},                  # ## When to Activate
        2: {"X"},                  # ## API Design Patterns(含 ✅/❌ 代码注释)
        3: {"X"},                  # ## Database Patterns(含 ✅/❌)
        4: {"X"},                  # ## Caching Strategies
        5: {"X"},                  # ## Error Handling Patterns
        6: {"X"},                  # ## Authentication & Authorization
        7: {"X"},                  # ## Rate Limiting
        8: {"X"},                  # ## Background Jobs & Queues
        9: {"X"},                  # ## Logging & Monitoring
        # 注:S15 的 R− 信号在代码注释 ❌ BAD 里,bullet-splitter 抓不到。
        # 因此 c3b = c3a;c3c 是真正的"X 单独"对照。
    },
    "S22-svelte": {
        0: {"O"},
        1: {"Rp"},                 # ## Core Principles
        2: {"Rp"},                 # ## Svelte 5 Runes
        3: {"Rp"},                 # ## Styling
        4: {"Rp"},                 # ## State Management
        5: {"Rp"},                 # ## SvelteKit Features
        6: {"Rp"},                 # ## Performance
        7: {"Rp"},                 # ## Internationalization
        8: {"Rp"},                 # ## Testing
        9: {"Rp"},                 # ## Accessibility
        # 全 bullets,无 Rn(只 Rp),无 X,无 L,无 S → 只有 c3a 与 c3c=F+O 两档
    },
    "S07-fastify-react": {
        0: {"O"},                  # 引言(含"React 18+"版本提示,归入 O)
        1: {"O"},                  # ## When to Use This Skill
        2: {"Rp"},                 # ## Core Workflow
        3: {"Rp"},                 # ## Reference Guide(原标 S,实为"load these references")
        4: {"X"},                  # ## Key Patterns(3 段 ```tsx)
        5: {"Rp", "Rn"},           # ## Constraints(### MUST DO / ### MUST NOT DO)
        6: {"Rp"},                 # ## Output Templates
        7: {"Rp"},                 # ## Knowledge Reference(技术清单)
    },
    # === v7.7 新增 ===
    "S01-unocss": {
        # 3 节;X=0(无代码块);Rn 体现在 bullets 中"Avoid generic fonts"等内联词
        0: {"O"},                              # 引言
        1: {"Rp", "Rn"},                       # ## Design Thinking(bullets,内含"Avoid")
        2: {"Rp", "Rn"},                       # ## Frontend Aesthetics Guidelines(同上)
    },
    "S03-nextjs": {
        # 6 节;X=0(代码块只有 path 列表,经严格判定不计 X);
        # Rn 在 Quick Reference bullets 里("Don't define components inside components"等)
        0: {"O"},
        1: {"O"},                              # ## When to Apply
        2: {"Rp"},                             # ## Rule Categories by Priority
        3: {"Rp", "Rn"},                       # ## Quick Reference(8 大类规则,含 Don't 句)
        4: {"Rp"},                             # ## How to Use(指向 rules/*.md)
        5: {"Rp"},                             # ## Full Compiled Document
    },
}

RECIPES = {
    "c3a": {"F", "O", "Rp"},
    "c3b": {"F", "O", "Rp", "Rn"},
    "c3c": {"F", "O", "X"},
    # 注:v7.5 简化——
    # c3d (Rp+L) 砍除:版本约束在所有 winner 上嵌在 Rp 句子内,无法单独剥离。
    # c3e (Rp+Rn+X) 砍除:5 个切片穷尽 Skill 内容,c3e ≡ C1(完整版),与主实验 C1 重复。
    # L、S 标签也作废——原标 S 的章节(如 ## Reference Guide) 视为 Rp(指向外部资源的祈使句)。
}

# Rn 启发式:bullet 句首或显著词
RN_FIRST = re.compile(
    r"^(\s*[-*]\s+)?(avoid|never|don'?t|do not|stop|forget|skip)\b",
    re.IGNORECASE,
)
RN_INLINE = re.compile(
    r"❌|\bnever use\b|\bavoid\b",
    re.IGNORECASE,
)


def split_sections(text: str) -> tuple[str, list[tuple[str, str]]]:
    """Frontmatter + ## 二级节列表(idx 0 = 文档开头/# 一级标题)"""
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


def classify_bullet(line: str) -> str:
    """Rp / Rn 二分类。非 bullet 返回 None。"""
    if not re.match(r"^\s*[-*]\s+", line):
        return None  # 非 bullet
    if RN_FIRST.match(line):
        return "Rn"
    if RN_INLINE.search(line):
        return "Rn"
    return "Rp"


def split_mixed_bullets(header: str, body: str) -> tuple[str, str]:
    """
    把混合 Rp+Rn 节按 bullet 拆成两段。
    返回 (rp_section_text, rn_section_text),都包含改写后的 ## header。

    支持两种线索:
      (a) ### 子节标题包含"must not / never / anti / avoid / negative / don't"
          → 此后所有 bullet 默认进 Rn 桶
          子节标题包含"must do / positive / guideline / rule"
          → 此后所有 bullet 默认进 Rp 桶
      (b) 单条 bullet 句首关键词(Avoid/Never/Don't/❌)→ 覆盖默认桶
    """
    lines = body.split("\n")
    preamble: list[str] = []
    rp_bullets: list[str] = []
    rn_bullets: list[str] = []
    sub_buffer: list[str] = []

    current_bucket = None         # 当前 bullet 的桶(Rp / Rn / None)
    section_default = None        # ### 子节设置的默认桶(Rp / Rn / None)
    in_code = False

    SUB_RN = re.compile(r"must\s+not|never|anti[- ]?pattern|avoid|negative|don'?t|❌", re.IGNORECASE)
    SUB_RP = re.compile(r"must\s+do|positive|good\s+practice|guidelines?|rules?\s+to\s+follow", re.IGNORECASE)

    def flush_sub():
        nonlocal sub_buffer, current_bucket
        if sub_buffer and current_bucket:
            (rp_bullets if current_bucket == "Rp" else rn_bullets).extend(sub_buffer)
        sub_buffer = []

    for line in lines:
        # 代码块开关
        if line.strip().startswith("```"):
            in_code = not in_code
            (sub_buffer if current_bucket else preamble).append(line)
            continue
        if in_code:
            (sub_buffer if current_bucket else preamble).append(line)
            continue

        # ### 子节标题:更新 section_default
        if line.lstrip().startswith("###"):
            flush_sub()
            current_bucket = None
            txt = line.lstrip("#").strip().lower()
            if SUB_RN.search(txt):
                section_default = "Rn"
            elif SUB_RP.search(txt):
                section_default = "Rp"
            else:
                section_default = None
            preamble.append(line)
            continue

        cls = classify_bullet(line)
        if cls in ("Rp", "Rn"):
            # 单条 bullet 句首关键词优先;否则用 section_default;再否则用 cls
            chosen = cls
            if cls == "Rp" and section_default == "Rn":
                chosen = "Rn"  # 在 ### MUST NOT DO 子节内,即便 bullet 句首是动词也归 Rn
            elif cls == "Rp" and section_default == "Rp":
                chosen = "Rp"
            flush_sub()
            current_bucket = chosen
            sub_buffer.append(line)
        else:
            if current_bucket and (line.startswith("  ") or line.startswith("\t") or line.strip() == ""):
                sub_buffer.append(line)
            else:
                flush_sub()
                current_bucket = None
                preamble.append(line)
    flush_sub()

    # 头标改写
    base_header = header.strip()
    rp_header = f"{base_header} (Positive Rules)" if rp_bullets else None
    rn_header = f"{base_header} (Anti-Patterns)" if rn_bullets else None

    rp_text = ""
    if rp_header:
        rp_text = rp_header + "\n"
        if preamble:
            rp_text += "\n".join(preamble).rstrip() + "\n"
        rp_text += "\n".join(rp_bullets).rstrip()

    rn_text = ""
    if rn_header:
        rn_text = rn_header + "\n" + "\n".join(rn_bullets).rstrip()

    return rp_text, rn_text


def preprocess(text: str, slice_map: dict[int, set[str]]
               ) -> tuple[str, list[tuple[str, str]], dict[int, set[str]]]:
    """
    预处理:把混合 Rp+Rn 的节拆成两个虚拟节。
    返回 (frontmatter, new_sections_with_combined_text, new_slice_map)
    new_sections 元素是 (header, body) 二元组(已重组),new_slice_map 用 new idx。
    """
    fm, sections = split_sections(text)
    new_sections: list[tuple[str, str]] = []
    new_map: dict[int, set[str]] = {}
    new_idx = 0

    for old_idx, (header, body) in enumerate(sections):
        labels = slice_map.get(old_idx, set())
        # 触发拆分的条件:同时含 Rp 和 Rn(允许带 L)
        if {"Rp", "Rn"}.issubset(labels) and header:
            rp_text, rn_text = split_mixed_bullets(header, body)
            other_labels = labels - {"Rp", "Rn"}  # 例如 L
            if rp_text:
                # 解析回 (header, body)
                lines = rp_text.split("\n", 1)
                new_h = "## " + lines[0].lstrip("# ").strip() if not lines[0].startswith("##") else lines[0]
                new_b = lines[1] if len(lines) > 1 else ""
                new_sections.append((new_h, new_b))
                new_map[new_idx] = {"Rp"} | other_labels
                new_idx += 1
            if rn_text:
                lines = rn_text.split("\n", 1)
                new_h = "## " + lines[0].lstrip("# ").strip() if not lines[0].startswith("##") else lines[0]
                new_b = lines[1] if len(lines) > 1 else ""
                new_sections.append((new_h, new_b))
                new_map[new_idx] = {"Rn"}
                new_idx += 1
        else:
            new_sections.append((header, body))
            new_map[new_idx] = labels
            new_idx += 1
    return fm, new_sections, new_map


def assemble(fm: str, sections: list[tuple[str, str]], include_fm=True) -> str:
    """重组成完整 markdown(用于 source/<skill>.md 与变体)"""
    out: list[str] = []
    if include_fm and fm:
        out.append(fm)
    for header, body in sections:
        if header:
            out.append(header)
        if body.strip():
            out.append(body)
    return "\n\n".join(out).strip() + "\n"


def build_variant(fm: str, sections: list[tuple[str, str]],
                  slice_map: dict[int, set[str]], recipe: set[str]) -> str:
    keep_sections: list[tuple[str, str]] = []
    for idx, (header, body) in enumerate(sections):
        labels = slice_map.get(idx, set())
        if labels & recipe:
            keep_sections.append((header, body))
    return assemble(fm, keep_sections, include_fm=("F" in recipe))


# 每个变体所必需的"差异化切片"——即该变体相对 c3a 多出来的切片
# 若 skill 不含此切片,该变体不适用(N/A),不生成文件
VARIANT_REQUIRED_SLICE = {
    "c3a": None,  # 总是适用(每个 skill 都有 F+O+Rp)
    "c3b": "Rn",  # 反模式存在才适用
    "c3c": "X",   # 示例代码存在才适用
}


def has_slice(slice_map: dict[int, set[str]], slice_label: str) -> bool:
    """skill 是否含给定切片(任一节有该标签)"""
    return any(slice_label in labels for labels in slice_map.values())


def main():
    SOURCE_OUT.mkdir(parents=True, exist_ok=True)
    DERIVED_OUT.mkdir(parents=True, exist_ok=True)
    print(f"WEB_BENCH = {WEB_BENCH}")
    print(f"派生 6 winners → source/, derived/\n")

    for skill_id, project, src_rel in WINNERS:
        src = SKILLS / src_rel
        if not src.exists():
            print(f"❌ 缺文件:{src}")
            continue
        text = src.read_text()
        slice_map = SLICE_MAPS[skill_id]

        # 预处理
        fm, sections, new_map = preprocess(text, slice_map)

        # 写 source/<skill>.md
        source_path = SOURCE_OUT / f"{skill_id}.md"
        source_path.write_text(assemble(fm, sections))

        skill_dir = DERIVED_OUT / skill_id
        skill_dir.mkdir(parents=True, exist_ok=True)

        print(f"=== {skill_id} ({project}) ===")
        print(f"  原文:{len(text)} B  →  预处理后 source/{skill_id}.md ({source_path.stat().st_size} B,{len(sections)} 节)")
        for idx, (header, _) in enumerate(sections):
            labels = "+".join(sorted(new_map.get(idx, {"?"})))
            preview = (header or "(intro)")[:65]
            print(f"  [{idx:2d}] {labels:8s} {preview}")

        # 新逻辑:缺切片 → 该变体不适用(N/A),写入 NA marker(覆盖旧的退化文件)
        # USB FUSE 不允许 unlink,所以用覆写 marker 代替删除
        NA_MARKER = "<!-- C3:NA --> 该 skill 不含此变体所需切片;runner 应跳过\n"
        sizes = {}
        applicable = []
        for vname, recipe in RECIPES.items():
            req = VARIANT_REQUIRED_SLICE[vname]
            f_path = skill_dir / f"{vname}.md"
            if req is None or has_slice(new_map, req):
                content = build_variant(fm, sections, new_map, recipe)
                f_path.write_text(content)
                sizes[vname] = len(content)
                applicable.append(vname)
            else:
                f_path.write_text(NA_MARKER)
                sizes[vname] = None
        order = ["c3a", "c3b", "c3c"]
        size_str = ", ".join(
            f"{v}={sizes[v]}" if sizes[v] is not None else f"{v}=N/A"
            for v in order
        )
        print(f"  变体字节: {size_str}")
        print(f"  适用变体: {len(applicable)}({', '.join(applicable)})")
        print()


if __name__ == "__main__":
    main()
