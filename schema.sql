create table anggota (id uuid primary key references auth.users on delete cascade);
alter table anggota enable row level security;
create policy lihat_diri on anggota for select using (id = auth.uid());

create table entri (
  id uuid primary key default gen_random_uuid(),
  jenis text not null check (jenis in ('d','p','m')),
  data jsonb not null,
  owner uuid not null default auth.uid() references auth.users,
  created_at timestamptz not null default now()
);
alter table entri enable row level security;
create policy baca on entri for select using (exists (select 1 from anggota where id = auth.uid()));
create policy tambah on entri for insert with check (owner = auth.uid() and exists (select 1 from anggota where id = auth.uid()));
create policy ubah on entri for update using (owner = auth.uid() and exists (select 1 from anggota where id = auth.uid()));
-- Daftarkan anggota: insert into anggota select id from auth.users where email = 'nama@contoh.com';
