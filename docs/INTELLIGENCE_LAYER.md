# Intelligence Layer

## Messy Input
Scanned PDF or image of a paper/digital invoice — inconsistent layouts, fonts, languages.

## Auto-Structure Schema (what the AI must return)
```json
{
  "vendor": "Acme Supplies Pte Ltd",
  "vendor_confidence": 0.97,
  "amount": 1240.50,
  "amount_confidence": 0.99,
  "invoice_number": "INV-20250612",
  "invoice_number_confidence": 0.95,
  "invoice_date": "2025-06-12",
  "invoice_date_confidence": 0.91,
  "category": "Office Supplies",
  "category_confidence": 0.78
}
```
All fields stored with `_source = 'openai-gpt4o'` and `_review_status = 'unreviewed'`.

## Events to Track
- Invoice uploaded
- Extraction completed (with per-field confidence)
- Field corrected by admin (old vs new value)
- Invoice saved to tracker
- Invoice submitted

## Scoring Rules (rule-based v1)
- Confidence ≥ 0.90 → green (accept as-is)
- Confidence 0.70–0.89 → amber (highlight, prompt review)
- Confidence < 0.70 → red (flag for manual entry)

## v1 vs Later
**v1:** Single-invoice extraction, rule-based confidence highlighting, manual correction form.
**Later:** Batch upload, learn from admin corrections to improve future confidence, category auto-suggest based on vendor history.