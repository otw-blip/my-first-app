# Security

## Secret Handling
- `OPENAI_API_KEY` and `SUPABASE_SERVICE_ROLE_KEY` live only in Vercel environment variables
- All AI calls go through a Next.js server-side API route — the browser never sees secrets
- Supabase anon key (safe for browser) used for all client reads/writes

## Permission Model (v1 → lock-down)
- v1: Permissive RLS policies — demo works without login; no sensitive real data yet
- Lock-down sprint: `auth.uid() = user_id` on every table; Storage bucket restricted to owner prefix
- Agent tools run with the calling user's Supabase session — they cannot exceed the user's own RLS permissions

## Approved Tools Only
- Only `extract_invoice_fields`, `save_tracker_entry`, `submit_batch` are callable
- No `run_any`, `eval`, or raw SQL execution from the frontend or agent
- Every tool call writes an audit log row before returning

## Audit Principle
- Every state-changing action (extract, save, submit, delete) produces an `audit_log` row
- Logs are append-only; no UI permits deleting audit rows
- Before shipping real data, confirm RLS is active and tested with a logged-out browser session

## Stop Point
If implementing email delivery or Storage signed URLs, verify Supabase docs or get a human reviewer — do not guess at security-sensitive configurations.