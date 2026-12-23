create table if not exists public.site_texts (
  text_key text primary key,
  value text not null,
  original_value text not null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users(id) on delete set null
);

alter table public.site_texts enable row level security;

grant select on public.site_texts to anon, authenticated;
grant insert, update, delete on public.site_texts to authenticated;

create policy "Public can read site text overrides"
  on public.site_texts for select to anon, authenticated
  using (true);

create policy "Admins can insert site text overrides"
  on public.site_texts for insert to authenticated
  with check (
    (select auth.jwt()->'app_metadata'->>'role') = 'admin'
    and (updated_by is null or updated_by = (select auth.uid()))
  );

create policy "Admins can update site text overrides"
  on public.site_texts for update to authenticated
  using ((select auth.jwt()->'app_metadata'->>'role') = 'admin')
  with check (
    (select auth.jwt()->'app_metadata'->>'role') = 'admin'
    and (updated_by is null or updated_by = (select auth.uid()))
  );

create policy "Admins can delete site text overrides"
  on public.site_texts for delete to authenticated
  using ((select auth.jwt()->'app_metadata'->>'role') = 'admin');
