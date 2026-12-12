-- 1-р алхам: хүснэгт, эрхийн тохиргоо (RLS). Нэг удаа ажиллуулна.

-- Хэрэглэгч бүрийн мэдээлэл: төлсөн эсэх
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  paid boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
drop policy if exists "Own profile" on public.profiles;
create policy "Own profile" on public.profiles
  for select to authenticated using (id = (select auth.uid()));
grant select on public.profiles to authenticated;
-- Хэрэглэгч өөрөө "paid"-ийг өөрчилж чадахгүй: update/insert эрх өгөөгүй.

-- Шинэ хэрэглэгч бүртгүүлэхэд profiles мөр автоматаар үүснэ
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, email) values (new.id, new.email)
  on conflict (id) do nothing;
  return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users for each row execute function public.handle_new_user();

-- Одоогийн хэрэглэгч төлсөн эсэх
create or replace function public.is_paid()
returns boolean language sql stable security definer set search_path = '' as $$
  select coalesce((select paid from public.profiles where id = auth.uid()), false);
$$;

-- Үгсийн хүснэгт
create table if not exists public.words (
  id integer primary key,
  jp text not null,
  kana text not null default '',
  romaji text not null default '',
  mn text not null,
  en text not null default '',
  cat text not null,
  level text not null,
  is_free boolean not null default false
);
alter table public.words enable row level security;
drop policy if exists "Free or paid" on public.words;
create policy "Free or paid" on public.words
  for select to anon, authenticated
  using (is_free or (select public.is_paid()));
grant select on public.words to anon, authenticated;

-- Нийт үгийн тоо (төлөөгүй хүнд "бүх 3176 үг" гэж харуулахад)
create or replace function public.word_count()
returns integer language sql stable security definer set search_path = '' as $$
  select count(*)::int from public.words;
$$;
grant execute on function public.word_count() to anon, authenticated;
