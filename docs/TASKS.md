# Tasks & Sprints

## Sprint 1 — Database + Invoice Upload + Extraction Engine
**Goal:** The core engine works end-to-end: upload → extract → save to DB. Viewable without login.
- [ ] Run migration SQL (invoices, tracker_entries, submissions, audit_logs tables + seed data)
- [ ] Supabase Storage bucket `invoices` (public read for demo, restricted later)
- [ ] Upload page: drag-drop or file picker, accepts PDF/image, stores to Supabase Storage
- [ ] On upload: create `invoice` row with `status = 'processing'`
- [ ] Server API route `POST /api/extract` — calls OpenAI, writes extracted fields + confidence back to invoice row
- [ ] Review screen: shows all extracted fields, colour-coded by confidence (green/amber/red)
- [ ] Edit any field inline; on Save → `status = 'reviewed'`, write audit_log row
- [ ] Empty state on upload page; error state if extraction fails (show manual entry form)
- [ ] Seed 4 demo invoices visible on load without login

**Definition of Done:** Upload a real invoice → fields extracted and shown with confidence colours → edit one field → Save → row persists in DB with `status = 'reviewed'`. Visible to anonymous visitor.

---

## Sprint 2 — Tracker + Submit + Submission Log ✅ v1 functional milestone
**Goal:** Full workflow usable end-to-end; success scenario passes.
- [ ] Tracker page: lists all invoices for selected month, shows vendor / amount / category / status
- [ ] Running monthly total at top of tracker
- [ ] "Mark Ready" button per invoice row → `tracker_entry.status = 'ready'` + audit log
- [ ] Submit page: shows all `ready` invoices, batch total, recipient email field
- [ ] Submit action: creates `submission` row, updates invoices to `status = 'submitted'`, sends email (or exports CSV as fallback)
- [ ] Submission log page: lists all past submissions with date, total, method, recipient
- [ ] Empty states: no invoices this month; no submissions yet
- [ ] Error state: submission fails → status stays `ready`, error toast shown

**Definition of Done:** Full success scenario (PRD) executes, submission row persists, log shows it after refresh, no dead buttons.

---

## Sprint 3 — Polish + Reliability
**Goal:** Production-ready feel for daily use.
- [ ] Loading skeletons on tracker and log pages
- [ ] Bulk select + mark-ready on tracker
- [ ] CSV export of monthly tracker (as backup for finance)
- [ ] Confidence correction learning: log every admin correction with old/new value
- [ ] Basic monthly expenditure chart on tracker (bar chart by category)

**Definition of Done:** All Sprint 1+2 test steps still pass; chart renders; CSV export downloads a valid file.

---

## Sprint 4 — Lock It Down
**Goal:** Safe for real data.
- [ ] Supabase Auth (email + password)
- [ ] Login / signup pages; redirect unauthenticated users
- [ ] Replace v1 RLS policies with `auth.uid() = user_id` on all tables
- [ ] Set `user_id` on every insert from `auth.uid()`
- [ ] Storage bucket: owner-prefix restriction
- [ ] Confirm RLS blocks cross-user reads with a logged-out browser test

**Definition of Done:** Logged-out user sees login page only; two test accounts cannot see each other's invoices; all Sprint 2 test steps pass when logged in.

---

## Gantt (sprint → feature)
```
Sprint 1 | DB schema · file upload · extraction engine · review screen
Sprint 2 | Tracker · submit action · submission log  ← v1 functional
Sprint 3 | Polish · bulk actions · chart · CSV export
Sprint 4 | Auth · RLS lock-down · storage security
```