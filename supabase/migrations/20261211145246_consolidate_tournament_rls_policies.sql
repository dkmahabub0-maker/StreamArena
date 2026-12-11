-- Consolidate overlapping permissive policies without changing intended access.
-- This keeps public tournament discovery and admin/owner access while avoiding
-- repeated evaluation of several permissive policies for the same action.

drop policy if exists "Admins view all demo hosting payments" on public.tournament_demo_payments;
drop policy if exists "Organizers view own demo hosting payments" on public.tournament_demo_payments;
create policy "Admins and organizers view demo hosting payments"
on public.tournament_demo_payments
for select to authenticated
using (
  organizer_id = (select auth.uid())
  or (select auth.jwt()) -> 'app_metadata' ->> 'role' = 'admin'
);

drop policy if exists "Admins view all tournament registrations" on public.tournament_registrations;
drop policy if exists "Users can view own registrations" on public.tournament_registrations;
create policy "Admins and users view tournament registrations"
on public.tournament_registrations
for select to authenticated
using (
  user_id = (select auth.uid())
  or (select auth.jwt()) -> 'app_metadata' ->> 'role' = 'admin'
);

drop policy if exists "Admins manage tournaments" on public.tournaments;
drop policy if exists "Users create own free tournaments" on public.tournaments;
drop policy if exists "Users create own hosted demo tournaments" on public.tournaments;
drop policy if exists "Organizers view own tournaments" on public.tournaments;
drop policy if exists "Tournaments are viewable" on public.tournaments;
drop policy if exists "Organizers update own free tournaments" on public.tournaments;

create policy "Tournaments are publicly viewable"
on public.tournaments
for select to public
using (true);

create policy "Admins and organizers create eligible tournaments"
on public.tournaments
for insert to authenticated
with check (
  (select auth.jwt()) -> 'app_metadata' ->> 'role' = 'admin'
  or (
    organizer_id = (select auth.uid())
    and (
      (
        entry_type = 'free'
        and coalesce(entry_fee, 0) = 0
        and hosting_payment_status = 'not_required'
      )
      or
      (
        entry_type = 'paid'
        and coalesce(entry_fee, 0) = 0
        and hosting_payment_status = 'pending'
        and hosting_fee_amount in (10, 25, 50)
      )
    )
  )
);

create policy "Admins and organizers update eligible tournaments"
on public.tournaments
for update to authenticated
using (
  (select auth.jwt()) -> 'app_metadata' ->> 'role' = 'admin'
  or (
    organizer_id = (select auth.uid())
    and entry_type = 'free'
    and hosting_payment_status = 'not_required'
  )
)
with check (
  (select auth.jwt()) -> 'app_metadata' ->> 'role' = 'admin'
  or (
    organizer_id = (select auth.uid())
    and entry_type = 'free'
    and hosting_payment_status = 'not_required'
    and coalesce(entry_fee, 0) = 0
  )
);

create policy "Admins delete tournaments"
on public.tournaments
for delete to authenticated
using ((select auth.jwt()) -> 'app_metadata' ->> 'role' = 'admin');
