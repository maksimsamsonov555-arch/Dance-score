-- Выполнить один раз в Supabase → SQL Editor → New query → Run.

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

-- читают все (результаты публичны)
create policy "read performances" on performances for select using (true);
create policy "read judges" on judges for select using (true);

-- пишет только вошедший пользователь (редактор создаётся в Authentication → Users)
-- ВАЖНО: в дашборде выключи Authentication → Sign In / Providers → "Allow new users to sign up",
-- иначе любой может зарегистрироваться и получить право записи.
create policy "write performances" on performances for all to authenticated using (true) with check (true);
create policy "write judges" on judges for all to authenticated using (true) with check (true);
