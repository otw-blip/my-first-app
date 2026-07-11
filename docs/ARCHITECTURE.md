# Architecture

## Stack
- **Frontend:** Next.js (App Router)
- **Database + Storage:** Supabase (Postgres + Storage for invoice files)
- **AI Extraction:** OpenAI GPT-4o via server-side API route (never called from the browser)
- **Hosting:** Vercel

## What to Build Now vs Later
**Now:** Upload → extract → review/edit → tracker → submit → log
**Later:** Accounting system integrations, multi-user RLS, bulk upload, approval chains

## Key User Action — Step-by-Step
1. Admin uploads PDF/image via the Upload page
2. File is stored in Supabase Storage; a new `invoice` row is created with `status = 'processing'`
3. A server-side API route sends the file to OpenAI; extracted fields are written back to the `invoice` row with `confidence` scores
4. Admin sees the Review screen; low-confidence fields are highlighted; admin corrects if needed
5. Admin saves → `invoice.status = 'reviewed'`; a `tracker_entry` row is upserted
6. Tracker page shows all invoices for the month with running totals
7. Admin selects invoices, clicks Submit → a `submission` row is created; status emails are sent (or CSV exported)
8. Submission log confirms what was sent

## Layer Order
1. **Data first** — tables, constraints, RLS policies
2. **App logic** — upload, CRUD, tracker aggregations, submission action
3. **Smart features** — OCR extraction, confidence scoring, field highlighting

## Why It Runs Without AI
If extraction fails, the admin sees a blank review form and fills fields manually. All save/submit/log logic is pure database operations — AI only pre-fills the form.