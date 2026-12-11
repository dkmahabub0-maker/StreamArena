-- Keep admin authorization based on trusted app_metadata while evaluating the JWT once per statement.
drop policy if exists "Admins view all demo hosting payments" on public.tournament_demo_payments;
create policy "Admins view all demo hosting payments"
on public.tournament_demo_payments
for select
to authenticated
using (
  ((select auth.jwt()) -> 'app_metadata' ->> 'role') = 'admin'
);

drop policy if exists "Admins view all tournament registrations" on public.tournament_registrations;
create policy "Admins view all tournament registrations"
on public.tournament_registrations
for select
to authenticated
using (
  ((select auth.jwt()) -> 'app_metadata' ->> 'role') = 'admin'
);

drop policy if exists "Admins manage tournaments" on public.tournaments;
create policy "Admins manage tournaments"
on public.tournaments
for all
to authenticated
using (
  ((select auth.jwt()) -> 'app_metadata' ->> 'role') = 'admin'
)
with check (
  ((select auth.jwt()) -> 'app_metadata' ->> 'role') = 'admin'
);
