# Database Schema (PostgreSQL / Supabase)

Single source of truth = `migrations/` (run in order) + `seeds/`.

```
./run_all.sh "postgresql://user:pass@host:5432/dbname"
```
Safe to re-run: no DROP TABLE, all objects use IF NOT EXISTS / DROP TRIGGER IF EXISTS / ON CONFLICT.

| # | File | Tables / purpose |
|---|------|------------------|
| 001 | create_users | users (UUID id) |
| 002 | create_projects | projects (user_id -> users.id, status CHECK) |
| 003 | create_orders | orders (user_id -> users.id, project_id -> projects.id, status CHECK) |
| 004 | create_payments | payments (order_id -> orders.id, payment_status CHECK) |
| 005 | create_files_reviews_notifications | files, reviews, notifications |
| 006 | updated_at_triggers | set_updated_at() trigger on users, projects, orders, payments |

## Relationships
- users 1-N projects (CASCADE) · users 1-N orders (RESTRICT) · projects 1-N orders (SET NULL)
- orders 1-N payments (RESTRICT) · users/projects 1-N files (CASCADE)
- projects 1-N reviews (CASCADE) · users 1-N reviews (CASCADE; a user may review a project more than once) · users 1-N notifications (CASCADE)

## `legacy/`
Old, conflicting files (BIGINT users table, second payments table, Supabase hardening for a different
"skillbridge" schema). NOT part of the migration chain. Do not run them with the migrations.
