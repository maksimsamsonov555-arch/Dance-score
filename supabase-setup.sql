-- Выполнить один раз в Supabase → SQL Editor → New query → Run.
-- Повторный запуск безопасен: политики пересоздаются.

create table if not exists performances (
  id uuid primary key default gen_random_uuid(),
  dog text not null,
  class text not null,
  date date not null,
  scores jsonb not null default '[]',
  created_at timestamptz default now()
);

create table if not exists judges (
  id uuid primary key default gen_random_uuid(),
  name text not null unique
);

alter table performances enable row level security;
alter table judges enable row level security;

drop policy if exists "read performances" on performances;
drop policy if exists "read judges" on judges;
drop policy if exists "write performances" on performances;
drop policy if exists "write judges" on judges;

-- читают все (результаты публичны)
create policy "read performances" on performances for select using (true);
create policy "read judges" on judges for select using (true);

-- пишут все: вход на сайт не нужен.
-- Компромисс: ключ лежит в config.js, поэтому любой, кто откроет исходники страницы,
-- теоретически может писать в базу. Для одного пользователя приемлемо;
-- если понадобится защита — вернуть "to authenticated" и вход по email.
create policy "write performances" on performances for all using (true) with check (true);
create policy "write judges" on judges for all using (true) with check (true);
