-- Apply only to a separate game project. Enable anonymous sign-ins in Auth settings.
-- Scores are player-owned; client-reported times are NOT cheat-proof.
create table public.lorong_scores (
  id bigint generated always as identity primary key,
  player_id uuid not null references auth.users(id) on delete cascade,
  seconds integer not null check (seconds between 1 and 7200),
  created_at timestamptz not null default now()
);
alter table public.lorong_scores enable row level security;
revoke all on public.lorong_scores from anon, authenticated;
grant select, insert on public.lorong_scores to authenticated;
grant usage on sequence public.lorong_scores_id_seq to authenticated;
create policy "own score read" on public.lorong_scores for select to authenticated using ((select auth.uid()) = player_id);
create policy "own score insert" on public.lorong_scores for insert to authenticated with check ((select auth.uid()) = player_id);
