-- Аккаунтын синк: хэрэглэгч бүрийн явц, шалгалтын дүн, өөрийн нэмсэн үгс.
-- SQL Editor дээр нэг удаа ажиллуулна. Дахин ажиллуулсан ч зүгээр.
-- (1-setup.sql, 2-words.sql хэрэггүй: бүх үг сайт дотроо байгаа.)

create table if not exists public.progress (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Хэт том өгөгдөл хадгалуулахгүй (≈1 MB хүртэл)
alter table public.progress drop constraint if exists progress_size;
alter table public.progress add constraint progress_size check (pg_column_size(data) < 1000000);

-- Хадгалах бүрт хугацааг шинэчилнэ (өөр төхөөрөмж дээр өөрчлөгдсөнийг мэдэхэд хэрэгтэй)
create or replace function public.progress_touch()
returns trigger language plpgsql set search_path = '' as $$
begin
  new.updated_at := clock_timestamp();
  return new;
end; $$;
drop trigger if exists progress_touch on public.progress;
create trigger progress_touch before insert or update on public.progress
  for each row execute function public.progress_touch();

-- Хэрэглэгч зөвхөн өөрийнхөө мөрийг харж, засна
alter table public.progress enable row level security;
drop policy if exists "Own progress select" on public.progress;
drop policy if exists "Own progress insert" on public.progress;
drop policy if exists "Own progress update" on public.progress;
drop policy if exists "Own progress delete" on public.progress;
create policy "Own progress select" on public.progress
  for select to authenticated using (user_id = (select auth.uid()));
create policy "Own progress insert" on public.progress
  for insert to authenticated with check (user_id = (select auth.uid()));
create policy "Own progress update" on public.progress
  for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "Own progress delete" on public.progress
  for delete to authenticated using (user_id = (select auth.uid()));

revoke all on public.progress from anon;
grant select, insert, update, delete on public.progress to authenticated;
