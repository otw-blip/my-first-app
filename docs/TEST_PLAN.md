# Test Plan

## Success Scenario (manual walkthrough)
1. Open the app as an anonymous visitor — tracker shows 4 seeded demo invoices. ✓
2. Click Upload → drag a PDF invoice onto the drop zone → file uploads, spinner appears. ✓
3. Extraction completes → Review screen shows vendor, amount, date, invoice number, category with confidence badges. ✓
4. Manually change the `category` field (simulating a correction) → click Save. ✓
5. Navigate to Tracker → new invoice appears in current month list; monthly total is updated. ✓
6. Click "Mark Ready" on the new invoice → status badge changes to `Ready`. ✓
7. Click Submit Batch → enter finance email → confirm → success toast. ✓
8. Navigate to Submission Log → entry shows correct date, total, recipient. ✓
9. Refresh the page → submission log entry still there. ✓

## Empty State Tests
- Tracker with no invoices this month → shows "No invoices yet — upload one to get started."
- Submission log with no submissions → shows "No submissions yet."
- Upload page before any upload → shows upload prompt with instructions.

## Error State Tests
- Upload a non-PDF/image file → shows "Unsupported file type" error, no row created.
- Simulate extraction API failure (disable API key in dev) → Review screen shows blank form with "Extraction failed — enter fields manually" message; manual save still works.
- Submit with no invoices marked Ready → Submit button is disabled.
- Submit action fails (network off) → toast: "Submission failed — your invoices are still marked Ready. Try again."

## Data Integrity Checks
- After saving a corrected field, confirm `_review_status = 'corrected'` and `_confidence` retains original value in DB.
- After submission, confirm all submitted invoice rows have `status = 'submitted'` in DB.
- Confirm audit_log has one row per save and one row per submission.