-- Don Salvatore · Tabla de pedidos + seguridad (RLS)
-- Ejecutar en Supabase → SQL Editor. Es idempotente: se puede correr más de una vez.
-- ATENCIÓN: borra las políticas RLS existentes de ds_pedidos y deja solo las de abajo.

create table if not exists public.ds_pedidos (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now()
);
alter table public.ds_pedidos
  add column if not exists estado text not null default 'nuevo',
  add column if not exists nombre text not null default 'Sin nombre',
  add column if not exists telefono text,
  add column if not exists entrega text,
  add column if not exists direccion text,
  add column if not exists ubicacion text,
  add column if not exists para_cuando timestamptz,
  add column if not exists para_txt text,
  add column if not exists pago text,
  add column if not exists obs text,
  add column if not exists items jsonb not null default '[]'::jsonb,
  add column if not exists cantidad integer not null default 0,
  add column if not exists total integer not null default 0,
  add column if not exists avisos jsonb;
alter table public.ds_pedidos alter column estado set default 'nuevo';
alter table public.ds_pedidos alter column created_at set default now();
update public.ds_pedidos set estado='nuevo' where estado is null;
create index if not exists ds_pedidos_created_idx on public.ds_pedidos (created_at desc);

alter table public.ds_pedidos enable row level security;
do $$ declare r record; begin
  for r in select policyname from pg_policies where schemaname='public' and tablename='ds_pedidos' loop
    execute format('drop policy %I on public.ds_pedidos', r.policyname);
  end loop;
end $$;

revoke all on public.ds_pedidos from anon, authenticated;
grant insert on public.ds_pedidos to anon;                       -- la web pública solo puede CREAR pedidos
grant select on public.ds_pedidos to authenticated;
grant update (estado, avisos) on public.ds_pedidos to authenticated;

create policy "publico_crea_pedidos" on public.ds_pedidos for insert to anon
with check (
  estado = 'nuevo' and avisos is null
  and char_length(nombre) between 1 and 120
  and cantidad between 1 and 1000 and total between 0 and 5000000
  and jsonb_typeof(items) = 'array'
  and (telefono  is null or char_length(telefono)  <= 40)
  and (direccion is null or char_length(direccion) <= 300)
  and (ubicacion is null or char_length(ubicacion) <= 200)
  and (obs       is null or char_length(obs)       <= 500)
  and (para_txt  is null or char_length(para_txt)  <= 120)
);
create policy "admin_lee_pedidos" on public.ds_pedidos for select to authenticated
  using ((auth.jwt() ->> 'email') = 'donsalvatore.trattoria@gmail.com');
create policy "admin_actualiza_pedidos" on public.ds_pedidos for update to authenticated
  using ((auth.jwt() ->> 'email') = 'donsalvatore.trattoria@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'donsalvatore.trattoria@gmail.com');

-- Realtime para el aviso de pedidos nuevos
do $$ begin alter publication supabase_realtime add table public.ds_pedidos;
exception when duplicate_object then null; end $$;

-- Diagnóstico (opcional):
-- select count(*), max(created_at) from public.ds_pedidos;
-- select policyname, cmd, roles from pg_policies where tablename='ds_pedidos';
