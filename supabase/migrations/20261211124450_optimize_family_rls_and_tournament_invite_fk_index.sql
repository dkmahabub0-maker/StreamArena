-- Keep authorization semantics unchanged while caching auth.uid() per statement.
drop policy if exists "Invite participants can view family invites" on public.family_invites;
create policy "Invite participants can view family invites"
on public.family_invites
for select
to authenticated
using (
  invitee_id = (select auth.uid())
  or inviter_id = (select auth.uid())
  or public.is_family_member(family_id)
);

drop policy if exists "Family members can send family chat" on public.family_messages;
create policy "Family members can send family chat"
on public.family_messages
for insert
to authenticated
with check (
  user_id = (select auth.uid())
  and public.is_family_member(family_id)
);

-- Index the referencing side of the inviter foreign key for delete/update checks.
create index if not exists tournament_invites_inviter_id_idx
on public.tournament_invites (inviter_id);
