# Agentic Layer

## Risk Levels & Actions

### Low Risk — Auto-execute
- Extract fields from uploaded invoice (tag, score, draft values)
- Calculate monthly totals for tracker
- Flag low-confidence fields for review

### Medium Risk — Require admin confirmation
- Save reviewed invoice to tracker (`status → reviewed`) — admin clicks Save
- Mark invoice as Ready to Submit — admin clicks Ready

### High Risk — Explicit approval required
- **Submit to finance** — admin selects invoices, reviews batch total, confirms recipient, then clicks Send. Never fires automatically.

### Critical — Human only
- Deleting a submission record
- Changing a submitted invoice's amount after submission

## Named Tools (v1)
- `extract_invoice_fields(file_url)` — calls OpenAI, returns structured JSON
- `save_tracker_entry(invoice_id)` — upserts tracker row
- `submit_batch(invoice_ids[], recipient)` — creates submission row + sends email/export

## Audit Log Fields
- `id`, `invoice_id`, `action`, `actor` (user_id or `'system'`), `old_value` (jsonb), `new_value` (jsonb), `created_at`

## v1 vs Later
**v1:** All three named tools above, admin approves every submission.
**Later:** Scheduled auto-submission on month-end, accounting system push tools.