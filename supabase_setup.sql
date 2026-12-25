-- Starter schema for Supabase. Review and configure RLS before production.
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null check (category in ('facebook','tute','video','youtube')),
  image_url text not null,
  created_at timestamptz not null default now(),
  is_published boolean not null default true
);

alter table public.projects enable row level security;

-- Public visitors can view published work.
create policy "Public can view published projects"
on public.projects for select
using (is_published = true);

-- Add admin-only insert/update/delete policies after configuring Supabase Auth
-- and assigning an admin role. Do not enable unrestricted public writes.
