-- Remove even the table-level read grant for anonymous users on private user data.
-- RLS already denies anonymous rows; this adds defense in depth against future policy mistakes.
REVOKE SELECT ON TABLE
  public.families,
  public.family_invites,
  public.family_members,
  public.family_messages,
  public.stream_settings,
  public.support_replies,
  public.support_tickets,
  public.tournament_invites,
  public.tournament_registrations
FROM anon;
