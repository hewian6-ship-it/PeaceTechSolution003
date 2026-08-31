create extension if not exists pgcrypto;

create table if not exists public.company_settings (
  id uuid primary key default gen_random_uuid(),
  company_name text not null default 'Peace Tech Solution',
  logo_url text,
  address text,
  phone text,
  tin_number text,
  receipt_footer text default 'Thank you for your business.',
  updated_at timestamptz not null default now()
);
insert into public.company_settings (company_name) select 'Peace Tech Solution' where not exists (select 1 from public.company_settings);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  sku text not null unique,
  name text not null,
  price numeric(12,2) not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  order_no text not null unique,
  status text not null default 'completed' check (status in ('completed','cancelled','draft')),
  customer_name text,
  subtotal numeric(12,2) not null default 0,
  tax numeric(12,2) not null default 0,
  total numeric(12,2) not null default 0,
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  product_id uuid references public.products(id),
  product_name text not null,
  sku text not null,
  qty numeric(12,2) not null default 1,
  unit_price numeric(12,2) not null default 0,
  line_total numeric(12,2) not null default 0
);

alter table public.company_settings enable row level security;
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;

drop policy if exists company_auth on public.company_settings;
create policy company_auth on public.company_settings for all to authenticated using (true) with check (true);
drop policy if exists products_auth on public.products;
create policy products_auth on public.products for all to authenticated using (true) with check (true);
drop policy if exists orders_auth on public.orders;
create policy orders_auth on public.orders for all to authenticated using (true) with check (true);
drop policy if exists items_auth on public.order_items;
create policy items_auth on public.order_items for all to authenticated using (true) with check (true);

insert into storage.buckets (id,name,public) values ('company-assets','company-assets',true) on conflict (id) do update set public=true;
drop policy if exists company_assets_auth on storage.objects;
create policy company_assets_auth on storage.objects for all to authenticated using (bucket_id='company-assets') with check (bucket_id='company-assets');

create index if not exists orders_created_at_idx on public.orders(created_at desc);
create index if not exists order_items_order_id_idx on public.order_items(order_id);
