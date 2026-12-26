-- Provider-neutral marketplace settlement records.
-- This migration stores provider references and statuses only; never store raw bank/UPI credentials here.

create table public.payment_provider_accounts (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  provider text not null check (provider in ('cashfree','razorpay')),
  provider_vendor_id text not null,
  onboarding_status text not null default 'pending'
    check (onboarding_status in ('pending','in_review','active','rejected','suspended')),
  settlement_destination_type text
    check (settlement_destination_type in ('bank_account','upi_vpa')),
  display_name text,
  last_verified_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (provider, shop_id),
  unique (provider, provider_vendor_id)
);

create table public.payment_splits (
  id uuid primary key default gen_random_uuid(),
  payment_id uuid not null references public.payments(id) on delete restrict,
  order_id uuid not null references public.print_orders(id) on delete restrict,
  provider text not null check (provider in ('cashfree','razorpay')),
  beneficiary_type text not null check (beneficiary_type in ('retailer','platform')),
  beneficiary_id uuid,
  amount_paise integer not null check (amount_paise > 0),
  provider_transfer_id text,
  status text not null default 'planned'
    check (status in ('planned','created','pending','settled','failed','reversed')),
  idempotency_key text not null unique,
  failure_code text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (provider, provider_transfer_id)
);

create table public.provider_webhook_events (
  id uuid primary key default gen_random_uuid(),
  provider text not null check (provider in ('cashfree','razorpay')),
  provider_event_id text not null,
  event_type text not null,
  payload_sha256 text not null,
  processing_status text not null default 'received'
    check (processing_status in ('received','processed','ignored','failed')),
  received_at timestamptz not null default now(),
  processed_at timestamptz,
  unique (provider, provider_event_id)
);

create index payment_provider_accounts_shop_status_idx
  on public.payment_provider_accounts (shop_id, onboarding_status);
create index payment_splits_order_status_idx
  on public.payment_splits (order_id, status);
create index provider_webhook_events_status_idx
  on public.provider_webhook_events (processing_status, received_at);

alter table public.payment_provider_accounts enable row level security;
alter table public.payment_splits enable row level security;
alter table public.provider_webhook_events enable row level security;

-- No client write/read policies are intentionally added. Trusted server code must
-- enforce shop ownership, provider webhook verification, idempotency and admin access.
