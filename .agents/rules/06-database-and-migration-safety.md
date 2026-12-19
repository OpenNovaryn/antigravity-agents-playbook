---
trigger: model_decision
description: Apply when writing SQL queries, ORM models, schema migrations, index changes, seed scripts, or database access layers.
---

# Database & Migration Safety

Apply these rules whenever modifying database schemas, writing queries, or preparing production migrations.

## 1. Query Safety & Data Integrity
- **Parameterized Queries Only**: Always bind parameters using placeholders (`$1`, `?`, named params, or safe ORM builders). Never interpolate untrusted strings into SQL, `ORDER BY`, or `WHERE` clauses; allowlist dynamic sort columns and directions.
- **Explicit Transactions**: Wrap multi-step state mutations in atomic transactions with clear rollback behavior. Keep transactions short—never perform external HTTP calls or slow file I/O while holding a database transaction open.
- **Bounded Reads & Writes**: Paginate list queries (prefer keyset/cursor pagination on large tables) and batch bulk backfills/deletes to avoid long table locks and memory spikes.

## 2. Destructive Migration Guardrails
- **Mandatory Backup & Verification Note**: Before any destructive or irreversible migration (`DROP TABLE`, `DROP COLUMN`, `TRUNCATE`, `ALTER COLUMN TYPE`, bulk `DELETE`/`UPDATE`), explicitly document:
  1. The exact pre-migration backup/snapshot command or verification step.
  2. The rollback or recovery strategy if deployment fails halfway.
- **Expand-and-Contract Pattern**: For zero-downtime production changes (renaming/splitting/dropping columns), use a multi-step rollout:
  1. **Expand**: Add the new nullable column/table and backfill asynchronously.
  2. **Migrate**: Dual-write/switch application reads to the new structure.
  3. **Contract**: Drop the old column/table only after all running instances stop referencing it.
- **Avoid Long Table Locks**: Prefer non-blocking operations where the engine supports them (e.g. `CREATE INDEX CONCURRENTLY` in PostgreSQL, adding nullable columns without rewriting existing rows, setting `lock_timeout` and `statement_timeout`).

## 3. Indexes & Query Performance
- **Index What You Filter & Join**: Add indexes for foreign keys, frequent `WHERE` filters, uniqueness constraints, and composite sort/filter patterns—ordered by selectivity and query shape.
- **Check Execution Plans**: For non-trivial queries or high-traffic paths, inspect `EXPLAIN (ANALYZE, BUFFERS)` (or engine equivalent) to catch sequential scans, N+1 query loops, or unindexed joins.
- **Avoid Over-Indexing**: Do not blindly index every column; redundant indexes slow down `INSERT`/`UPDATE`/`DELETE` and bloat storage.

## 4. Migration Checklist
Before finalizing a migration PR:
1. Confirm the migration is deterministic, versioned, and reversible (or explicitly notes why rollback requires restore from backup).
2. Test the migration against realistic seed data (not just an empty database).
3. Verify no production credentials or sensitive seed data appear in migration scripts.
