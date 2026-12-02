-- ============================================================
--  Quiz « Red flag ou green flag » — schéma Supabase
--  À coller dans Supabase → SQL Editor → New query → Run
--
--  Mode admin direct : la liste est lisible avec la clé anon.
--  Toute personne qui connaît /#admin peut voir et supprimer
--  les résultats. Ne pas stocker de données sensibles ici.
-- ============================================================

create extension if not exists pgcrypto;

-- Les résultats envoyés par les joueurs
create table if not exists public.players (
  id         uuid primary key default gen_random_uuid(),
  name       text not null check (char_length(btrim(name)) between 1 and 30),
  answers    text not null check (answers ~ '^[0-3]{12}$'),
  created_at timestamptz not null default now()
);

alter table public.players enable row level security;

drop policy if exists players_insert on public.players;
drop policy if exists players_read on public.players;
drop policy if exists players_delete on public.players;

-- Les joueurs peuvent ajouter un résultat
create policy players_insert on public.players
  for insert to anon, authenticated with check (true);

-- Accès direct : lecture sans connexion (via la clé anon publique)
create policy players_read on public.players
  for select to anon, authenticated using (true);

-- Accès direct : suppression sans connexion
create policy players_delete on public.players
  for delete to anon, authenticated using (true);

-- Nettoyage de l'ancien système par clé / email
drop function if exists public.admin_list(text);
drop function if exists public.admin_delete(text, uuid);
drop table if exists public.app_secrets;
