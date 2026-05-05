#!/bin/bash
cd /Users/kellyyang/Desktop/web-bench

run_eval() {
  local name="$1" project="$2" skill="$3"
  echo ""
  echo "========== $name =========="
  echo "开始: $(date)"
  
  if [ -z "$skill" ]; then
    echo "{ models: [\"claude-4-0-sonnet-latest\"], projects: [\"$project\"], hash: \"$name\" }" > apps/eval/src/config.json5
  else
    echo "{ models: [\"claude-4-0-sonnet-latest\"], projects: [\"$project\"], systemPrompt: \"$skill\", hash: \"$name\" }" > apps/eval/src/config.json5
  fi
  
  rush eval 2>&1 | tee ~/pilot-${name}.log
  echo "结束: $(date)"
}

run_eval "pilot3-react-vanilla"       "@web-bench/react"     ""
run_eval "pilot3-react-curated-S03"   "@web-bench/react"     "skills-collection/S03-react-best-practices/SKILL.md"
run_eval "pilot4-nextjs-vanilla"      "@web-bench/nextjs"    ""
run_eval "pilot4-nextjs-curated-S06"  "@web-bench/nextjs"    "skills-collection/S06-next-best-practices/SKILL.md"
run_eval "pilot5-express-vanilla"     "@web-bench/expressjs" ""
run_eval "pilot5-express-curated-S15" "@web-bench/expressjs" "skills-collection/S15-backend-patterns/SKILL.md"

echo ""
echo "========== 全部完成！=========="