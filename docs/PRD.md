# PRD — Invoice Automation Tool

## Problem
Finance admins manually scan invoices, re-key every field into an Excel tracker, then email submissions to finance. This takes hours per month and introduces keying errors.

## Target User
Finance admin — one person handling monthly invoice intake and submission.

## Core Objects
- **Invoice** — the scanned document + extracted fields
- **Tracker Entry** — the structured row representing one invoice in the monthly ledger
- **Submission** — the act of sending a batch of invoices to finance

## MVP Must-Haves
- [ ] Upload a scanned invoice (PDF or image)
- [ ] Auto-extract key fields: vendor, amount, date, invoice number, category
- [ ] Review extracted fields and correct any errors before saving
- [ ] Tracker view listing all invoices for the current month with totals
- [ ] Mark invoices as "Ready to Submit" and trigger a submission to finance (email or export)
- [ ] Submission log showing what was sent, when, and by whom
- [ ] Seed demo invoices so the app is immediately usable without uploading anything

## Non-Goals (v1)
- Multi-user / team access
- Integration with accounting software (Xero, QuickBooks)
- Automated approval workflows with multi-level sign-off
- Mobile app
- OCR of handwritten invoices

## Success Criteria
**End-to-end scenario:** Admin uploads a scanned invoice → fields are auto-extracted and displayed → admin corrects one field → saves to tracker → marks it ready → submits the batch → submission appears in the log. Total time: under 3 minutes. Previously: 20+ minutes of manual work.

## Definition of Done
The above scenario executes without error against the live database, UI reflects each state change immediately, no dead buttons, empty and error states are handled, and the submission log entry persists after a page refresh.