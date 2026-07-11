create table if not exists invoices (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  file_url text,
  file_name text,
  status text not null default 'extracted',
  vendor text,
  vendor_source text,
  vendor_confidence numeric,
  vendor_review_status text default 'unreviewed',
  amount numeric,
  amount_source text,
  amount_confidence numeric,
  amount_review_status text default 'unreviewed',
  invoice_number text,
  invoice_number_source text,
  invoice_number_confidence numeric,
  invoice_number_review_status text default 'unreviewed',
  invoice_date date,
  invoice_date_source text,
  invoice_date_confidence numeric,
  invoice_date_review_status text default 'unreviewed',
  category text,
  category_source text,
  category_confidence numeric,
  category_review_status text default 'unreviewed',
  notes text,
  created_at timestamptz not null default now()
);

alter table invoices enable row level security;
drop policy if exists "invoices_v1_read" on invoices;
create policy "invoices_v1_read" on invoices for select using (true);
drop policy if exists "invoices_v1_write" on invoices;
create policy "invoices_v1_write" on invoices for all using (true) with check (true);

create table if not exists tracker_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  invoice_id uuid references invoices(id),
  month_year text,
  amount numeric,
  category text,
  status text not null default 'pending',
  created_at timestamptz not null default now()
);

alter table tracker_entries enable row level security;
drop policy if exists "tracker_entries_v1_read" on tracker_entries;
create policy "tracker_entries_v1_read" on tracker_entries for select using (true);
drop policy if exists "tracker_entries_v1_write" on tracker_entries;
create policy "tracker_entries_v1_write" on tracker_entries for all using (true) with check (true);

create table if not exists submissions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  submitted_at timestamptz not null default now(),
  invoice_ids uuid[],
  total_amount numeric,
  method text,
  recipient text,
  status text not null default 'sent',
  created_at timestamptz not null default now()
);

alter table submissions enable row level security;
drop policy if exists "submissions_v1_read" on submissions;
create policy "submissions_v1_read" on submissions for select using (true);
drop policy if exists "submissions_v1_write" on submissions;
create policy "submissions_v1_write" on submissions for all using (true) with check (true);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  invoice_id uuid,
  action text,
  actor text,
  old_value jsonb,
  new_value jsonb,
  created_at timestamptz not null default now()
);

alter table audit_logs enable row level security;
drop policy if exists "audit_logs_v1_read" on audit_logs;
create policy "audit_logs_v1_read" on audit_logs for select using (true);
drop policy if exists "audit_logs_v1_write" on audit_logs;
create policy "audit_logs_v1_write" on audit_logs for all using (true) with check (true);

insert into invoices (id, file_url, file_name, status, vendor, vendor_source, vendor_confidence, vendor_review_status, amount, amount_source, amount_confidence, amount_review_status, invoice_number, invoice_number_source, invoice_number_confidence, invoice_number_review_status, invoice_date, invoice_date_source, invoice_date_confidence, invoice_date_review_status, category, category_source, category_confidence, category_review_status) values
  (gen_random_uuid(), '/demo/invoice_001.pdf', 'invoice_001.pdf', 'reviewed', 'Acme Supplies Pte Ltd', 'openai-gpt4o', 0.97, 'confirmed', 1240.50, 'openai-gpt4o', 0.99, 'confirmed', 'INV-20250601', 'openai-gpt4o', 0.95, 'confirmed', '2025-06-01', 'openai-gpt4o', 0.97, 'confirmed', 'Office Supplies', 'openai-gpt4o', 0.88, 'confirmed'),
  (gen_random_uuid(), '/demo/invoice_002.pdf', 'invoice_002.pdf', 'reviewed', 'FastPrint Services', 'openai-gpt4o', 0.93, 'confirmed', 560.00, 'openai-gpt4o', 0.98, 'confirmed', 'FP-2025-441', 'openai-gpt4o', 0.91, 'confirmed', '2025-06-05', 'openai-gpt4o', 0.96, 'confirmed', 'Printing', 'openai-gpt4o', 0.82, 'corrected'),
  (gen_random_uuid(), '/demo/invoice_003.pdf', 'invoice_003.pdf', 'reviewed', 'CloudHost Infra', 'openai-gpt4o', 0.99, 'confirmed', 3200.00, 'openai-gpt4o', 0.99, 'confirmed', 'CH-INV-20250607', 'openai-gpt4o', 0.97, 'confirmed', '2025-06-07', 'openai-gpt4o', 0.99, 'confirmed', 'IT Infrastructure', 'openai-gpt4o', 0.95, 'confirmed'),
  (gen_random_uuid(), '/demo/invoice_004.pdf', 'invoice_004.pdf', 'extracted', 'City Courier Express', 'openai-gpt4o', 0.72, 'unreviewed', 185.00, 'openai-gpt4o', 0.89, 'unreviewed', 'CCE-0098', 'openai-gpt4o', 0.68, 'unreviewed', '2025-06-10', 'openai-gpt4o', 0.85, 'unreviewed', 'Logistics', 'openai-gpt4o', 0.61, 'unreviewed');

insert into tracker_entries (invoice_id, month_year, amount, category, status)
select id, '2025-06', amount, category, 'ready' from invoices where vendor in ('Acme Supplies Pte Ltd', 'FastPrint Services', 'CloudHost Infra');

insert into submissions (submitted_at, invoice_ids, total_amount, method, recipient, status)
values (now() - interval '5 days',
  array(select id from invoices where vendor in ('Acme Supplies Pte Ltd', 'FastPrint Services')),
  1800.50,
  'email',
  'finance@company.com',
  'sent');