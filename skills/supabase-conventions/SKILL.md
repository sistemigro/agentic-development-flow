---
name: supabase-conventions
description: House conventions for projects built on Supabase — environment and project separation, migrations as the only path to a schema change, API key and env-var discipline, the RLS performance playbook, CI/CD and backup rituals, plus what the implementer must do and the reviewer must check. Load it only when the project actually uses Supabase; the first section is the check. It owns the house process and delegates SQL-level rules to `supabase-postgres-best-practices` and platform, client, auth and debugging detail to the `supabase` skill.
---

# Supabase conventions

## 1. Does this project use Supabase?

This skill applies **only** if at least one of these is true:

- a `supabase/` directory exists (`config.toml`, `migrations/`, `schemas/`,
  `functions/`, `seed.sql`);
- the manifest depends on `@supabase/supabase-js`, `@supabase/ssr`,
  `supabase` (npm dev dependency or pip), or `supabase-py`;
- an env file, env example or deployment config references a Supabase URL,
  publishable/anon key, secret/service-role key, or a project ref;
- the project is configured with the Supabase MCP server.

If none of them hold, stop — do not introduce Supabase because this skill
exists, and do not apply its rules to another backend.

## 2. Which skill answers which question

| Question | Skill |
| --- | --- |
| House process: environments, migration workflow, keys, review gates | this skill |
| Platform behavior: clients, SSR, auth sessions, Storage, Edge Functions, Realtime, CLI, MCP, debugging, security traps | `supabase` |
| SQL-level rules: query performance, indexes, schema design, locking, connection management, RLS policy authoring | `supabase-postgres-best-practices` |

Load the upstream skill that covers the layer you are touching. This file never
restates their rules; where they disagree with it, they win on their layer.

## 3. Never answer Supabase from memory

Supabase changes often — function signatures, `config.toml` keys, key naming,
CLI commands. Before implementing, check `https://supabase.com/changelog.md`
for breaking changes relevant to the task and read the current docs (any docs
page can be fetched as Markdown by appending `.md` to its path). Discover CLI
commands with `--help` rather than recalling them. After a change, run a query
or test that proves it works; an unverified fix is unfinished.

## 4. Environments

**Rule #1: never work directly on production.** One project used as both
playground and live app is how a `DROP TABLE` reaches users.

- At least **two** projects — `<app>-dev` and `<app>-prod`. Add `<app>-staging`
  when a team needs a promotion step. Boring names reduce mistakes.
- Changes flow **one direction only**: local → dev → (staging) → production.
  Never sync backwards.
- Nobody touches the production Dashboard for schema work. Production
  credentials never live on a developer machine.
- Keep project ref IDs recorded somewhere the team can find them, and run
  `supabase status` before pushing anything.
- Git branches map to environments: `main` → production, `develop` → staging,
  feature branches → preview. Our `create-new-branch` skill produces the
  feature branch; `create-pull-request` opens the PR that triggers the preview.
- Supabase preview branches give a PR its own isolated instance with its own
  credentials — use them to test a migration before it reaches staging.

## 5. Migrations are commits for the database

Schema changes happen through files in `supabase/migrations/`, never by hand in
a Dashboard.

- Create one with `supabase migration new <name>` — never invent a filename or
  a timestamp format.
- If a project uses declarative schemas (`supabase/schemas/`, or `schema_paths`
  in `config.toml`), edit the desired state there and generate the migration;
  do not hand-write one. See the `supabase` skill for both workflows.
- Iterate against the local database, then generate a clean migration. Do not
  write a migration-history entry per attempt.
- **Prove the migration runs on a fresh database**: `supabase db reset`. If a
  reset works locally, production will too. This is what prevents schema drift.
- If someone changed the Dashboard, capture it: `supabase db diff -f <name>`.
- On a merge conflict between two migrations, rename one with a later timestamp
  and re-run `supabase db reset` to verify the order.
- Run `supabase db advisors` (or the MCP `get_advisors` tool) before committing
  a schema change, and fix what it reports.
- Every migration is reviewed like code and committed with the feature that
  needs it.

## 6. Keys and environment variables

- Anything prefixed `NEXT_PUBLIC_` (or the equivalent in another framework)
  **ships to the browser**. Only a publishable key belongs there.
- The **secret / service-role key never reaches client code, a repo, or a log**.
  It lives in server-side config only. Prefer current publishable and secret
  keys over the legacy `anon` / `service_role` pair in new work.
- Build **two clients**: a browser client with the publishable key, and a
  server client with the secret key. Never import the server client into a
  browser bundle.
- `.env.local` is never committed; `.env.example` documents every required
  variable with no real values.
- CI uses a **scoped** personal access token, never the full-account token the
  browser login flow creates.
- A leaked key is an incident: rotate it in the Dashboard, update every
  environment, and scrub the history.

## 7. Row Level Security

**Correctness first.** Enable RLS on every table in an exposed schema —
`public` included — in the same migration that creates the table. Without it,
anyone with the project URL can read the data. Then write policies that match
the real access model instead of defaulting every table to `auth.uid()`. The
`supabase` skill lists the traps that silently defeat RLS (views, `UPDATE`
needing a `SELECT` policy, `WITH CHECK`, `SECURITY DEFINER`, `user_metadata`,
`auth.role()`); read it before writing policies.

**Then performance.** RLS runs per row, so a careless policy is a full-table
scan on every query. From Supabase's 100K-row benchmark:

| Do this | Why |
| --- | --- |
| Index every column a policy references that is not already a PK or unique | ~171 ms → under 0.1 ms |
| Wrap stable functions in a subselect — `(select auth.uid()) = user_id`, `(select is_admin())` | caches per query instead of per row; ~11,000 ms → ~7 ms. Only valid when the result does not depend on the row |
| Add the filter to the query too — `.eq('user_id', userId)` — and treat RLS as security, not filtering | ~171 ms → ~9 ms |
| Use a `security definer` function to avoid running a joined table's RLS | ~178,000 ms → ~12 ms. Keep such functions in an unexposed schema and check `auth.uid()` inside |
| Shape joins so a row column is compared to a fixed set: `team_id in (select team_id from team_user where user_id = auth.uid())` | far cheaper than putting `auth.uid()` on the inner side |
| Always add `TO authenticated` (or the right role) rather than leaving a policy open to `public` | rejects `anon` before the policy body runs; ~170 ms → under 0.1 ms |

Never rely on `auth.uid()` or `auth.jwt()` alone to exclude the `anon` role.

Measure rather than guess: compare `explain analyze` with RLS on and off in a
non-production project, after `set session role authenticated` and
`set request.jwt.claims`, or use `.explain({ analyze: true })` from the client.

## 8. CI/CD and backups

- Migrations reach a remote project through CI, not a developer's terminal: a
  GitHub Actions workflow that links the project ref for the branch and runs
  `supabase db push`, with the project refs and a scoped access token in
  repository secrets.
- Production needs Point in Time Recovery, or at minimum a scheduled dump.
- A backup nobody has restored is not a backup. Restore into a scratch project
  periodically and confirm the app works against it.
- After a production deploy, watch it for a few minutes before moving on.

## 9. What the implementer does

- Load the `supabase` skill for the layer being touched and
  `supabase-postgres-best-practices` before writing any SQL, schema, policy or
  index.
- Every new table ships with RLS enabled and its policies in the same
  migration.
- Put the schema change in a migration, prove it with `supabase db reset`, run
  the advisors, and commit the migration with the code that needs it.
- Keep the secret key server-side; add any new variable to `.env.example`.
- Never point local development or a test at the production project.
- Record in the implementation log which project the work was verified against
  and which migrations were added.

## 10. What the reviewer checks

Treat each of these as a blocker unless the plan explicitly says otherwise:

1. RLS enabled on every new or altered table in an exposed schema, with
   policies that restrict rows and not merely the role.
2. No secret or service-role key reachable from client code, a committed file,
   or a log; no secret behind a public env-var prefix.
3. Schema changes present as migrations, not as prose or Dashboard steps, and
   ordered so a fresh `supabase db reset` succeeds.
4. Policy columns indexed; stable functions wrapped in a subselect; queries
   carrying their own filter alongside RLS.
5. No `SECURITY DEFINER` added to silence a permissions error, and none left in
   an exposed schema without an internal `auth.uid()` check.
6. No new dependency on the production project for development or tests.
7. `.env.example` updated for every new variable.

The compression pass applies normally — but never simplify away a policy, a
`WITH CHECK`, a validation at a trust boundary, or an index a policy depends on.

## Sources

- The Vibe Coder's Guide to Supabase Environments —
  `https://supabase.com/blog/the-vibe-coders-guide-to-supabase-environments`
- RLS Performance and Best Practices —
  `https://supabase.com/kb/troubleshooting/rls-performance-and-best-practices-Z5Jjwv`
- Introducing: Postgres Best Practices —
  `https://supabase.com/blog/postgres-best-practices-for-ai-agents`
- Upstream skills: `https://github.com/supabase/agent-skills`
