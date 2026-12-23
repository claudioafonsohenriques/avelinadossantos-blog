-- Avelina dos Santos blog foundation
create schema if not exists private;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  bio text,
  avatar_path text,
  website text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  description text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint categories_slug_format check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);

create table public.tags (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  created_at timestamptz not null default now(),
  constraint tags_slug_format check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);

create table public.posts (
  id uuid primary key default gen_random_uuid(),
  author_id uuid references public.profiles(id) on delete set null,
  category_id uuid references public.categories(id) on delete set null,
  title text not null,
  slug text not null unique,
  excerpt text,
  content text not null default '',
  cover_image_path text,
  status text not null default 'draft',
  published_at timestamptz,
  seo_title text,
  seo_description text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint posts_status_check check (status in ('draft', 'published', 'archived')),
  constraint posts_slug_format check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  constraint posts_published_at_check check (status <> 'published' or published_at is not null)
);

create table public.post_tags (
  post_id uuid not null references public.posts(id) on delete cascade,
  tag_id uuid not null references public.tags(id) on delete cascade,
  primary key (post_id, tag_id)
);

create index posts_status_published_idx on public.posts(status, published_at desc);
create index posts_author_idx on public.posts(author_id);
create index posts_category_idx on public.posts(category_id);
create index post_tags_tag_idx on public.post_tags(tag_id);

create or replace function private.handle_new_user()
returns trigger language plpgsql security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, nullif(new.raw_user_meta_data ->> 'display_name', ''))
  on conflict (id) do nothing;
  return new;
end;
$$;
revoke all on function private.handle_new_user() from public, anon, authenticated;

create trigger on_auth_user_created after insert on auth.users
for each row execute function private.handle_new_user();

create or replace function private.set_updated_at()
returns trigger language plpgsql set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;
revoke all on function private.set_updated_at() from public, anon, authenticated;

create trigger profiles_updated_at before update on public.profiles
for each row execute function private.set_updated_at();
create trigger categories_updated_at before update on public.categories
for each row execute function private.set_updated_at();
create trigger posts_updated_at before update on public.posts
for each row execute function private.set_updated_at();

alter table public.profiles enable row level security;
alter table public.categories enable row level security;
alter table public.tags enable row level security;
alter table public.posts enable row level security;
alter table public.post_tags enable row level security;

create policy "Public profiles readable" on public.profiles for select to anon, authenticated using (true);
create policy "Public categories readable" on public.categories for select to anon, authenticated using (true);
create policy "Public tags readable" on public.tags for select to anon, authenticated using (true);

create policy "Users update own profile" on public.profiles for update to authenticated
using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

create policy "Published posts readable" on public.posts for select to anon, authenticated
using (status = 'published' or (select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Editors create posts" on public.posts for insert to authenticated
with check ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Editors update posts" on public.posts for update to authenticated
using ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'))
with check ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Editors delete posts" on public.posts for delete to authenticated
using ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Editors manage categories" on public.categories for all to authenticated
using ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'))
with check ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Editors manage tags" on public.tags for all to authenticated
using ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'))
with check ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Published post tags readable" on public.post_tags for select to anon, authenticated
using (exists (
  select 1 from public.posts p
  where p.id = post_tags.post_id
    and (p.status = 'published' or (select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'))
));

create policy "Editors manage post tags" on public.post_tags for all to authenticated
using ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'))
with check ((select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

grant select on public.profiles, public.categories, public.tags, public.posts, public.post_tags to anon;
grant select, insert, update, delete on public.profiles, public.categories, public.tags, public.posts, public.post_tags to authenticated;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('blog-media', 'blog-media', true, 8388608, array['image/jpeg', 'image/png', 'image/webp', 'image/avif'])
on conflict (id) do nothing;

create policy "Editors upload blog media" on storage.objects for insert to authenticated
with check (bucket_id = 'blog-media' and (select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Editors update blog media" on storage.objects for update to authenticated
using (bucket_id = 'blog-media' and (select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'))
with check (bucket_id = 'blog-media' and (select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));

create policy "Editors delete blog media" on storage.objects for delete to authenticated
using (bucket_id = 'blog-media' and (select auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'editor'));
