begin;

create table public.player_answers (
  player_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  scenario_id smallint not null references public.scenarios(id),
  verdict text not null check (verdict in ('phish', 'legit')),
  primary key (player_id, scenario_id)
);

alter table public.player_answers enable row level security;
revoke all on public.player_answers from anon, authenticated;
grant select, insert, delete on public.player_answers to authenticated;

create policy "Players can read their own answers"
  on public.player_answers for select to authenticated using ((select auth.uid()) = player_id);
create policy "Players can record their own answers"
  on public.player_answers for insert to authenticated with check ((select auth.uid()) = player_id);
create policy "Players can clear their own answers"
  on public.player_answers for delete to authenticated using ((select auth.uid()) = player_id);

commit;
