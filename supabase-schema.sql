-- Ranking de Volei de Areia - schema inicial
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  nome text,
  role text not null default 'organizador',
  created_at timestamptz default now()
);

create table if not exists public.jogadores (
  id uuid primary key default gen_random_uuid(),
  nome text not null,
  apelido text,
  whatsapp text,
  nivel text,
  ativo boolean default true,
  created_at timestamptz default now()
);

create table if not exists public.etapas (
  id uuid primary key default gen_random_uuid(),
  data date not null,
  titulo text,
  vagas int default 16,
  valor numeric(10,2) default 0,
  status text default 'aberta',
  created_at timestamptz default now()
);

create table if not exists public.inscricoes (
  id uuid primary key default gen_random_uuid(),
  etapa_id uuid references public.etapas(id) on delete cascade,
  jogador_id uuid references public.jogadores(id) on delete cascade,
  status text default 'pendente',
  pago boolean default false,
  created_at timestamptz default now(),
  unique(etapa_id, jogador_id)
);

create table if not exists public.jogos (
  id uuid primary key default gen_random_uuid(),
  etapa_id uuid references public.etapas(id) on delete cascade,
  jogador1_id uuid references public.jogadores(id),
  jogador2_id uuid references public.jogadores(id),
  adversario1_id uuid references public.jogadores(id),
  adversario2_id uuid references public.jogadores(id),
  pontos_dupla int,
  pontos_adversario int,
  created_at timestamptz default now()
);

create table if not exists public.premios (
  id uuid primary key default gen_random_uuid(),
  mes text not null,
  posicao int not null,
  descricao text,
  jogador_id uuid references public.jogadores(id),
  created_at timestamptz default now()
);

alter table public.profiles enable row level security;
alter table public.jogadores enable row level security;
alter table public.etapas enable row level security;
alter table public.inscricoes enable row level security;
alter table public.jogos enable row level security;
alter table public.premios enable row level security;

-- Leitura publica do ranking (sem whatsapp: controlado no front/consultas)
create policy "leitura publica jogadores" on public.jogadores for select using (true);
create policy "leitura publica etapas" on public.etapas for select using (true);
create policy "leitura publica jogos" on public.jogos for select using (true);
create policy "leitura publica premios" on public.premios for select using (true);
create policy "leitura publica inscricoes" on public.inscricoes for select using (true);

-- Escrita somente usuario logado (organizador)
create policy "organizador jogadores" on public.jogadores for all to authenticated using (true) with check (true);
create policy "organizador etapas" on public.etapas for all to authenticated using (true) with check (true);
create policy "organizador jogos" on public.jogos for all to authenticated using (true) with check (true);
create policy "organizador premios" on public.premios for all to authenticated using (true) with check (true);
create policy "organizador inscricoes" on public.inscricoes for all to authenticated using (true) with check (true);
create policy "perfil proprio" on public.profiles for all to authenticated using (auth.uid() = id) with check (auth.uid() = id);

-- Pre-inscricao publica (jogador se inscreve sem login, fica pendente)
create policy "pre inscricao publica" on public.inscricoes for insert with check (status = 'pendente');
