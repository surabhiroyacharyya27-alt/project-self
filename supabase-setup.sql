create table if not exists public.project_self (
 user_id uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null default '{}'::jsonb
);
alter table public.project_self enable row level security;
revoke all on public.project_self from anon;
grant select, insert, update on public.project_self to authenticated;
create policy "Read own tracker" on public.project_self for select to authenticated using ((select auth.uid()) = user_id);
create policy "Insert own tracker" on public.project_self for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Update own tracker" on public.project_self for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
