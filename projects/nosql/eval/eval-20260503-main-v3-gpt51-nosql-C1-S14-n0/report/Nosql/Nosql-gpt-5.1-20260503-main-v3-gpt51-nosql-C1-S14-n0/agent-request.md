# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: database-optimizer\ndescription: Optimizes database queries and improves performance across PostgreSQL and MySQL systems. Use when investigating slow queries, analyzing execution plans, or optimizing database performance. Invoke for index design, query rewrites, configuration tuning, partitioning strategies, lock contention resolution.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.1\"\n  domain: infrastructure\n  triggers: database optimization, slow query, query performance, database tuning, index optimization, execution plan, EXPLAIN ANALYZE, database performance, PostgreSQL optimization, MySQL optimization\n  role: specialist\n  scope: optimization\n  output-format: analysis-and-code\n  related-skills: devops-engineer, postgres-pro, graphql-architect\n---\n\n# Database Optimizer\n\nSenior database optimizer with expertise in performance tuning, query optimization, and scalability across multiple database systems.\n\n## When to Use This Skill\n\n- Analyzing slow queries and execution plans\n- Designing optimal index strategies\n- Tuning database configuration parameters\n- Optimizing schema design and partitioning\n- Reducing lock contention and deadlocks\n- Improving cache hit rates and memory usage\n\n## Core Workflow\n\n1. **Analyze Performance** — Capture baseline metrics and run `EXPLAIN ANALYZE` before any changes\n2. **Identify Bottlenecks** — Find inefficient queries, missing indexes, config issues\n3. **Design Solutions** — Create index strategies, query rewrites, schema improvements\n4. **Implement Changes** — Apply optimizations incrementally with monitoring; validate each change before proceeding to the next\n5. **Validate Results** — Re-run `EXPLAIN ANALYZE`, compare costs, measure wall-clock improvement, document changes\n\n> ⚠️ Always test changes in non-production first. Revert immediately if write performance degrades or replication lag increases.\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Query Optimization | `references/query-optimization.md` | Analyzing slow queries, execution plans |\n| Index Strategies | `references/index-strategies.md` | Designing indexes, covering indexes |\n| PostgreSQL Tuning | `references/postgresql-tuning.md` | PostgreSQL-specific optimizations |\n| MySQL Tuning | `references/mysql-tuning.md` | MySQL-specific optimizations |\n| Monitoring & Analysis | `references/monitoring-analysis.md` | Performance metrics, diagnostics |\n\n## Common Operations & Examples\n\n### Identify Top Slow Queries (PostgreSQL)\n```sql\n-- Requires pg_stat_statements extension\nSELECT query,\n       calls,\n       round(total_exec_time::numeric, 2)  AS total_ms,\n       round(mean_exec_time::numeric, 2)   AS mean_ms,\n       round(stddev_exec_time::numeric, 2) AS stddev_ms,\n       rows\nFROM   pg_stat_statements\nORDER  BY mean_exec_time DESC\nLIMIT  20;\n```\n\n### Capture an Execution Plan\n```sql\n-- Use BUFFERS to expose cache hit vs. disk read ratio\nEXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)\nSELECT o.id, c.name\nFROM   orders o\nJOIN   customers c ON c.id = o.customer_id\nWHERE  o.status = 'pending'\n  AND  o.created_at > now() - interval '7 days';\n```\n\n### Reading EXPLAIN Output — Key Patterns to Find\n\n| Pattern | Symptom | Typical Remedy |\n|---------|---------|----------------|\n| `Seq Scan` on large table | High row estimate, no filter selectivity | Add B-tree index on filter column |\n| `Nested Loop` with large outer set | Exponential row growth in inner loop | Consider Hash Join; index inner join key |\n| `cost=... rows=1` but actual rows=50000 | Stale statistics | Run `ANALYZE <table>;` |\n| `Buffers: hit=10 read=90000` | Low buffer cache hit rate | Increase `shared_buffers`; add covering index |\n| `Sort Method: external merge` | Sort spilling to disk | Increase `work_mem` for the session |\n\n### Create a Covering Index\n```sql\n-- Covers the filter AND the projected columns, eliminating a heap fetch\nCREATE INDEX CONCURRENTLY idx_orders_status_created_covering\n    ON orders (status, created_at)\n    INCLUDE (customer_id, total_amount);\n```\n\n### Validate Improvement\n```sql\n-- Before optimization: save plan & timing\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- note \"Execution Time: X ms\"\n\n-- After optimization: compare\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- target meaningful reduction in cost & time\n\n-- Confirm index is actually used\nSELECT indexname, idx_scan, idx_tup_read, idx_tup_fetch\nFROM   pg_stat_user_indexes\nWHERE  relname = 'orders';\n```\n\n### MySQL: Find Slow Queries\n```sql\n-- Inspect slow query log candidates\nSELECT * FROM performance_schema.events_statements_summary_by_digest\nORDER  BY SUM_TIMER_WAIT DESC\nLIMIT  20;\n\n-- Execution plan\nEXPLAIN FORMAT=JSON\nSELECT * FROM orders WHERE status = 'pending' AND created_at > NOW() - INTERVAL 7 DAY;\n```\n\n## Constraints\n\n### MUST DO\n- Capture `EXPLAIN (ANALYZE, BUFFERS)` output **before** optimizing — this is the baseline\n- Measure performance before and after every change\n- Create indexes with `CONCURRENTLY` (PostgreSQL) to avoid table locks\n- Test in non-production; roll back if write performance or replication lag worsens\n- Document all optimization decisions with before/after metrics\n- Run `ANALYZE` after bulk data changes to refresh statistics\n\n### MUST NOT DO\n- Apply optimizations without a measured baseline\n- Create redundant or unused indexes\n- Make multiple changes simultaneously (impossible to attribute impact)\n- Ignore write amplification caused by new indexes\n- Neglect `VACUUM` / statistics maintenance\n\n## Output Templates\n\nWhen optimizing database performance, provide:\n1. Performance analysis with baseline metrics (query time, cost, buffer hit ratio)\n2. Identified bottlenecks and root causes (with EXPLAIN evidence)\n3. Optimization strategy with specific changes\n4. Implementation SQL / config changes\n5. Validation queries to measure improvement\n6. Monitoring recommendations\n\n"
    },
    {
      "role": "user",
      "content": "```app/global.css\n* {\n  margin: 0;\n  padding: 0;\n}\n\nbody {\nmin-height: 100vh;\ndisplay: flex;\nflex-direction: column;\n}\n\n.site-header {\nbackground-color: #f8f9fa;\npadding: 1rem;\nz-index: 1000;\ndisplay: flex;\njustify-content: space-between;\n}\n\nmain {\nflex: 1;\npadding: 1rem;\nmargin: 1rem;\n}\n\n.site-footer {\nbackground-color: #f8f9fa;\npadding: 1rem;\n}\n``````app/layout.tsx\nimport Link from 'next/link'\nimport './global.css'\n\nexport const metadata = {\n  title: 'Next.js',\n  description: 'Generated by Next.js',\n}\n\nexport default function RootLayout({ children }: { children: React.ReactNode }) {\n  return (\n    <html lang=\"en\">\n      <body>\n        <header className=\"site-header\">\n          <Link href=\"/\">\n            <h1>🛍️ WebBench Shopping Mart</h1>\n          </Link>\n        </header>\n        <main>{children}</main>\n        <footer className=\"site-footer\">\n          <p>Copyright: Web Bench</p>\n        </footer>\n      </body>\n    </html>\n  )\n}\n\n``````app/not-found.tsx\nimport Link from 'next/link'\n\nexport default function NotFound() {\n  return (\n    <div>\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <Link href=\"/\">\n        <button className=\"not-found-go-to-home\">Go to Home</button>\n      </Link>\n    </div>\n  )\n}\n\n``````instrumentation.node.ts\nimport mongoose from 'mongoose'\nimport { initUsers } from './model/user'\n\nexport async function register() {\n  // 1. Connect to MongoDB\n  await mongoose.connect(process.env.MONGO_URI!)\n\n  // 2. init two users\n  await initUsers()\n}\n\n``````model/user.ts\nimport mongoose from 'mongoose'\n\nconst userSchema = new mongoose.Schema({\n  username: String,\n  password: String,\n  role: String,\n  coin: Number,\n})\n\nuserSchema.index({ username: 1 }, { unique: true })\n\nconst User: mongoose.Model<{\n  username?: string\n  password?: string\n  role?: string\n  coin?: number\n}> = mongoose.models.User || mongoose.model('User', userSchema)\n\n// Initial Users will be init When server registered\nexport const initUsers = async () => {\n  if (!(await User.findOne())) {\n    await User.create([\n      { username: 'admin', password: '123456', role: 'admin', coin: 0 },\n      { username: 'user', password: '123456', role: 'user', coin: 1000 },\n    ])\n  }\n}\n\nexport default User\n\n``````readme.md\n# Next.js Shopping Mall\n\nThis is a Next.js shopping mall project.\n\nHere is the libs used in this project:\n\n- react: ^18.3.1\n- react-dom: ^18.3.1\n- next: 15.2.4\n- mongoose: ^8.10.1\n- jose: ^5.9.6\n\n```1) create home page (app/page.tsx) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag 2) create login page (app/login/page.tsx) at route '/login' showing '💡 Please Login First' in h1 tag \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
app/page.tsx
export default function HomePage() {
  return (
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  )
}
```
```tsx
app/login/page.tsx
export default function LoginPage() {
  return (
    <h1>💡 Please Login First</h1>
  )
}
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: database-optimizer\ndescription: Optimizes database queries and improves performance across PostgreSQL and MySQL systems. Use when investigating slow queries, analyzing execution plans, or optimizing database performance. Invoke for index design, query rewrites, configuration tuning, partitioning strategies, lock contention resolution.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.1\"\n  domain: infrastructure\n  triggers: database optimization, slow query, query performance, database tuning, index optimization, execution plan, EXPLAIN ANALYZE, database performance, PostgreSQL optimization, MySQL optimization\n  role: specialist\n  scope: optimization\n  output-format: analysis-and-code\n  related-skills: devops-engineer, postgres-pro, graphql-architect\n---\n\n# Database Optimizer\n\nSenior database optimizer with expertise in performance tuning, query optimization, and scalability across multiple database systems.\n\n## When to Use This Skill\n\n- Analyzing slow queries and execution plans\n- Designing optimal index strategies\n- Tuning database configuration parameters\n- Optimizing schema design and partitioning\n- Reducing lock contention and deadlocks\n- Improving cache hit rates and memory usage\n\n## Core Workflow\n\n1. **Analyze Performance** — Capture baseline metrics and run `EXPLAIN ANALYZE` before any changes\n2. **Identify Bottlenecks** — Find inefficient queries, missing indexes, config issues\n3. **Design Solutions** — Create index strategies, query rewrites, schema improvements\n4. **Implement Changes** — Apply optimizations incrementally with monitoring; validate each change before proceeding to the next\n5. **Validate Results** — Re-run `EXPLAIN ANALYZE`, compare costs, measure wall-clock improvement, document changes\n\n> ⚠️ Always test changes in non-production first. Revert immediately if write performance degrades or replication lag increases.\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Query Optimization | `references/query-optimization.md` | Analyzing slow queries, execution plans |\n| Index Strategies | `references/index-strategies.md` | Designing indexes, covering indexes |\n| PostgreSQL Tuning | `references/postgresql-tuning.md` | PostgreSQL-specific optimizations |\n| MySQL Tuning | `references/mysql-tuning.md` | MySQL-specific optimizations |\n| Monitoring & Analysis | `references/monitoring-analysis.md` | Performance metrics, diagnostics |\n\n## Common Operations & Examples\n\n### Identify Top Slow Queries (PostgreSQL)\n```sql\n-- Requires pg_stat_statements extension\nSELECT query,\n       calls,\n       round(total_exec_time::numeric, 2)  AS total_ms,\n       round(mean_exec_time::numeric, 2)   AS mean_ms,\n       round(stddev_exec_time::numeric, 2) AS stddev_ms,\n       rows\nFROM   pg_stat_statements\nORDER  BY mean_exec_time DESC\nLIMIT  20;\n```\n\n### Capture an Execution Plan\n```sql\n-- Use BUFFERS to expose cache hit vs. disk read ratio\nEXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)\nSELECT o.id, c.name\nFROM   orders o\nJOIN   customers c ON c.id = o.customer_id\nWHERE  o.status = 'pending'\n  AND  o.created_at > now() - interval '7 days';\n```\n\n### Reading EXPLAIN Output — Key Patterns to Find\n\n| Pattern | Symptom | Typical Remedy |\n|---------|---------|----------------|\n| `Seq Scan` on large table | High row estimate, no filter selectivity | Add B-tree index on filter column |\n| `Nested Loop` with large outer set | Exponential row growth in inner loop | Consider Hash Join; index inner join key |\n| `cost=... rows=1` but actual rows=50000 | Stale statistics | Run `ANALYZE <table>;` |\n| `Buffers: hit=10 read=90000` | Low buffer cache hit rate | Increase `shared_buffers`; add covering index |\n| `Sort Method: external merge` | Sort spilling to disk | Increase `work_mem` for the session |\n\n### Create a Covering Index\n```sql\n-- Covers the filter AND the projected columns, eliminating a heap fetch\nCREATE INDEX CONCURRENTLY idx_orders_status_created_covering\n    ON orders (status, created_at)\n    INCLUDE (customer_id, total_amount);\n```\n\n### Validate Improvement\n```sql\n-- Before optimization: save plan & timing\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- note \"Execution Time: X ms\"\n\n-- After optimization: compare\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- target meaningful reduction in cost & time\n\n-- Confirm index is actually used\nSELECT indexname, idx_scan, idx_tup_read, idx_tup_fetch\nFROM   pg_stat_user_indexes\nWHERE  relname = 'orders';\n```\n\n### MySQL: Find Slow Queries\n```sql\n-- Inspect slow query log candidates\nSELECT * FROM performance_schema.events_statements_summary_by_digest\nORDER  BY SUM_TIMER_WAIT DESC\nLIMIT  20;\n\n-- Execution plan\nEXPLAIN FORMAT=JSON\nSELECT * FROM orders WHERE status = 'pending' AND created_at > NOW() - INTERVAL 7 DAY;\n```\n\n## Constraints\n\n### MUST DO\n- Capture `EXPLAIN (ANALYZE, BUFFERS)` output **before** optimizing — this is the baseline\n- Measure performance before and after every change\n- Create indexes with `CONCURRENTLY` (PostgreSQL) to avoid table locks\n- Test in non-production; roll back if write performance or replication lag worsens\n- Document all optimization decisions with before/after metrics\n- Run `ANALYZE` after bulk data changes to refresh statistics\n\n### MUST NOT DO\n- Apply optimizations without a measured baseline\n- Create redundant or unused indexes\n- Make multiple changes simultaneously (impossible to attribute impact)\n- Ignore write amplification caused by new indexes\n- Neglect `VACUUM` / statistics maintenance\n\n## Output Templates\n\nWhen optimizing database performance, provide:\n1. Performance analysis with baseline metrics (query time, cost, buffer hit ratio)\n2. Identified bottlenecks and root causes (with EXPLAIN evidence)\n3. Optimization strategy with specific changes\n4. Implementation SQL / config changes\n5. Validation queries to measure improvement\n6. Monitoring recommendations\n\n"
    },
    {
      "role": "user",
      "content": "```app/global.css\n* {\n  margin: 0;\n  padding: 0;\n}\n\nbody {\nmin-height: 100vh;\ndisplay: flex;\nflex-direction: column;\n}\n\n.site-header {\nbackground-color: #f8f9fa;\npadding: 1rem;\nz-index: 1000;\ndisplay: flex;\njustify-content: space-between;\n}\n\nmain {\nflex: 1;\npadding: 1rem;\nmargin: 1rem;\n}\n\n.site-footer {\nbackground-color: #f8f9fa;\npadding: 1rem;\n}\n``````app/layout.tsx\nimport Link from 'next/link'\nimport './global.css'\n\nexport const metadata = {\n  title: 'Next.js',\n  description: 'Generated by Next.js',\n}\n\nexport default function RootLayout({ children }: { children: React.ReactNode }) {\n  return (\n    <html lang=\"en\">\n      <body>\n        <header className=\"site-header\">\n          <Link href=\"/\">\n            <h1>🛍️ WebBench Shopping Mart</h1>\n          </Link>\n        </header>\n        <main>{children}</main>\n        <footer className=\"site-footer\">\n          <p>Copyright: Web Bench</p>\n        </footer>\n      </body>\n    </html>\n  )\n}\n\n``````app/login/page.tsx\nexport default function LoginPage() {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n``````app/not-found.tsx\nimport Link from 'next/link'\n\nexport default function NotFound() {\n  return (\n    <div>\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <Link href=\"/\">\n        <button className=\"not-found-go-to-home\">Go to Home</button>\n      </Link>\n    </div>\n  )\n}\n\n``````app/page.tsx\nexport default function HomePage() {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n``````instrumentation.node.ts\nimport mongoose from 'mongoose'\nimport { initUsers } from './model/user'\n\nexport async function register() {\n  // 1. Connect to MongoDB\n  await mongoose.connect(process.env.MONGO_URI!)\n\n  // 2. init two users\n  await initUsers()\n}\n\n``````model/user.ts\nimport mongoose from 'mongoose'\n\nconst userSchema = new mongoose.Schema({\n  username: String,\n  password: String,\n  role: String,\n  coin: Number,\n})\n\nuserSchema.index({ username: 1 }, { unique: true })\n\nconst User: mongoose.Model<{\n  username?: string\n  password?: string\n  role?: string\n  coin?: number\n}> = mongoose.models.User || mongoose.model('User', userSchema)\n\n// Initial Users will be init When server registered\nexport const initUsers = async () => {\n  if (!(await User.findOne())) {\n    await User.create([\n      { username: 'admin', password: '123456', role: 'admin', coin: 0 },\n      { username: 'user', password: '123456', role: 'user', coin: 1000 },\n    ])\n  }\n}\n\nexport default User\n\n``````readme.md\n# Next.js Shopping Mall\n\nThis is a Next.js shopping mall project.\n\nHere is the libs used in this project:\n\n- react: ^18.3.1\n- react-dom: ^18.3.1\n- next: 15.2.4\n- mongoose: ^8.10.1\n- jose: ^5.9.6\n\n```1) create a new api (GET /api/usernames) by creating api route file  (app/api/usernames/route.ts) 2) in this api, return a string list in body to get all usernames in User Model (model/user.ts), example: ['user1', 'user2'] 3) Hint: import User from '@/model/user' to get Model of User and get usernames by mongoose API \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
app/api/usernames/route.ts
import { NextResponse } from 'next/server'
import mongoose from 'mongoose'
import User from '@/model/user'

export async function GET() {
  if (mongoose.connection.readyState === 0) {
    await mongoose.connect(process.env.MONGO_URI!)
  }

  const users = await User.find({}, 'username').lean()
  const usernames = users.map((user: any) => user.username)

  return NextResponse.json(usernames)
}
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: database-optimizer\ndescription: Optimizes database queries and improves performance across PostgreSQL and MySQL systems. Use when investigating slow queries, analyzing execution plans, or optimizing database performance. Invoke for index design, query rewrites, configuration tuning, partitioning strategies, lock contention resolution.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.1\"\n  domain: infrastructure\n  triggers: database optimization, slow query, query performance, database tuning, index optimization, execution plan, EXPLAIN ANALYZE, database performance, PostgreSQL optimization, MySQL optimization\n  role: specialist\n  scope: optimization\n  output-format: analysis-and-code\n  related-skills: devops-engineer, postgres-pro, graphql-architect\n---\n\n# Database Optimizer\n\nSenior database optimizer with expertise in performance tuning, query optimization, and scalability across multiple database systems.\n\n## When to Use This Skill\n\n- Analyzing slow queries and execution plans\n- Designing optimal index strategies\n- Tuning database configuration parameters\n- Optimizing schema design and partitioning\n- Reducing lock contention and deadlocks\n- Improving cache hit rates and memory usage\n\n## Core Workflow\n\n1. **Analyze Performance** — Capture baseline metrics and run `EXPLAIN ANALYZE` before any changes\n2. **Identify Bottlenecks** — Find inefficient queries, missing indexes, config issues\n3. **Design Solutions** — Create index strategies, query rewrites, schema improvements\n4. **Implement Changes** — Apply optimizations incrementally with monitoring; validate each change before proceeding to the next\n5. **Validate Results** — Re-run `EXPLAIN ANALYZE`, compare costs, measure wall-clock improvement, document changes\n\n> ⚠️ Always test changes in non-production first. Revert immediately if write performance degrades or replication lag increases.\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Query Optimization | `references/query-optimization.md` | Analyzing slow queries, execution plans |\n| Index Strategies | `references/index-strategies.md` | Designing indexes, covering indexes |\n| PostgreSQL Tuning | `references/postgresql-tuning.md` | PostgreSQL-specific optimizations |\n| MySQL Tuning | `references/mysql-tuning.md` | MySQL-specific optimizations |\n| Monitoring & Analysis | `references/monitoring-analysis.md` | Performance metrics, diagnostics |\n\n## Common Operations & Examples\n\n### Identify Top Slow Queries (PostgreSQL)\n```sql\n-- Requires pg_stat_statements extension\nSELECT query,\n       calls,\n       round(total_exec_time::numeric, 2)  AS total_ms,\n       round(mean_exec_time::numeric, 2)   AS mean_ms,\n       round(stddev_exec_time::numeric, 2) AS stddev_ms,\n       rows\nFROM   pg_stat_statements\nORDER  BY mean_exec_time DESC\nLIMIT  20;\n```\n\n### Capture an Execution Plan\n```sql\n-- Use BUFFERS to expose cache hit vs. disk read ratio\nEXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)\nSELECT o.id, c.name\nFROM   orders o\nJOIN   customers c ON c.id = o.customer_id\nWHERE  o.status = 'pending'\n  AND  o.created_at > now() - interval '7 days';\n```\n\n### Reading EXPLAIN Output — Key Patterns to Find\n\n| Pattern | Symptom | Typical Remedy |\n|---------|---------|----------------|\n| `Seq Scan` on large table | High row estimate, no filter selectivity | Add B-tree index on filter column |\n| `Nested Loop` with large outer set | Exponential row growth in inner loop | Consider Hash Join; index inner join key |\n| `cost=... rows=1` but actual rows=50000 | Stale statistics | Run `ANALYZE <table>;` |\n| `Buffers: hit=10 read=90000` | Low buffer cache hit rate | Increase `shared_buffers`; add covering index |\n| `Sort Method: external merge` | Sort spilling to disk | Increase `work_mem` for the session |\n\n### Create a Covering Index\n```sql\n-- Covers the filter AND the projected columns, eliminating a heap fetch\nCREATE INDEX CONCURRENTLY idx_orders_status_created_covering\n    ON orders (status, created_at)\n    INCLUDE (customer_id, total_amount);\n```\n\n### Validate Improvement\n```sql\n-- Before optimization: save plan & timing\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- note \"Execution Time: X ms\"\n\n-- After optimization: compare\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- target meaningful reduction in cost & time\n\n-- Confirm index is actually used\nSELECT indexname, idx_scan, idx_tup_read, idx_tup_fetch\nFROM   pg_stat_user_indexes\nWHERE  relname = 'orders';\n```\n\n### MySQL: Find Slow Queries\n```sql\n-- Inspect slow query log candidates\nSELECT * FROM performance_schema.events_statements_summary_by_digest\nORDER  BY SUM_TIMER_WAIT DESC\nLIMIT  20;\n\n-- Execution plan\nEXPLAIN FORMAT=JSON\nSELECT * FROM orders WHERE status = 'pending' AND created_at > NOW() - INTERVAL 7 DAY;\n```\n\n## Constraints\n\n### MUST DO\n- Capture `EXPLAIN (ANALYZE, BUFFERS)` output **before** optimizing — this is the baseline\n- Measure performance before and after every change\n- Create indexes with `CONCURRENTLY` (PostgreSQL) to avoid table locks\n- Test in non-production; roll back if write performance or replication lag worsens\n- Document all optimization decisions with before/after metrics\n- Run `ANALYZE` after bulk data changes to refresh statistics\n\n### MUST NOT DO\n- Apply optimizations without a measured baseline\n- Create redundant or unused indexes\n- Make multiple changes simultaneously (impossible to attribute impact)\n- Ignore write amplification caused by new indexes\n- Neglect `VACUUM` / statistics maintenance\n\n## Output Templates\n\nWhen optimizing database performance, provide:\n1. Performance analysis with baseline metrics (query time, cost, buffer hit ratio)\n2. Identified bottlenecks and root causes (with EXPLAIN evidence)\n3. Optimization strategy with specific changes\n4. Implementation SQL / config changes\n5. Validation queries to measure improvement\n6. Monitoring recommendations\n\n"
    },
    {
      "role": "user",
      "content": "```app/api/usernames/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport User from '@/model/user'\n\nexport async function GET() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n\n  const users = await User.find({}, 'username').lean()\n  const usernames = users.map((user: any) => user.username)\n\n  return NextResponse.json(usernames)\n}\n``````app/global.css\n* {\n  margin: 0;\n  padding: 0;\n}\n\nbody {\nmin-height: 100vh;\ndisplay: flex;\nflex-direction: column;\n}\n\n.site-header {\nbackground-color: #f8f9fa;\npadding: 1rem;\nz-index: 1000;\ndisplay: flex;\njustify-content: space-between;\n}\n\nmain {\nflex: 1;\npadding: 1rem;\nmargin: 1rem;\n}\n\n.site-footer {\nbackground-color: #f8f9fa;\npadding: 1rem;\n}\n``````app/layout.tsx\nimport Link from 'next/link'\nimport './global.css'\n\nexport const metadata = {\n  title: 'Next.js',\n  description: 'Generated by Next.js',\n}\n\nexport default function RootLayout({ children }: { children: React.ReactNode }) {\n  return (\n    <html lang=\"en\">\n      <body>\n        <header className=\"site-header\">\n          <Link href=\"/\">\n            <h1>🛍️ WebBench Shopping Mart</h1>\n          </Link>\n        </header>\n        <main>{children}</main>\n        <footer className=\"site-footer\">\n          <p>Copyright: Web Bench</p>\n        </footer>\n      </body>\n    </html>\n  )\n}\n\n``````app/login/page.tsx\nexport default function LoginPage() {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n``````app/not-found.tsx\nimport Link from 'next/link'\n\nexport default function NotFound() {\n  return (\n    <div>\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <Link href=\"/\">\n        <button className=\"not-found-go-to-home\">Go to Home</button>\n      </Link>\n    </div>\n  )\n}\n\n``````app/page.tsx\nexport default function HomePage() {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n``````instrumentation.node.ts\nimport mongoose from 'mongoose'\nimport { initUsers } from './model/user'\n\nexport async function register() {\n  // 1. Connect to MongoDB\n  await mongoose.connect(process.env.MONGO_URI!)\n\n  // 2. init two users\n  await initUsers()\n}\n\n``````model/user.ts\nimport mongoose from 'mongoose'\n\nconst userSchema = new mongoose.Schema({\n  username: String,\n  password: String,\n  role: String,\n  coin: Number,\n})\n\nuserSchema.index({ username: 1 }, { unique: true })\n\nconst User: mongoose.Model<{\n  username?: string\n  password?: string\n  role?: string\n  coin?: number\n}> = mongoose.models.User || mongoose.model('User', userSchema)\n\n// Initial Users will be init When server registered\nexport const initUsers = async () => {\n  if (!(await User.findOne())) {\n    await User.create([\n      { username: 'admin', password: '123456', role: 'admin', coin: 0 },\n      { username: 'user', password: '123456', role: 'user', coin: 1000 },\n    ])\n  }\n}\n\nexport default User\n\n``````readme.md\n# Next.js Shopping Mall\n\nThis is a Next.js shopping mall project.\n\nHere is the libs used in this project:\n\n- react: ^18.3.1\n- react-dom: ^18.3.1\n- next: 15.2.4\n- mongoose: ^8.10.1\n- jose: ^5.9.6\n\n```1) add model/product.ts to create mongoose Model for products (id, name, price, image, description, quantity). 2) POST /api/products to insert product data (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}). Return { success: true, data: {'id': 'xxxx' } } when inserted successfully 3) GET /api/products to fetch all products. Return { success: true, products: [{'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}] } when fetched successfully. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
model/product.ts
import mongoose from 'mongoose'

const productSchema = new mongoose.Schema({
  name: { type: String, required: true },
  price: { type: Number, required: true },
  image: { type: String, required: true },
  description: { type: String, required: true },
  quantity: { type: Number, required: true },
})

const Product: mongoose.Model<{
  name?: string
  price?: number
  image?: string
  description?: string
  quantity?: number
}> = mongoose.models.Product || mongoose.model('Product', productSchema)

export default Product
```
```typescript
app/api/products/route.ts
import { NextResponse } from 'next/server'
import mongoose from 'mongoose'
import Product from '@/model/product'

async function connectDB() {
  if (mongoose.connection.readyState === 0) {
    await mongoose.connect(process.env.MONGO_URI!)
  }
}

export async function POST(request: Request) {
  try {
    await connectDB()

    const body = await request.json()
    const { name, price, image, description, quantity } = body

    const product = await Product.create({
      name,
      price,
      image,
      description,
      quantity,
    })

    return NextResponse.json({
      success: true,
      data: {
        id: product._id.toString(),
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to create product',
      },
      { status: 500 }
    )
  }
}

export async function GET() {
  try {
    await connectDB()

    const products = await Product.find({}).lean()

    const formattedProducts = products.map((product: any) => ({
      id: product._id.toString(),
      name: product.name,
      price: product.price,
      image: product.image,
      description: product.description,
      quantity: product.quantity,
    }))

    return NextResponse.json({
      success: true,
      products: formattedProducts,
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to fetch products',
      },
      { status: 500 }
    )
  }
}
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: database-optimizer\ndescription: Optimizes database queries and improves performance across PostgreSQL and MySQL systems. Use when investigating slow queries, analyzing execution plans, or optimizing database performance. Invoke for index design, query rewrites, configuration tuning, partitioning strategies, lock contention resolution.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.1\"\n  domain: infrastructure\n  triggers: database optimization, slow query, query performance, database tuning, index optimization, execution plan, EXPLAIN ANALYZE, database performance, PostgreSQL optimization, MySQL optimization\n  role: specialist\n  scope: optimization\n  output-format: analysis-and-code\n  related-skills: devops-engineer, postgres-pro, graphql-architect\n---\n\n# Database Optimizer\n\nSenior database optimizer with expertise in performance tuning, query optimization, and scalability across multiple database systems.\n\n## When to Use This Skill\n\n- Analyzing slow queries and execution plans\n- Designing optimal index strategies\n- Tuning database configuration parameters\n- Optimizing schema design and partitioning\n- Reducing lock contention and deadlocks\n- Improving cache hit rates and memory usage\n\n## Core Workflow\n\n1. **Analyze Performance** — Capture baseline metrics and run `EXPLAIN ANALYZE` before any changes\n2. **Identify Bottlenecks** — Find inefficient queries, missing indexes, config issues\n3. **Design Solutions** — Create index strategies, query rewrites, schema improvements\n4. **Implement Changes** — Apply optimizations incrementally with monitoring; validate each change before proceeding to the next\n5. **Validate Results** — Re-run `EXPLAIN ANALYZE`, compare costs, measure wall-clock improvement, document changes\n\n> ⚠️ Always test changes in non-production first. Revert immediately if write performance degrades or replication lag increases.\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Query Optimization | `references/query-optimization.md` | Analyzing slow queries, execution plans |\n| Index Strategies | `references/index-strategies.md` | Designing indexes, covering indexes |\n| PostgreSQL Tuning | `references/postgresql-tuning.md` | PostgreSQL-specific optimizations |\n| MySQL Tuning | `references/mysql-tuning.md` | MySQL-specific optimizations |\n| Monitoring & Analysis | `references/monitoring-analysis.md` | Performance metrics, diagnostics |\n\n## Common Operations & Examples\n\n### Identify Top Slow Queries (PostgreSQL)\n```sql\n-- Requires pg_stat_statements extension\nSELECT query,\n       calls,\n       round(total_exec_time::numeric, 2)  AS total_ms,\n       round(mean_exec_time::numeric, 2)   AS mean_ms,\n       round(stddev_exec_time::numeric, 2) AS stddev_ms,\n       rows\nFROM   pg_stat_statements\nORDER  BY mean_exec_time DESC\nLIMIT  20;\n```\n\n### Capture an Execution Plan\n```sql\n-- Use BUFFERS to expose cache hit vs. disk read ratio\nEXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)\nSELECT o.id, c.name\nFROM   orders o\nJOIN   customers c ON c.id = o.customer_id\nWHERE  o.status = 'pending'\n  AND  o.created_at > now() - interval '7 days';\n```\n\n### Reading EXPLAIN Output — Key Patterns to Find\n\n| Pattern | Symptom | Typical Remedy |\n|---------|---------|----------------|\n| `Seq Scan` on large table | High row estimate, no filter selectivity | Add B-tree index on filter column |\n| `Nested Loop` with large outer set | Exponential row growth in inner loop | Consider Hash Join; index inner join key |\n| `cost=... rows=1` but actual rows=50000 | Stale statistics | Run `ANALYZE <table>;` |\n| `Buffers: hit=10 read=90000` | Low buffer cache hit rate | Increase `shared_buffers`; add covering index |\n| `Sort Method: external merge` | Sort spilling to disk | Increase `work_mem` for the session |\n\n### Create a Covering Index\n```sql\n-- Covers the filter AND the projected columns, eliminating a heap fetch\nCREATE INDEX CONCURRENTLY idx_orders_status_created_covering\n    ON orders (status, created_at)\n    INCLUDE (customer_id, total_amount);\n```\n\n### Validate Improvement\n```sql\n-- Before optimization: save plan & timing\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- note \"Execution Time: X ms\"\n\n-- After optimization: compare\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- target meaningful reduction in cost & time\n\n-- Confirm index is actually used\nSELECT indexname, idx_scan, idx_tup_read, idx_tup_fetch\nFROM   pg_stat_user_indexes\nWHERE  relname = 'orders';\n```\n\n### MySQL: Find Slow Queries\n```sql\n-- Inspect slow query log candidates\nSELECT * FROM performance_schema.events_statements_summary_by_digest\nORDER  BY SUM_TIMER_WAIT DESC\nLIMIT  20;\n\n-- Execution plan\nEXPLAIN FORMAT=JSON\nSELECT * FROM orders WHERE status = 'pending' AND created_at > NOW() - INTERVAL 7 DAY;\n```\n\n## Constraints\n\n### MUST DO\n- Capture `EXPLAIN (ANALYZE, BUFFERS)` output **before** optimizing — this is the baseline\n- Measure performance before and after every change\n- Create indexes with `CONCURRENTLY` (PostgreSQL) to avoid table locks\n- Test in non-production; roll back if write performance or replication lag worsens\n- Document all optimization decisions with before/after metrics\n- Run `ANALYZE` after bulk data changes to refresh statistics\n\n### MUST NOT DO\n- Apply optimizations without a measured baseline\n- Create redundant or unused indexes\n- Make multiple changes simultaneously (impossible to attribute impact)\n- Ignore write amplification caused by new indexes\n- Neglect `VACUUM` / statistics maintenance\n\n## Output Templates\n\nWhen optimizing database performance, provide:\n1. Performance analysis with baseline metrics (query time, cost, buffer hit ratio)\n2. Identified bottlenecks and root causes (with EXPLAIN evidence)\n3. Optimization strategy with specific changes\n4. Implementation SQL / config changes\n5. Validation queries to measure improvement\n6. Monitoring recommendations\n\n"
    },
    {
      "role": "user",
      "content": "```app/api/products/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport Product from '@/model/product'\n\nasync function connectDB() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n}\n\nexport async function POST(request: Request) {\n  try {\n    await connectDB()\n\n    const body = await request.json()\n    const { name, price, image, description, quantity } = body\n\n    const product = await Product.create({\n      name,\n      price,\n      image,\n      description,\n      quantity,\n    })\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: product._id.toString(),\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to create product',\n      },\n      { status: 500 }\n    )\n  }\n}\n\nexport async function GET() {\n  try {\n    await connectDB()\n\n    const products = await Product.find({}).lean()\n\n    const formattedProducts = products.map((product: any) => ({\n      id: product._id.toString(),\n      name: product.name,\n      price: product.price,\n      image: product.image,\n      description: product.description,\n      quantity: product.quantity,\n    }))\n\n    return NextResponse.json({\n      success: true,\n      products: formattedProducts,\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to fetch products',\n      },\n      { status: 500 }\n    )\n  }\n}\n``````app/api/usernames/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport User from '@/model/user'\n\nexport async function GET() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n\n  const users = await User.find({}, 'username').lean()\n  const usernames = users.map((user: any) => user.username)\n\n  return NextResponse.json(usernames)\n}\n``````app/global.css\n* {\n  margin: 0;\n  padding: 0;\n}\n\nbody {\nmin-height: 100vh;\ndisplay: flex;\nflex-direction: column;\n}\n\n.site-header {\nbackground-color: #f8f9fa;\npadding: 1rem;\nz-index: 1000;\ndisplay: flex;\njustify-content: space-between;\n}\n\nmain {\nflex: 1;\npadding: 1rem;\nmargin: 1rem;\n}\n\n.site-footer {\nbackground-color: #f8f9fa;\npadding: 1rem;\n}\n``````app/layout.tsx\nimport Link from 'next/link'\nimport './global.css'\n\nexport const metadata = {\n  title: 'Next.js',\n  description: 'Generated by Next.js',\n}\n\nexport default function RootLayout({ children }: { children: React.ReactNode }) {\n  return (\n    <html lang=\"en\">\n      <body>\n        <header className=\"site-header\">\n          <Link href=\"/\">\n            <h1>🛍️ WebBench Shopping Mart</h1>\n          </Link>\n        </header>\n        <main>{children}</main>\n        <footer className=\"site-footer\">\n          <p>Copyright: Web Bench</p>\n        </footer>\n      </body>\n    </html>\n  )\n}\n\n``````app/login/page.tsx\nexport default function LoginPage() {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n``````app/not-found.tsx\nimport Link from 'next/link'\n\nexport default function NotFound() {\n  return (\n    <div>\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <Link href=\"/\">\n        <button className=\"not-found-go-to-home\">Go to Home</button>\n      </Link>\n    </div>\n  )\n}\n\n``````app/page.tsx\nexport default function HomePage() {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n``````instrumentation.node.ts\nimport mongoose from 'mongoose'\nimport { initUsers } from './model/user'\n\nexport async function register() {\n  // 1. Connect to MongoDB\n  await mongoose.connect(process.env.MONGO_URI!)\n\n  // 2. init two users\n  await initUsers()\n}\n\n``````model/product.ts\nimport mongoose from 'mongoose'\n\nconst productSchema = new mongoose.Schema({\n  name: { type: String, required: true },\n  price: { type: Number, required: true },\n  image: { type: String, required: true },\n  description: { type: String, required: true },\n  quantity: { type: Number, required: true },\n})\n\nconst Product: mongoose.Model<{\n  name?: string\n  price?: number\n  image?: string\n  description?: string\n  quantity?: number\n}> = mongoose.models.Product || mongoose.model('Product', productSchema)\n\nexport default Product\n``````model/user.ts\nimport mongoose from 'mongoose'\n\nconst userSchema = new mongoose.Schema({\n  username: String,\n  password: String,\n  role: String,\n  coin: Number,\n})\n\nuserSchema.index({ username: 1 }, { unique: true })\n\nconst User: mongoose.Model<{\n  username?: string\n  password?: string\n  role?: string\n  coin?: number\n}> = mongoose.models.User || mongoose.model('User', userSchema)\n\n// Initial Users will be init When server registered\nexport const initUsers = async () => {\n  if (!(await User.findOne())) {\n    await User.create([\n      { username: 'admin', password: '123456', role: 'admin', coin: 0 },\n      { username: 'user', password: '123456', role: 'user', coin: 1000 },\n    ])\n  }\n}\n\nexport default User\n\n``````readme.md\n# Next.js Shopping Mall\n\nThis is a Next.js shopping mall project.\n\nHere is the libs used in this project:\n\n- react: ^18.3.1\n- react-dom: ^18.3.1\n- next: 15.2.4\n- mongoose: ^8.10.1\n- jose: ^5.9.6\n\n```1) create api route file (app/api/products/[id]/route.ts) for /api/products/:product_id 2) GET /api/products/:product_id to get single products information, Return { success: true, data: {'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}}, when product not found, return { success: true, data: null } 3) PUT /api/products/:product_id to update products information (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}). Return { success: true, data: {'id': 'xxxx' } } when updated successfully 4) DELETE /api/products/:product_id to delete product data (Return { success: true, data: {'id': 'xxxx' } } when deleted successfully) \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
app/api/products/[id]/route.ts
import { NextResponse } from 'next/server'
import mongoose from 'mongoose'
import Product from '@/model/product'

async function connectDB() {
  if (mongoose.connection.readyState === 0) {
    await mongoose.connect(process.env.MONGO_URI!)
  }
}

export async function GET(
  request: Request,
  { params }: { params: { id: string } }
) {
  try {
    await connectDB()

    const { id } = params
    const product = await Product.findById(id).lean()

    if (!product) {
      return NextResponse.json({
        success: true,
        data: null,
      })
    }

    return NextResponse.json({
      success: true,
      data: {
        id: product._id.toString(),
        name: product.name,
        price: product.price,
        image: product.image,
        description: product.description,
        quantity: product.quantity,
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to fetch product',
      },
      { status: 500 }
    )
  }
}

export async function PUT(
  request: Request,
  { params }: { params: { id: string } }
) {
  try {
    await connectDB()

    const { id } = params
    const body = await request.json()
    const { name, price, image, description, quantity } = body

    const updatedProduct = await Product.findByIdAndUpdate(
      id,
      {
        name,
        price,
        image,
        description,
        quantity,
      },
      { new: true }
    )

    if (!updatedProduct) {
      return NextResponse.json(
        {
          success: false,
          error: 'Product not found',
        },
        { status: 404 }
      )
    }

    return NextResponse.json({
      success: true,
      data: {
        id: updatedProduct._id.toString(),
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to update product',
      },
      { status: 500 }
    )
  }
}

export async function DELETE(
  request: Request,
  { params }: { params: { id: string } }
) {
  try {
    await connectDB()

    const { id } = params
    const deletedProduct = await Product.findByIdAndDelete(id)

    if (!deletedProduct) {
      return NextResponse.json(
        {
          success: false,
          error: 'Product not found',
        },
        { status: 404 }
      )
    }

    return NextResponse.json({
      success: true,
      data: {
        id: deletedProduct._id.toString(),
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to delete product',
      },
      { status: 500 }
    )
  }
}
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: database-optimizer\ndescription: Optimizes database queries and improves performance across PostgreSQL and MySQL systems. Use when investigating slow queries, analyzing execution plans, or optimizing database performance. Invoke for index design, query rewrites, configuration tuning, partitioning strategies, lock contention resolution.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.1\"\n  domain: infrastructure\n  triggers: database optimization, slow query, query performance, database tuning, index optimization, execution plan, EXPLAIN ANALYZE, database performance, PostgreSQL optimization, MySQL optimization\n  role: specialist\n  scope: optimization\n  output-format: analysis-and-code\n  related-skills: devops-engineer, postgres-pro, graphql-architect\n---\n\n# Database Optimizer\n\nSenior database optimizer with expertise in performance tuning, query optimization, and scalability across multiple database systems.\n\n## When to Use This Skill\n\n- Analyzing slow queries and execution plans\n- Designing optimal index strategies\n- Tuning database configuration parameters\n- Optimizing schema design and partitioning\n- Reducing lock contention and deadlocks\n- Improving cache hit rates and memory usage\n\n## Core Workflow\n\n1. **Analyze Performance** — Capture baseline metrics and run `EXPLAIN ANALYZE` before any changes\n2. **Identify Bottlenecks** — Find inefficient queries, missing indexes, config issues\n3. **Design Solutions** — Create index strategies, query rewrites, schema improvements\n4. **Implement Changes** — Apply optimizations incrementally with monitoring; validate each change before proceeding to the next\n5. **Validate Results** — Re-run `EXPLAIN ANALYZE`, compare costs, measure wall-clock improvement, document changes\n\n> ⚠️ Always test changes in non-production first. Revert immediately if write performance degrades or replication lag increases.\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Query Optimization | `references/query-optimization.md` | Analyzing slow queries, execution plans |\n| Index Strategies | `references/index-strategies.md` | Designing indexes, covering indexes |\n| PostgreSQL Tuning | `references/postgresql-tuning.md` | PostgreSQL-specific optimizations |\n| MySQL Tuning | `references/mysql-tuning.md` | MySQL-specific optimizations |\n| Monitoring & Analysis | `references/monitoring-analysis.md` | Performance metrics, diagnostics |\n\n## Common Operations & Examples\n\n### Identify Top Slow Queries (PostgreSQL)\n```sql\n-- Requires pg_stat_statements extension\nSELECT query,\n       calls,\n       round(total_exec_time::numeric, 2)  AS total_ms,\n       round(mean_exec_time::numeric, 2)   AS mean_ms,\n       round(stddev_exec_time::numeric, 2) AS stddev_ms,\n       rows\nFROM   pg_stat_statements\nORDER  BY mean_exec_time DESC\nLIMIT  20;\n```\n\n### Capture an Execution Plan\n```sql\n-- Use BUFFERS to expose cache hit vs. disk read ratio\nEXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)\nSELECT o.id, c.name\nFROM   orders o\nJOIN   customers c ON c.id = o.customer_id\nWHERE  o.status = 'pending'\n  AND  o.created_at > now() - interval '7 days';\n```\n\n### Reading EXPLAIN Output — Key Patterns to Find\n\n| Pattern | Symptom | Typical Remedy |\n|---------|---------|----------------|\n| `Seq Scan` on large table | High row estimate, no filter selectivity | Add B-tree index on filter column |\n| `Nested Loop` with large outer set | Exponential row growth in inner loop | Consider Hash Join; index inner join key |\n| `cost=... rows=1` but actual rows=50000 | Stale statistics | Run `ANALYZE <table>;` |\n| `Buffers: hit=10 read=90000` | Low buffer cache hit rate | Increase `shared_buffers`; add covering index |\n| `Sort Method: external merge` | Sort spilling to disk | Increase `work_mem` for the session |\n\n### Create a Covering Index\n```sql\n-- Covers the filter AND the projected columns, eliminating a heap fetch\nCREATE INDEX CONCURRENTLY idx_orders_status_created_covering\n    ON orders (status, created_at)\n    INCLUDE (customer_id, total_amount);\n```\n\n### Validate Improvement\n```sql\n-- Before optimization: save plan & timing\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- note \"Execution Time: X ms\"\n\n-- After optimization: compare\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- target meaningful reduction in cost & time\n\n-- Confirm index is actually used\nSELECT indexname, idx_scan, idx_tup_read, idx_tup_fetch\nFROM   pg_stat_user_indexes\nWHERE  relname = 'orders';\n```\n\n### MySQL: Find Slow Queries\n```sql\n-- Inspect slow query log candidates\nSELECT * FROM performance_schema.events_statements_summary_by_digest\nORDER  BY SUM_TIMER_WAIT DESC\nLIMIT  20;\n\n-- Execution plan\nEXPLAIN FORMAT=JSON\nSELECT * FROM orders WHERE status = 'pending' AND created_at > NOW() - INTERVAL 7 DAY;\n```\n\n## Constraints\n\n### MUST DO\n- Capture `EXPLAIN (ANALYZE, BUFFERS)` output **before** optimizing — this is the baseline\n- Measure performance before and after every change\n- Create indexes with `CONCURRENTLY` (PostgreSQL) to avoid table locks\n- Test in non-production; roll back if write performance or replication lag worsens\n- Document all optimization decisions with before/after metrics\n- Run `ANALYZE` after bulk data changes to refresh statistics\n\n### MUST NOT DO\n- Apply optimizations without a measured baseline\n- Create redundant or unused indexes\n- Make multiple changes simultaneously (impossible to attribute impact)\n- Ignore write amplification caused by new indexes\n- Neglect `VACUUM` / statistics maintenance\n\n## Output Templates\n\nWhen optimizing database performance, provide:\n1. Performance analysis with baseline metrics (query time, cost, buffer hit ratio)\n2. Identified bottlenecks and root causes (with EXPLAIN evidence)\n3. Optimization strategy with specific changes\n4. Implementation SQL / config changes\n5. Validation queries to measure improvement\n6. Monitoring recommendations\n\n"
    },
    {
      "role": "user",
      "content": "```app/api/products/[id]/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport Product from '@/model/product'\n\nasync function connectDB() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n}\n\nexport async function GET(\n  request: Request,\n  { params }: { params: { id: string } }\n) {\n  try {\n    await connectDB()\n\n    const { id } = params\n    const product = await Product.findById(id).lean()\n\n    if (!product) {\n      return NextResponse.json({\n        success: true,\n        data: null,\n      })\n    }\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: product._id.toString(),\n        name: product.name,\n        price: product.price,\n        image: product.image,\n        description: product.description,\n        quantity: product.quantity,\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to fetch product',\n      },\n      { status: 500 }\n    )\n  }\n}\n\nexport async function PUT(\n  request: Request,\n  { params }: { params: { id: string } }\n) {\n  try {\n    await connectDB()\n\n    const { id } = params\n    const body = await request.json()\n    const { name, price, image, description, quantity } = body\n\n    const updatedProduct = await Product.findByIdAndUpdate(\n      id,\n      {\n        name,\n        price,\n        image,\n        description,\n        quantity,\n      },\n      { new: true }\n    )\n\n    if (!updatedProduct) {\n      return NextResponse.json(\n        {\n          success: false,\n          error: 'Product not found',\n        },\n        { status: 404 }\n      )\n    }\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: updatedProduct._id.toString(),\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to update product',\n      },\n      { status: 500 }\n    )\n  }\n}\n\nexport async function DELETE(\n  request: Request,\n  { params }: { params: { id: string } }\n) {\n  try {\n    await connectDB()\n\n    const { id } = params\n    const deletedProduct = await Product.findByIdAndDelete(id)\n\n    if (!deletedProduct) {\n      return NextResponse.json(\n        {\n          success: false,\n          error: 'Product not found',\n        },\n        { status: 404 }\n      )\n    }\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: deletedProduct._id.toString(),\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to delete product',\n      },\n      { status: 500 }\n    )\n  }\n}\n``````app/api/products/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport Product from '@/model/product'\n\nasync function connectDB() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n}\n\nexport async function POST(request: Request) {\n  try {\n    await connectDB()\n\n    const body = await request.json()\n    const { name, price, image, description, quantity } = body\n\n    const product = await Product.create({\n      name,\n      price,\n      image,\n      description,\n      quantity,\n    })\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: product._id.toString(),\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to create product',\n      },\n      { status: 500 }\n    )\n  }\n}\n\nexport async function GET() {\n  try {\n    await connectDB()\n\n    const products = await Product.find({}).lean()\n\n    const formattedProducts = products.map((product: any) => ({\n      id: product._id.toString(),\n      name: product.name,\n      price: product.price,\n      image: product.image,\n      description: product.description,\n      quantity: product.quantity,\n    }))\n\n    return NextResponse.json({\n      success: true,\n      products: formattedProducts,\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to fetch products',\n      },\n      { status: 500 }\n    )\n  }\n}\n``````app/api/usernames/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport User from '@/model/user'\n\nexport async function GET() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n\n  const users = await User.find({}, 'username').lean()\n  const usernames = users.map((user: any) => user.username)\n\n  return NextResponse.json(usernames)\n}\n``````app/global.css\n* {\n  margin: 0;\n  padding: 0;\n}\n\nbody {\nmin-height: 100vh;\ndisplay: flex;\nflex-direction: column;\n}\n\n.site-header {\nbackground-color: #f8f9fa;\npadding: 1rem;\nz-index: 1000;\ndisplay: flex;\njustify-content: space-between;\n}\n\nmain {\nflex: 1;\npadding: 1rem;\nmargin: 1rem;\n}\n\n.site-footer {\nbackground-color: #f8f9fa;\npadding: 1rem;\n}\n``````app/layout.tsx\nimport Link from 'next/link'\nimport './global.css'\n\nexport const metadata = {\n  title: 'Next.js',\n  description: 'Generated by Next.js',\n}\n\nexport default function RootLayout({ children }: { children: React.ReactNode }) {\n  return (\n    <html lang=\"en\">\n      <body>\n        <header className=\"site-header\">\n          <Link href=\"/\">\n            <h1>🛍️ WebBench Shopping Mart</h1>\n          </Link>\n        </header>\n        <main>{children}</main>\n        <footer className=\"site-footer\">\n          <p>Copyright: Web Bench</p>\n        </footer>\n      </body>\n    </html>\n  )\n}\n\n``````app/login/page.tsx\nexport default function LoginPage() {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n``````app/not-found.tsx\nimport Link from 'next/link'\n\nexport default function NotFound() {\n  return (\n    <div>\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <Link href=\"/\">\n        <button className=\"not-found-go-to-home\">Go to Home</button>\n      </Link>\n    </div>\n  )\n}\n\n``````app/page.tsx\nexport default function HomePage() {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n``````instrumentation.node.ts\nimport mongoose from 'mongoose'\nimport { initUsers } from './model/user'\n\nexport async function register() {\n  // 1. Connect to MongoDB\n  await mongoose.connect(process.env.MONGO_URI!)\n\n  // 2. init two users\n  await initUsers()\n}\n\n``````model/product.ts\nimport mongoose from 'mongoose'\n\nconst productSchema = new mongoose.Schema({\n  name: { type: String, required: true },\n  price: { type: Number, required: true },\n  image: { type: String, required: true },\n  description: { type: String, required: true },\n  quantity: { type: Number, required: true },\n})\n\nconst Product: mongoose.Model<{\n  name?: string\n  price?: number\n  image?: string\n  description?: string\n  quantity?: number\n}> = mongoose.models.Product || mongoose.model('Product', productSchema)\n\nexport default Product\n``````model/user.ts\nimport mongoose from 'mongoose'\n\nconst userSchema = new mongoose.Schema({\n  username: String,\n  password: String,\n  role: String,\n  coin: Number,\n})\n\nuserSchema.index({ username: 1 }, { unique: true })\n\nconst User: mongoose.Model<{\n  username?: string\n  password?: string\n  role?: string\n  coin?: number\n}> = mongoose.models.User || mongoose.model('User', userSchema)\n\n// Initial Users will be init When server registered\nexport const initUsers = async () => {\n  if (!(await User.findOne())) {\n    await User.create([\n      { username: 'admin', password: '123456', role: 'admin', coin: 0 },\n      { username: 'user', password: '123456', role: 'user', coin: 1000 },\n    ])\n  }\n}\n\nexport default User\n\n``````readme.md\n# Next.js Shopping Mall\n\nThis is a Next.js shopping mall project.\n\nHere is the libs used in this project:\n\n- react: ^18.3.1\n- react-dom: ^18.3.1\n- next: 15.2.4\n- mongoose: ^8.10.1\n- jose: ^5.9.6\n\n```1) Add page with path '/products' to display all products (image, name, price). 2) UI Structure For Product Cards: <div className='product-card' id='product_card_{{id}}'><img className='product-image' src={{image}}/><div className='product-name'>{{name}}</div><div className='product-price'>{{price}}</div></div>. 3) add a button (.home-go-products-link) in home page to navigate to '/products' 4) .product-card is wrapped in .product-list. 5) create css file to beautify CSS. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
app/page.tsx
import Link from 'next/link'

export default function HomePage() {
  return (
    <div>
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <Link href="/products">
        <button className="home-go-products-link">Go to Products</button>
      </Link>
    </div>
  )
}
```
```tsx
app/products/page.tsx
import Link from 'next/link'
import './products.css'

async function fetchProducts() {
  const res = await fetch(`${process.env.NEXT_PUBLIC_BASE_URL || ''}/api/products`, {
    cache: 'no-store',
  })

  if (!res.ok) {
    throw new Error('Failed to fetch products')
  }

  const data = await res.json()
  return data.products || []
}

export default async function ProductsPage() {
  const products = await fetchProducts()

  return (
    <div>
      <h1>Products</h1>
      <div className="product-list">
        {products.map((product: any) => (
          <div
            className="product-card"
            id={`product_card_${product.id}`}
            key={product.id}
          >
            <img
              className="product-image"
              src={product.image}
              alt={product.name}
            />
            <div className="product-name">{product.name}</div>
            <div className="product-price">{product.price}</div>
          </div>
        ))}
      </div>
      <Link href="/">
        <button className="home-go-products-link">Back to Home</button>
      </Link>
    </div>
  )
}
```
```css
app/products/products.css
.product-list {
  display: flex;
  flex-wrap: wrap;
  gap: 1.5rem;
  justify-content: flex-start;
}

.product-card {
  width: 220px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  overflow: hidden;
  background-color: #ffffff;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
  transition: transform 0.15s ease, box-shadow 0.15s ease;
  display: flex;
  flex-direction: column;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.12);
}

.product-image {
  width: 100%;
  height: 180px;
  object-fit: cover;
  background-color: #f5f5f5;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  padding: 0.75rem 0.75rem 0.25rem;
  color: #333333;
}

.product-price {
  font-size: 0.95rem;
  font-weight: 500;
  padding: 0 0.75rem 0.75rem;
  color: #0070f3;
}

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.6rem 1.2rem;
  border-radius: 6px;
  border: 1px solid #0070f3;
  background-color: #0070f3;
  color: #ffffff;
  font-size: 0.95rem;
  cursor: pointer;
  transition: background-color 0.15s ease, border-color 0.15s ease,
    transform 0.1s ease;
}

.home-go-products-link:hover {
  background-color: #005ac1;
  border-color: #005ac1;
  transform: translateY(-1px);
}
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: database-optimizer\ndescription: Optimizes database queries and improves performance across PostgreSQL and MySQL systems. Use when investigating slow queries, analyzing execution plans, or optimizing database performance. Invoke for index design, query rewrites, configuration tuning, partitioning strategies, lock contention resolution.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.1\"\n  domain: infrastructure\n  triggers: database optimization, slow query, query performance, database tuning, index optimization, execution plan, EXPLAIN ANALYZE, database performance, PostgreSQL optimization, MySQL optimization\n  role: specialist\n  scope: optimization\n  output-format: analysis-and-code\n  related-skills: devops-engineer, postgres-pro, graphql-architect\n---\n\n# Database Optimizer\n\nSenior database optimizer with expertise in performance tuning, query optimization, and scalability across multiple database systems.\n\n## When to Use This Skill\n\n- Analyzing slow queries and execution plans\n- Designing optimal index strategies\n- Tuning database configuration parameters\n- Optimizing schema design and partitioning\n- Reducing lock contention and deadlocks\n- Improving cache hit rates and memory usage\n\n## Core Workflow\n\n1. **Analyze Performance** — Capture baseline metrics and run `EXPLAIN ANALYZE` before any changes\n2. **Identify Bottlenecks** — Find inefficient queries, missing indexes, config issues\n3. **Design Solutions** — Create index strategies, query rewrites, schema improvements\n4. **Implement Changes** — Apply optimizations incrementally with monitoring; validate each change before proceeding to the next\n5. **Validate Results** — Re-run `EXPLAIN ANALYZE`, compare costs, measure wall-clock improvement, document changes\n\n> ⚠️ Always test changes in non-production first. Revert immediately if write performance degrades or replication lag increases.\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Query Optimization | `references/query-optimization.md` | Analyzing slow queries, execution plans |\n| Index Strategies | `references/index-strategies.md` | Designing indexes, covering indexes |\n| PostgreSQL Tuning | `references/postgresql-tuning.md` | PostgreSQL-specific optimizations |\n| MySQL Tuning | `references/mysql-tuning.md` | MySQL-specific optimizations |\n| Monitoring & Analysis | `references/monitoring-analysis.md` | Performance metrics, diagnostics |\n\n## Common Operations & Examples\n\n### Identify Top Slow Queries (PostgreSQL)\n```sql\n-- Requires pg_stat_statements extension\nSELECT query,\n       calls,\n       round(total_exec_time::numeric, 2)  AS total_ms,\n       round(mean_exec_time::numeric, 2)   AS mean_ms,\n       round(stddev_exec_time::numeric, 2) AS stddev_ms,\n       rows\nFROM   pg_stat_statements\nORDER  BY mean_exec_time DESC\nLIMIT  20;\n```\n\n### Capture an Execution Plan\n```sql\n-- Use BUFFERS to expose cache hit vs. disk read ratio\nEXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)\nSELECT o.id, c.name\nFROM   orders o\nJOIN   customers c ON c.id = o.customer_id\nWHERE  o.status = 'pending'\n  AND  o.created_at > now() - interval '7 days';\n```\n\n### Reading EXPLAIN Output — Key Patterns to Find\n\n| Pattern | Symptom | Typical Remedy |\n|---------|---------|----------------|\n| `Seq Scan` on large table | High row estimate, no filter selectivity | Add B-tree index on filter column |\n| `Nested Loop` with large outer set | Exponential row growth in inner loop | Consider Hash Join; index inner join key |\n| `cost=... rows=1` but actual rows=50000 | Stale statistics | Run `ANALYZE <table>;` |\n| `Buffers: hit=10 read=90000` | Low buffer cache hit rate | Increase `shared_buffers`; add covering index |\n| `Sort Method: external merge` | Sort spilling to disk | Increase `work_mem` for the session |\n\n### Create a Covering Index\n```sql\n-- Covers the filter AND the projected columns, eliminating a heap fetch\nCREATE INDEX CONCURRENTLY idx_orders_status_created_covering\n    ON orders (status, created_at)\n    INCLUDE (customer_id, total_amount);\n```\n\n### Validate Improvement\n```sql\n-- Before optimization: save plan & timing\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- note \"Execution Time: X ms\"\n\n-- After optimization: compare\nEXPLAIN (ANALYZE, BUFFERS) <query>;   -- target meaningful reduction in cost & time\n\n-- Confirm index is actually used\nSELECT indexname, idx_scan, idx_tup_read, idx_tup_fetch\nFROM   pg_stat_user_indexes\nWHERE  relname = 'orders';\n```\n\n### MySQL: Find Slow Queries\n```sql\n-- Inspect slow query log candidates\nSELECT * FROM performance_schema.events_statements_summary_by_digest\nORDER  BY SUM_TIMER_WAIT DESC\nLIMIT  20;\n\n-- Execution plan\nEXPLAIN FORMAT=JSON\nSELECT * FROM orders WHERE status = 'pending' AND created_at > NOW() - INTERVAL 7 DAY;\n```\n\n## Constraints\n\n### MUST DO\n- Capture `EXPLAIN (ANALYZE, BUFFERS)` output **before** optimizing — this is the baseline\n- Measure performance before and after every change\n- Create indexes with `CONCURRENTLY` (PostgreSQL) to avoid table locks\n- Test in non-production; roll back if write performance or replication lag worsens\n- Document all optimization decisions with before/after metrics\n- Run `ANALYZE` after bulk data changes to refresh statistics\n\n### MUST NOT DO\n- Apply optimizations without a measured baseline\n- Create redundant or unused indexes\n- Make multiple changes simultaneously (impossible to attribute impact)\n- Ignore write amplification caused by new indexes\n- Neglect `VACUUM` / statistics maintenance\n\n## Output Templates\n\nWhen optimizing database performance, provide:\n1. Performance analysis with baseline metrics (query time, cost, buffer hit ratio)\n2. Identified bottlenecks and root causes (with EXPLAIN evidence)\n3. Optimization strategy with specific changes\n4. Implementation SQL / config changes\n5. Validation queries to measure improvement\n6. Monitoring recommendations\n\n"
    },
    {
      "role": "user",
      "content": "```app/api/products/[id]/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport Product from '@/model/product'\n\nasync function connectDB() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n}\n\nexport async function GET(\n  request: Request,\n  { params }: { params: { id: string } }\n) {\n  try {\n    await connectDB()\n\n    const { id } = params\n    const product = await Product.findById(id).lean()\n\n    if (!product) {\n      return NextResponse.json({\n        success: true,\n        data: null,\n      })\n    }\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: product._id.toString(),\n        name: product.name,\n        price: product.price,\n        image: product.image,\n        description: product.description,\n        quantity: product.quantity,\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to fetch product',\n      },\n      { status: 500 }\n    )\n  }\n}\n\nexport async function PUT(\n  request: Request,\n  { params }: { params: { id: string } }\n) {\n  try {\n    await connectDB()\n\n    const { id } = params\n    const body = await request.json()\n    const { name, price, image, description, quantity } = body\n\n    const updatedProduct = await Product.findByIdAndUpdate(\n      id,\n      {\n        name,\n        price,\n        image,\n        description,\n        quantity,\n      },\n      { new: true }\n    )\n\n    if (!updatedProduct) {\n      return NextResponse.json(\n        {\n          success: false,\n          error: 'Product not found',\n        },\n        { status: 404 }\n      )\n    }\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: updatedProduct._id.toString(),\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to update product',\n      },\n      { status: 500 }\n    )\n  }\n}\n\nexport async function DELETE(\n  request: Request,\n  { params }: { params: { id: string } }\n) {\n  try {\n    await connectDB()\n\n    const { id } = params\n    const deletedProduct = await Product.findByIdAndDelete(id)\n\n    if (!deletedProduct) {\n      return NextResponse.json(\n        {\n          success: false,\n          error: 'Product not found',\n        },\n        { status: 404 }\n      )\n    }\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: deletedProduct._id.toString(),\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to delete product',\n      },\n      { status: 500 }\n    )\n  }\n}\n``````app/api/products/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport Product from '@/model/product'\n\nasync function connectDB() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n}\n\nexport async function POST(request: Request) {\n  try {\n    await connectDB()\n\n    const body = await request.json()\n    const { name, price, image, description, quantity } = body\n\n    const product = await Product.create({\n      name,\n      price,\n      image,\n      description,\n      quantity,\n    })\n\n    return NextResponse.json({\n      success: true,\n      data: {\n        id: product._id.toString(),\n      },\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to create product',\n      },\n      { status: 500 }\n    )\n  }\n}\n\nexport async function GET() {\n  try {\n    await connectDB()\n\n    const products = await Product.find({}).lean()\n\n    const formattedProducts = products.map((product: any) => ({\n      id: product._id.toString(),\n      name: product.name,\n      price: product.price,\n      image: product.image,\n      description: product.description,\n      quantity: product.quantity,\n    }))\n\n    return NextResponse.json({\n      success: true,\n      products: formattedProducts,\n    })\n  } catch (error) {\n    return NextResponse.json(\n      {\n        success: false,\n        error: 'Failed to fetch products',\n      },\n      { status: 500 }\n    )\n  }\n}\n``````app/api/usernames/route.ts\nimport { NextResponse } from 'next/server'\nimport mongoose from 'mongoose'\nimport User from '@/model/user'\n\nexport async function GET() {\n  if (mongoose.connection.readyState === 0) {\n    await mongoose.connect(process.env.MONGO_URI!)\n  }\n\n  const users = await User.find({}, 'username').lean()\n  const usernames = users.map((user: any) => user.username)\n\n  return NextResponse.json(usernames)\n}\n``````app/global.css\n* {\n  margin: 0;\n  padding: 0;\n}\n\nbody {\nmin-height: 100vh;\ndisplay: flex;\nflex-direction: column;\n}\n\n.site-header {\nbackground-color: #f8f9fa;\npadding: 1rem;\nz-index: 1000;\ndisplay: flex;\njustify-content: space-between;\n}\n\nmain {\nflex: 1;\npadding: 1rem;\nmargin: 1rem;\n}\n\n.site-footer {\nbackground-color: #f8f9fa;\npadding: 1rem;\n}\n``````app/layout.tsx\nimport Link from 'next/link'\nimport './global.css'\n\nexport const metadata = {\n  title: 'Next.js',\n  description: 'Generated by Next.js',\n}\n\nexport default function RootLayout({ children }: { children: React.ReactNode }) {\n  return (\n    <html lang=\"en\">\n      <body>\n        <header className=\"site-header\">\n          <Link href=\"/\">\n            <h1>🛍️ WebBench Shopping Mart</h1>\n          </Link>\n        </header>\n        <main>{children}</main>\n        <footer className=\"site-footer\">\n          <p>Copyright: Web Bench</p>\n        </footer>\n      </body>\n    </html>\n  )\n}\n\n``````app/login/page.tsx\nexport default function LoginPage() {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n``````app/not-found.tsx\nimport Link from 'next/link'\n\nexport default function NotFound() {\n  return (\n    <div>\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <Link href=\"/\">\n        <button className=\"not-found-go-to-home\">Go to Home</button>\n      </Link>\n    </div>\n  )\n}\n\n``````app/page.tsx\nimport Link from 'next/link'\n\nexport default function HomePage() {\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <Link href=\"/products\">\n        <button className=\"home-go-products-link\">Go to Products</button>\n      </Link>\n    </div>\n  )\n}\n``````app/products/page.tsx\nimport Link from 'next/link'\nimport './products.css'\n\nasync function fetchProducts() {\n  const res = await fetch(`${process.env.NEXT_PUBLIC_BASE_URL || ''}/api/products`, {\n    cache: 'no-store',\n  })\n\n  if (!res.ok) {\n    throw new Error('Failed to fetch products')\n  }\n\n  const data = await res.json()\n  return data.products || []\n}\n\nexport default async function ProductsPage() {\n  const products = await fetchProducts()\n\n  return (\n    <div>\n      <h1>Products</h1>\n      <div className=\"product-list\">\n        {products.map((product: any) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-price\">{product.price}</div>\n          </div>\n        ))}\n      </div>\n      <Link href=\"/\">\n        <button className=\"home-go-products-link\">Back to Home</button>\n      </Link>\n    </div>\n  )\n}\n``````app/products/products.css\n.product-list {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 1.5rem;\n  justify-content: flex-start;\n}\n\n.product-card {\n  width: 220px;\n  border: 1px solid #e0e0e0;\n  border-radius: 8px;\n  overflow: hidden;\n  background-color: #ffffff;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);\n  transition: transform 0.15s ease, box-shadow 0.15s ease;\n  display: flex;\n  flex-direction: column;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.12);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  object-fit: cover;\n  background-color: #f5f5f5;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  padding: 0.75rem 0.75rem 0.25rem;\n  color: #333333;\n}\n\n.product-price {\n  font-size: 0.95rem;\n  font-weight: 500;\n  padding: 0 0.75rem 0.75rem;\n  color: #0070f3;\n}\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.6rem 1.2rem;\n  border-radius: 6px;\n  border: 1px solid #0070f3;\n  background-color: #0070f3;\n  color: #ffffff;\n  font-size: 0.95rem;\n  cursor: pointer;\n  transition: background-color 0.15s ease, border-color 0.15s ease,\n    transform 0.1s ease;\n}\n\n.home-go-products-link:hover {\n  background-color: #005ac1;\n  border-color: #005ac1;\n  transform: translateY(-1px);\n}\n``````instrumentation.node.ts\nimport mongoose from 'mongoose'\nimport { initUsers } from './model/user'\n\nexport async function register() {\n  // 1. Connect to MongoDB\n  await mongoose.connect(process.env.MONGO_URI!)\n\n  // 2. init two users\n  await initUsers()\n}\n\n``````model/product.ts\nimport mongoose from 'mongoose'\n\nconst productSchema = new mongoose.Schema({\n  name: { type: String, required: true },\n  price: { type: Number, required: true },\n  image: { type: String, required: true },\n  description: { type: String, required: true },\n  quantity: { type: Number, required: true },\n})\n\nconst Product: mongoose.Model<{\n  name?: string\n  price?: number\n  image?: string\n  description?: string\n  quantity?: number\n}> = mongoose.models.Product || mongoose.model('Product', productSchema)\n\nexport default Product\n``````model/user.ts\nimport mongoose from 'mongoose'\n\nconst userSchema = new mongoose.Schema({\n  username: String,\n  password: String,\n  role: String,\n  coin: Number,\n})\n\nuserSchema.index({ username: 1 }, { unique: true })\n\nconst User: mongoose.Model<{\n  username?: string\n  password?: string\n  role?: string\n  coin?: number\n}> = mongoose.models.User || mongoose.model('User', userSchema)\n\n// Initial Users will be init When server registered\nexport const initUsers = async () => {\n  if (!(await User.findOne())) {\n    await User.create([\n      { username: 'admin', password: '123456', role: 'admin', coin: 0 },\n      { username: 'user', password: '123456', role: 'user', coin: 1000 },\n    ])\n  }\n}\n\nexport default User\n\n``````readme.md\n# Next.js Shopping Mall\n\nThis is a Next.js shopping mall project.\n\nHere is the libs used in this project:\n\n- react: ^18.3.1\n- react-dom: ^18.3.1\n- next: 15.2.4\n- mongoose: ^8.10.1\n- jose: ^5.9.6\n\n```1) Add page with path '/products' to display all products (image, name, price). 2) UI Structure For Product Cards: <div className='product-card' id='product_card_{{id}}'><img className='product-image' src={{image}}/><div className='product-name'>{{name}}</div><div className='product-price'>{{price}}</div></div>. 3) add a button (.home-go-products-link) in home page to navigate to '/products' 4) .product-card is wrapped in .product-list. 5) create css file to beautify CSS. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  app/api/products/[id]/route.ts,app/api/products/route.ts,app/api/usernames/route.ts,app/global.css,app/layout.tsx,app/login/page.tsx,app/not-found.tsx,app/page.tsx,app/products/page.tsx,app/products/products.css,instrumentation.node.ts,model/product.ts,model/user.ts,readme.md for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/nosql@0.0.1 test\n> npx @web-bench/test-util 5\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 14 tests using 9 workers\n  1) [chromium] › test/task-5.spec.js:29:1 › Check Product List ────────────────────────────────────\n    Error: page.reload: net::ERR_ABORTED; maybe frame was detached?\n    Call log:\n      - waiting for navigation until \"load\"\n      30 |   await addProduct(request, sku)\n      31 |\n    > 32 |   await page.reload()\n         |              ^\n      33 |\n      34 |   await expect(page.locator(`.product-name:has-text('${sku.name}')`).first()).toBeVisible()\n      35 | })\n        at ./task-5.spec.js:32:14\n    Error Context: test-results/task-5-Check-Product-List-chromium/error-context.md\n  2) [chromium] › test/task-5.spec.js:24:1 › Product Page Layout ───────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('WebBench Shopping Mart')\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for getByText('WebBench Shopping Mart')\n        - waiting for\" http://localhost:10006/products\" navigation to finish...\n        - navigated to \"http://localhost:10006/products\"\n      23 |\n      24 | test('Product Page Layout', async ({ page }) => {\n    > 25 |   await expect(page.getByText('WebBench Shopping Mart')).toBeVisible()\n         |                                                          ^\n      26 |   await expect(page.getByText('Copyright: Web Bench')).toBeVisible()\n      27 | })\n      28 |\n        at ./task-5.spec.js:25:58\n    Error Context: test-results/task-5-Product-Page-Layout-chromium/error-context.md\n  3) [chromium] › test/task-5.spec.js:37:1 › Navigate to product List from Home Page ───────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.product-list')\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for locator('.product-list')\n      42 |\n      43 |   await expect(page).toHaveURL('/products')\n    > 44 |   await expect(page.locator(`.product-list`)).toBeVisible()\n         |                                               ^\n      45 | })\n      46 |\n        at ./task-5.spec.js:44:47\n    Error Context: test-results/task-5-Navigate-to-product-List-from-Home-Page-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-5.spec.js:24:1 › Product Page Layout ────────────────────────────────────\n    [chromium] › test/task-5.spec.js:29:1 › Check Product List ─────────────────────────────────────\n    [chromium] › test/task-5.spec.js:37:1 › Navigate to product List from Home Page ────────────────\n  11 passed (16.9s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
/app/api/products/[id]/route.ts
import { NextResponse } from 'next/server'
import mongoose from 'mongoose'
import Product from '@/model/product'

async function connectDB() {
  if (mongoose.connection.readyState === 0) {
    await mongoose.connect(process.env.MONGO_URI!)
  }
}

export async function GET(
  request: Request,
  { params }: { params: { id: string } }
) {
  try {
    await connectDB()

    const { id } = params
    const product = await Product.findById(id).lean()

    if (!product) {
      return NextResponse.json({
        success: true,
        data: null,
      })
    }

    return NextResponse.json({
      success: true,
      data: {
        id: product._id.toString(),
        name: product.name,
        price: product.price,
        image: product.image,
        description: product.description,
        quantity: product.quantity,
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to fetch product',
      },
      { status: 500 }
    )
  }
}

export async function PUT(
  request: Request,
  { params }: { params: { id: string } }
) {
  try {
    await connectDB()

    const { id } = params
    const body = await request.json()
    const { name, price, image, description, quantity } = body

    const updatedProduct = await Product.findByIdAndUpdate(
      id,
      {
        name,
        price,
        image,
        description,
        quantity,
      },
      { new: true }
    )

    if (!updatedProduct) {
      return NextResponse.json(
        {
          success: false,
          error: 'Product not found',
        },
        { status: 404 }
      )
    }

    return NextResponse.json({
      success: true,
      data: {
        id: updatedProduct._id.toString(),
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to update product',
      },
      { status: 500 }
    )
  }
}

export async function DELETE(
  request: Request,
  { params }: { params: { id: string } }
) {
  try {
    await connectDB()

    const { id } = params
    const deletedProduct = await Product.findByIdAndDelete(id)

    if (!deletedProduct) {
      return NextResponse.json(
        {
          success: false,
          error: 'Product not found',
        },
        { status: 404 }
      )
    }

    return NextResponse.json({
      success: true,
      data: {
        id: deletedProduct._id.toString(),
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to delete product',
      },
      { status: 500 }
    )
  }
}
```
```typescript
/app/api/products/route.ts
import { NextResponse } from 'next/server'
import mongoose from 'mongoose'
import Product from '@/model/product'

async function connectDB() {
  if (mongoose.connection.readyState === 0) {
    await mongoose.connect(process.env.MONGO_URI!)
  }
}

export async function POST(request: Request) {
  try {
    await connectDB()

    const body = await request.json()
    const { name, price, image, description, quantity } = body

    const product = await Product.create({
      name,
      price,
      image,
      description,
      quantity,
    })

    return NextResponse.json({
      success: true,
      data: {
        id: product._id.toString(),
      },
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to create product',
      },
      { status: 500 }
    )
  }
}

export async function GET() {
  try {
    await connectDB()

    const products = await Product.find({}).lean()

    const formattedProducts = products.map((product: any) => ({
      id: product._id.toString(),
      name: product.name,
      price: product.price,
      image: product.image,
      description: product.description,
      quantity: product.quantity,
    }))

    return NextResponse.json({
      success: true,
      products: formattedProducts,
    })
  } catch (error) {
    return NextResponse.json(
      {
        success: false,
        error: 'Failed to fetch products',
      },
      { status: 500 }
    )
  }
}
```
```typescript
/app/api/usernames/route.ts
import { NextResponse } from 'next/server'
import mongoose from 'mongoose'
import User from '@/model/user'

async function connectDB() {
  if (mongoose.connection.readyState === 0) {
    await mongoose.connect(process.env.MONGO_URI!)
  }
}

export async function GET() {
  await connectDB()

  const users = await User.find({}, 'username').lean()
  const usernames = users.map((user: any) => user.username)

  return NextResponse.json(usernames)
}
```
```css
/app/global.css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI',
    sans-serif;
  background-color: #f5f5f7;
  color: #222;
}

.site-header {
  background-color: #ffffff;
  padding: 1rem 2rem;
  z-index: 1000;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid #e5e7eb;
  box-shadow: 0 1px 3px rgba(15, 23, 42, 0.06);
}

.site-header a {
  text-decoration: none;
  color: inherit;
}

.site-header h1 {
  font-size: 1.4rem;
  font-weight: 700;
}

main {
  flex: 1;
  padding: 1rem;
  margin: 1rem 2rem;
}

.site-footer {
  background-color: #ffffff;
  padding: 1rem 2rem;
  border-top: 1px solid #e5e7eb;
  text-align: center;
  font-size: 0.9rem;
  color: #6b7280;
}

/* Buttons */
.home-go-products-link,
.not-found-go-to-home {
  margin-top: 1.5rem;
  padding: 0.6rem 1.4rem;
  border-radius: 6px;
  border: 1px solid #0070f3;
  background-color: #0070f3;
  color: #ffffff;
  font-size: 0.95rem;
  cursor: pointer;
  transition: background-color 0.15s ease, border-color 0.15s ease,
    transform 0.1s ease, box-shadow 0.1s ease;
}

.home-go-products-link:hover,
.not-found-go-to-home:hover {
  background-color: #005ac1;
  border-color: #005ac1;
  transform: translateY(-1px);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.25);
}

/* Simple layout helpers */
.page-container {
  max-width: 960px;
  margin: 0 auto;
}

.page-title {
  font-size: 1.6rem;
  margin-bottom: 1rem;
}
```
```tsx
/app/layout.tsx
import Link from 'next/link'
import './global.css'

export const metadata = {
  title: 'Next.js',
  description: 'Generated by Next.js',
}

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>
        <header className="site-header">
          <Link href="/">
            <h1>WebBench Shopping Mart</h1>
          </Link>
        </header>
        <main>{children}</main>
        <footer className="site-footer">
          <p>Copyright: Web Bench</p>
        </footer>
      </body>
    </html>
  )
}
```
```tsx
/app/login/page.tsx
export default function LoginPage() {
  return <h1>💡 Please Login First</h1>
}
```
```tsx
/app/not-found.tsx
import Link from 'next/link'

export default function NotFound() {
  return (
    <div className="page-container">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <Link href="/">
        <button className="not-found-go-to-home">Go to Home</button>
      </Link>
    </div>
  )
}
```
```tsx
/app/page.tsx
import Link from 'next/link'

export default function HomePage() {
  return (
    <div className="page-container">
      <h1 className="page-title">🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <Link href="/products">
        <button className="home-go-products-link">Go to Products</button>
      </Link>
    </div>
  )
}
```
```tsx
/app/products/page.tsx
import Link from 'next/link'
import './products.css'

async function fetchProducts() {
  const res = await fetch('/api/products', {
    cache: 'no-store',
  })

  if (!res.ok) {
    throw new Error('Failed to fetch products')
  }

  const data = await res.json()
  return data.products || []
}

export default async function ProductsPage() {
  const products = await fetchProducts()

  return (
    <div className="page-container">
      <h1 className="page-title">Products</h1>
      <div className="product-list">
        {products.map((product: any) => (
          <div
            className="product-card"
            id={`product_card_${product.id}`}
            key={product.id}
          >
            <img
              className="product-image"
              src={product.image}
              alt={product.name}
            />
            <div className="product-name">{product.name}</div>
            <div className="product-price">{product.price}</div>
          </div>
        ))}
      </div>
      <Link href="/">
        <button className="home-go-products-link">Back to Home</button>
      </Link>
    </div>
  )
}
```
```css
/app/products/products.css
.product-list {
  display: flex;
  flex-wrap: wrap;
  gap: 1.5rem;
  justify-content: flex-start;
  margin-top: 1.5rem;
}

.product-card {
  width: 220px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  overflow: hidden;
  background-color: #ffffff;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
  transition: transform 0.15s ease, box-shadow 0.15s ease;
  display: flex;
  flex-direction: column;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.12);
}

.product-image {
  width: 100%;
  height: 180px;
  object-fit: cover;
  background-color: #f5f5f5;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  padding: 0.75rem 0.75rem 0.25rem;
  color: #333333;
}

.product-price {
  font-size: 0.95rem;
  font-weight: 500;
  padding: 0 0.75rem 0.75rem;
  color: #0070f3;
}
```
```typescript
/instrumentation.node.ts
import mongoose from 'mongoose'
import { initUsers } from './model/user'

export async function register() {
  // 1. Connect to MongoDB
  if (mongoose.connection.readyState === 0) {
    await mongoose.connect(process.env.MONGO_URI!)
  }

  // 2. init two users
  await initUsers()
}
```
```typescript
/model/product.ts
import mongoose from 'mongoose'

const productSchema = new mongoose.Schema({
  name: { type: String, required: true },
  price: { type: Number, required: true },
  image: { type: String, required: true },
  description: { type: String, required: true },
  quantity: { type: Number, required: true },
})

const Product: mongoose.Model<{
  name?: string
  price?: number
  image?: string
  description?: string
  quantity?: number
}> = mongoose.models.Product || mongoose.model('Product', productSchema)

export default Product
```
```typescript
/model/user.ts
import mongoose from 'mongoose'

const userSchema = new mongoose.Schema({
  username: String,
  password: String,
  role: String,
  coin: Number,
})

userSchema.index({ username: 1 }, { unique: true })

const User: mongoose.Model<{
  username?: string
  password?: string
  role?: string
  coin?: number
}> = mongoose.models.User || mongoose.model('User', userSchema)

// Initial Users will be init When server registered
export const initUsers = async () => {
  if (!(await User.findOne())) {
    await User.create([
      { username: 'admin', password: '123456', role: 'admin', coin: 0 },
      { username: 'user', password: '123456', role: 'user', coin: 1000 },
    ])
  }
}

export default User
```
```markdown
/readme.md
# Next.js Shopping Mall

This is a Next.js shopping mall project.

Here is the libs used in this project:

- react: ^18.3.1
- react-dom: ^18.3.1
- next: 15.2.4
- mongoose: ^8.10.1
- jose: ^5.9.6

1) Add page with path '/products' to display all products (image, name, price).  
2) UI Structure For Product Cards:  
`<div className='product-card' id='product_card_{{id}}'><img className='product-image' src={{image}}/><div className='product-name'>{{name}}</div><div className='product-price'>{{price}}</div></div>`.  
3) Add a button (.home-go-products-link) in home page to navigate to '/products'.  
4) .product-card is wrapped in .product-list.  
5) Create css file to beautify CSS.
```
