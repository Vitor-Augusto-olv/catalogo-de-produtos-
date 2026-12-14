create table produtos (
  id bigint generated always as identity primary key,
  nome text not null,
  categoria text not null,
  foto_url text,
  variacoes jsonb not null default '[]',  -- [{"tamanho","preco","estoque"}]
  criado_em timestamptz default now()
);
create table admins (user_id uuid primary key references auth.users(id));

create function is_admin() returns boolean language sql security definer set search_path = public
as $$ select exists (select 1 from admins where user_id = auth.uid()) $$;

alter table produtos enable row level security;
alter table admins enable row level security;
create policy "todos leem" on produtos for select using (true);
create policy "admin altera" on produtos for all using (is_admin()) with check (is_admin());

insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true);
create policy "admin fotos" on storage.objects for all
  using (bucket_id = 'fotos' and is_admin()) with check (bucket_id = 'fotos' and is_admin());
