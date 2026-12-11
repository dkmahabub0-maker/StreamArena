-- Remove unused anonymous write grants. Public reads remain governed by existing SELECT policies.
revoke insert, update, delete, truncate, references, trigger
on all tables in schema public
from anon;

-- Organizers may only cancel their own pending invitations; they cannot rewrite
-- invitation identity, tournament ownership, or creation metadata.
revoke update on table public.tournament_invites from authenticated;
grant update (status, responded_at)
on table public.tournament_invites
to authenticated;

-- Keep temporary schemas explicitly last in privileged function search paths.
alter function public.complete_tournament_demo_hosting(uuid, integer)
set search_path = pg_catalog, public, auth, pg_temp;

alter function public.respond_tournament_invite(uuid, boolean)
set search_path = pg_catalog, public, auth, pg_temp;
