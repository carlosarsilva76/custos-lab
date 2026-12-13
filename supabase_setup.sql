-- Custos laboratoriais — tabelas, RLS e preços iniciais (faturas 2026)
-- Correr uma vez no SQL Editor do Supabase.

create table if not exists public.lab_precos (
  id            text primary key,
  nome          text not null,
  valor         numeric(10,2) not null default 0,
  iva           smallint not null check (iva in (0,6,13,23)),
  grupo         text not null,
  ordem         int not null default 0,
  atualizado_em timestamptz not null default now(),
  atualizado_por text
);

create table if not exists public.lab_precos_hist (
  id            bigserial primary key,
  preco_id      text not null references public.lab_precos(id) on delete cascade,
  valor_antigo  numeric(10,2),
  valor_novo    numeric(10,2) not null,
  alterado_em   timestamptz not null default now(),
  alterado_por  text
);

alter table public.lab_precos      enable row level security;
alter table public.lab_precos_hist enable row level security;

drop policy if exists "lab_precos auth select" on public.lab_precos;
drop policy if exists "lab_precos auth update" on public.lab_precos;
drop policy if exists "lab_precos auth insert" on public.lab_precos;
drop policy if exists "lab_precos_hist auth select" on public.lab_precos_hist;
drop policy if exists "lab_precos_hist auth insert" on public.lab_precos_hist;

create policy "lab_precos auth select" on public.lab_precos for select to authenticated using (true);
create policy "lab_precos auth update" on public.lab_precos for update to authenticated using (true) with check (true);
create policy "lab_precos auth insert" on public.lab_precos for insert to authenticated with check (true);
create policy "lab_precos_hist auth select" on public.lab_precos_hist for select to authenticated using (true);
create policy "lab_precos_hist auth insert" on public.lab_precos_hist for insert to authenticated with check (true);

insert into public.lab_precos (id, nome, valor, iva, grupo, ordem) values
  ('ocor','Coroa fresada Oraltek',                 35.00, 6,'Laboratórios', 1),
  ('acor','Coroa fresada Aesthetic Rehab',         38.00, 6,'Laboratórios', 2),
  ('oacr','Acrílico 10 dentes Oraltek (arcada)',   85.00, 6,'Laboratórios', 3),
  ('ocar','Carga imediata Oraltek (arcada)',      195.00, 6,'Laboratórios', 4),
  ('oara','Reforço de arame Oraltek',              21.00, 6,'Laboratórios', 5),
  ('ohib','Híbrida barra CAD CAM Oraltek',        750.00, 6,'Laboratórios', 6),
  ('ahib','Híbrida Aesthetic Rehab',                0.00, 6,'Laboratórios', 7),
  ('jhib','Híbrida Jocridente',                     0.00, 6,'Laboratórios', 8),
  ('mua', 'MU angulado 17°/30°',                   42.00, 6,'Peças IPD',    9),
  ('mur', 'MU reto',                               20.00, 6,'Peças IPD',   10),
  ('par', 'Parafuso protético TiN',                 5.50, 6,'Peças IPD',   11),
  ('int', 'Interface rotativa 4,8',                15.00, 6,'Peças IPD',   12),
  ('ppr', 'Pilar provisório rotativo MU',          10.00, 6,'Peças IPD',   13),
  ('ana', 'Análogo digital 4,8',                    9.00,23,'Peças IPD',   14),
  ('pla', 'Parafuso de laboratório',                1.50,23,'Peças IPD',   15)
on conflict (id) do nothing;
