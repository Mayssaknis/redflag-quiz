-- ============================================================
--  Quiz « Red flag ou green flag » — schéma Supabase
--  À coller dans Supabase → SQL Editor → New query → Run
--
--  AVANT DE LANCER :
--  1. Remplace TON-EMAIL-ADMIN@EXEMPLE.COM par l'email du
--     compte admin que tu créeras dans Authentication → Users.
--  2. Crée ensuite ce compte (voir SUPABASE.md).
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

-- Les joueurs (non connectés) peuvent seulement ajouter un résultat
create policy players_insert on public.players
  for insert to anon, authenticated with check (true);

-- Seul l'email admin peut lire la liste
create policy players_read on public.players
  for select to authenticated
  using (lower(auth.jwt()->>'email') = lower('TON-EMAIL-ADMIN@EXEMPLE.COM'));

-- Seul l'email admin peut supprimer un résultat
create policy players_delete on public.players
  for delete to authenticated
  using (lower(auth.jwt()->>'email') = lower('TON-EMAIL-ADMIN@EXEMPLE.COM'));

-- Nettoyage de l'ancien système par clé (si déjà exécuté)
drop function if exists public.admin_list(text);
drop function if exists public.admin_delete(text, uuid);
drop table if exists public.app_secrets;
