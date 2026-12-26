-- Order lifecycle, public tracking, refund requests, notifications and cleanup metadata.
alter type public.print_order_status add value if not exists 'refund_requested';
alter type public.print_order_status add value if not exists 'refunded';

alter table public.print_orders
  add column if not exists public_token text unique,
  add column if not exists customer_name text,
  add column if not exists customer_phone text,
  add column if not exists customer_note text,
  add column if not exists estimated_ready_at timestamptz,
  add column if not exists completed_at timestamptz,
  add column if not exists cancelled_at timestamptz,
  add column if not exists expires_at timestamptz;

create table if not exists public.shop_qr_codes (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  label text not null default 'Main counter',
  slug text not null unique,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.print_order_events (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.print_orders(id) on delete cascade,
  status public.print_order_status not null,
  message text not null,
  visible_to_customer boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.refund_requests (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.print_orders(id) on delete cascade,
  public_token text not null,
  reason text not null,
  details text,
  status text not null default 'requested'
    check (status in ('requested','under_review','approved','rejected','processed')),
  resolution_note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.notifications (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid references public.shops(id) on delete cascade,
  order_id uuid references public.print_orders(id) on delete cascade,
  recipient_type text not null check (recipient_type in ('retailer','customer','admin')),
  channel text not null check (channel in ('in_app','email','sms','whatsapp')),
  title text not null,
  body text not null,
  status text not null default 'queued'
    check (status in ('queued','sent','failed','read')),
  provider_message_id text,
  created_at timestamptz not null default now(),
  sent_at timestamptz
);

create index if not exists print_orders_shop_created_idx on public.print_orders(shop_id, created_at desc);
create index if not exists print_orders_public_token_idx on public.print_orders(public_token);
create index if not exists print_order_events_order_created_idx on public.print_order_events(order_id, created_at);
create index if not exists refund_requests_order_created_idx on public.refund_requests(order_id, created_at desc);
create index if not exists notifications_shop_created_idx on public.notifications(shop_id, created_at desc);

alter table public.shop_qr_codes enable row level security;
alter table public.print_order_events enable row level security;
alter table public.refund_requests enable row level security;
alter table public.notifications enable row level security;

-- No anonymous table access or client-side writes. Public tracking and order creation
-- must be implemented through rate-limited server endpoints with unguessable tokens.
-- Private bucket is provisioned separately; files are never placed in a public bucket.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('print-order-files', 'print-order-files', false, 20971520,
  array['application/pdf','image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;
