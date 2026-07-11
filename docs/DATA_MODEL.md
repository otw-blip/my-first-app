# Data Model

## invoices
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid nullable | owner, set at lock-down |
| file_url | text | Supabase Storage path |
| file_name | text | original filename |
| status | text | `processing` / `extracted` / `reviewed` / `submitted` |
| vendor | text | AI-extracted |
| vendor_source | text | e.g. `openai-gpt4o` |
| vendor_confidence | numeric | 0–1 |
| vendor_review_status | text | `unreviewed` / `confirmed` / `corrected` |
| amount | numeric | AI-extracted |
| amount_source | text | |
| amount_confidence | numeric | |
| amount_review_status | text | |
| invoice_number | text | AI-extracted |
| invoice_number_source | text | |
| invoice_number_confidence | numeric | |
| invoice_number_review_status | text | |
| invoice_date | date | AI-extracted |
| invoice_date_source | text | |
| invoice_date_confidence | numeric | |
| invoice_date_review_status | text | |
| category | text | AI-extracted |
| category_source | text | |
| category_confidence | numeric | |
| category_review_status | text | |
| notes | text nullable | admin notes |
| created_at | timestamptz | |

## tracker_entries
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid nullable | |
| invoice_id | uuid FK → invoices | |
| month_year | text | e.g. `2025-07` |
| amount | numeric | copied from invoice |
| category | text | |
| status | text | `pending` / `ready` / `submitted` |
| created_at | timestamptz | |

## submissions
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid nullable | |
| submitted_at | timestamptz | |
| invoice_ids | uuid[] | array of submitted invoice ids |
| total_amount | numeric | |
| method | text | `email` / `csv_export` |
| recipient | text | finance email or export filename |
| status | text | `sent` / `exported` / `failed` |
| created_at | timestamptz | |

## RLS
- v1: permissive read + write for all tables (demo-first)
- Lock-down sprint: restrict to `auth.uid() = user_id`