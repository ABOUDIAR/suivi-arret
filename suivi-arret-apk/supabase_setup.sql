-- À exécuter UNE fois dans Supabase : SQL Editor > New query > Run
create table if not exists records  (id text primary key, data jsonb not null default '{}', ts bigint not null default 0, deleted boolean not null default false);
create table if not exists settings (key text primary key, data jsonb not null default '{}', ts bigint not null default 0);
create index if not exists records_ts on records(ts);
alter table records  enable row level security;
alter table settings enable row level security;
create policy "app records"  on records  for all to anon using (true) with check (true);
create policy "app settings" on settings for all to anon using (true) with check (true);
