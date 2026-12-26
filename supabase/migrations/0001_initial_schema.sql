create extension if not exists pgcrypto;
create type public.app_role as enum ('admin','retailer','customer');
create type public.print_order_status as enum ('draft','awaiting_payment','paid','queued','printing','completed','failed','cancelled');
create type public.payment_status as enum ('created','pending','succeeded','failed','refunded');

create table public.profiles (id uuid primary key references auth.users(id) on delete cascade, full_name text, phone text, role public.app_role not null default 'customer', created_at timestamptz not null default now());
create table public.shops (id uuid primary key default gen_random_uuid(), owner_id uuid not null references public.profiles(id), name text not null, slug text not null unique, address text, is_active boolean not null default true, created_at timestamptz not null default now());
create table public.printers (id uuid primary key default gen_random_uuid(), shop_id uuid not null references public.shops(id) on delete cascade, label text not null, platform text not null check(platform in ('windows','android')), status text not null default 'offline' check(status in ('offline','online','paused','error')), last_seen_at timestamptz, agent_version text, created_at timestamptz not null default now());
create table public.print_orders (id uuid primary key default gen_random_uuid(), shop_id uuid not null references public.shops(id), customer_id uuid references public.profiles(id), status public.print_order_status not null default 'draft', page_count integer not null check(page_count between 1 and 500), copies integer not null default 1 check(copies between 1 and 100), total_paise integer not null check(total_paise = page_count * copies * 500), retailer_share_paise integer not null check(retailer_share_paise = page_count * copies * 400), platform_share_paise integer not null check(platform_share_paise = page_count * copies * 100), print_options jsonb not null default '{}'::jsonb, paid_at timestamptz, created_at timestamptz not null default now());
create table public.order_files (id uuid primary key default gen_random_uuid(), order_id uuid not null references public.print_orders(id) on delete cascade, storage_path text not null, mime_type text not null check(mime_type in ('application/pdf','image/jpeg','image/png','image/webp')), page_count integer not null check(page_count > 0), file_size_bytes bigint not null check(file_size_bytes > 0), created_at timestamptz not null default now());
create table public.payments (id uuid primary key default gen_random_uuid(), order_id uuid not null unique references public.print_orders(id), provider text not null, provider_payment_id text unique, amount_paise integer not null check(amount_paise > 0), status public.payment_status not null default 'created', verified_at timestamptz, webhook_event_id text unique, created_at timestamptz not null default now());
create table public.ledger_entries (id uuid primary key default gen_random_uuid(), order_id uuid not null references public.print_orders(id), beneficiary_type text not null check(beneficiary_type in ('retailer','platform')), beneficiary_id uuid, amount_paise integer not null check(amount_paise > 0), entry_type text not null check(entry_type in ('credit','debit','reversal')), idempotency_key text not null unique, created_at timestamptz not null default now());
create table public.printer_jobs (id uuid primary key default gen_random_uuid(), order_id uuid not null references public.print_orders(id), printer_id uuid not null references public.printers(id), status text not null default 'pending' check(status in ('pending','claimed','printing','completed','failed')), attempts integer not null default 0, claimed_at timestamptz, completed_at timestamptz, error_code text, created_at timestamptz not null default now());
create table public.audit_logs (id bigint generated always as identity primary key, actor_id uuid references public.profiles(id), action text not null, entity_type text not null, entity_id uuid, metadata jsonb not null default '{}'::jsonb, created_at timestamptz not null default now());

alter table public.profiles enable row level security;
alter table public.shops enable row level security;
alter table public.printers enable row level security;
alter table public.print_orders enable row level security;
alter table public.order_files enable row level security;
alter table public.payments enable row level security;
alter table public.ledger_entries enable row level security;
alter table public.printer_jobs enable row level security;
alter table public.audit_logs enable row level security;
create policy "profile read own" on public.profiles for select to authenticated using (id = auth.uid());
create policy "active shops readable" on public.shops for select to anon, authenticated using (is_active = true);
-- Intentionally no direct client write policies for orders, payments, ledger or printer jobs. Use trusted server endpoints.
