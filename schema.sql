create table public.kopi (
id bigint generated always as identity primary key,
nama text not null,
asal
_
daerah text not null,
harga integer not null check (harga >= 0),
created
_
at timestamptz not null default now()
);
alter table public.kopi enable row level security;
-- KHUSUS LATIHAN: semua orang boleh membaca dan menulis
create policy "latihan baca" on public.kopi for select to anon using
(true);
create policy "latihan tambah" on public.kopi for insert to anon with check
(true);
create policy "latihan ubah" on public.kopi for update to anon using (true)
with check (true);
create policy "latihan hapus" on public.kopi for delete to anon using
(true);
grant select, insert, update, delete on public.kopi to anon;
insert into public.kopi (nama, asal_daerah, harga) values
('Arabika Gayo'
,
'Aceh Tengah'
, 85000),
('Kopi Ulee Kareng'
,
'Banda Aceh'
, 45000),
('Kopi Sanger'
,
'Banda Aceh'
, 25000);