-- Mandhatha Agro starter schema. Run in Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.admin_users(user_id uuid primary key references auth.users(id) on delete cascade, created_at timestamptz default now());
create table if not exists public.bookings(
 id uuid primary key default gen_random_uuid(),
 booking_code text unique default ('MA-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,8))),
 farmer_name text not null, phone text not null, village text not null,
 machine_id text not null, machine_name text not null, work_date date not null,
 quantity numeric not null check(quantity>0), unit_rate numeric not null check(unit_rate>=0),
 estimated_total numeric not null check(estimated_total>=0),
 advance_amount numeric not null check(advance_amount>=0),
 balance_amount numeric not null check(balance_amount>=0),
 notes text, status text not null default 'awaiting_payment' check(status in ('awaiting_payment','pending_review','confirmed','in_progress','completed','cancelled')),
 payment_status text not null default 'advance_pending' check(payment_status in ('advance_pending','advance_paid','paid','partially_refunded','refunded')),
 razorpay_order_id text, razorpay_payment_id text, advance_paid_at timestamptz,
 created_at timestamptz default now(), updated_at timestamptz default now()
);
create table if not exists public.payment_events(
 id uuid primary key default gen_random_uuid(), booking_id uuid not null references public.bookings(id),
 provider text not null default 'razorpay', provider_payment_id text unique,
 amount_paise bigint not null, status text not null, event_payload jsonb, created_at timestamptz default now()
);
alter table public.bookings enable row level security;
alter table public.admin_users enable row level security;
alter table public.payment_events enable row level security;
create policy "admin read bookings" on public.bookings for select to authenticated using(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "admin update bookings" on public.bookings for update to authenticated using(exists(select 1 from public.admin_users a where a.user_id=auth.uid())) with check(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "admin read allowlist" on public.admin_users for select to authenticated using(user_id=auth.uid());
create policy "admin read payment events" on public.payment_events for select to authenticated using(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
revoke all on public.payment_events from anon,authenticated;
grant select on public.payment_events to authenticated;
grant select,update on public.bookings to authenticated;
grant select on public.admin_users to authenticated;
-- After creating owner in Supabase Auth, add their UID using SQL:
-- insert into public.admin_users(user_id) values ('OWNER-AUTH-USER-UUID');
