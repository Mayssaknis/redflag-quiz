-- ============================================================
--  Quiz « Red flag ou green flag » — schéma Supabase
--  À coller dans Supabase → SQL Editor → New query → Run
--
--  AVANT DE LANCER : remplace la clé ci-dessous par une longue
--  phrase secrète de ton choix (30 caractères ou plus).
--  Exemple : 'quiz-mayssa-2026-8f3k2m9x7p4q1z6v'
-- ============================================================

create extension if not exists pgcrypto;

-- Les résultats envoyés par les joueurs
create table if not exists public.players (
  id         uuid primary key default gen_random_uuid(),
  name       text not null check (char_length(btrim(name)) between 1 and 30),
  answers    text not null check (answers ~ '^[0-3]{12}$'),
  created_at timestamptz not null default now()
);

-- Personne ne peut lire la table directement
alter table public.players enable row level security;

-- Seul l'ajout est autorisé (les joueurs), pas la lecture
create policy "players_insert" on public.players
  for insert to anon, authenticated with check (true);

-- La clé secrète qui protège la liste (invisible pour les visiteurs)
create table if not exists public.app_secrets (
  id          int primary key default 1,
  results_key text not null
);

alter table public.app_secrets enable row level security;

insert into public.app_secrets (id, results_key)
values (1, 'CHANGE-MOI-CLE-LONGUE-ALEATOIRE')
on conflict (id) do update set results_key = excluded.results_key;

-- Lecture de la liste (seulement avec la bonne clé)
create or replace function public.admin_list(p_key text)
returns table (id uuid, name text, answers text, created_at timestamptz)
language sql
security definer
set search_path = public
as $$
  select p.id, p.name, p.answers, p.created_at
  from public.players p
  where exists (
    select 1 from public.app_secrets s
    where s.id = 1 and s.results_key = p_key
  )
  order by p.created_at desc;
$$;

-- Suppression d'un résultat (seulement avec la bonne clé)
create or replace function public.admin_delete(p_key text, p_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if exists (
    select 1 from public.app_secrets s
    where s.id = 1 and s.results_key = p_key
  ) then
    delete from public.players where id = p_id;
  end if;
end;
$$;

grant execute on function public.admin_list(text) to anon, authenticated;
grant execute on function public.admin_delete(text, uuid) to anon, authenticated;
