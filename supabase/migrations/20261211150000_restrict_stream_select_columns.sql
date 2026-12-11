-- Expose only fields required by the public live-stream directory and token verifier.
-- The legacy stream_url column is not used by the app and must not be readable by clients.
REVOKE SELECT ON TABLE public.streams FROM anon, authenticated;
GRANT SELECT (
  id,
  user_id,
  title,
  caption,
  thumbnail_url,
  tournament_id,
  created_at,
  last_heartbeat_at,
  is_live
) ON TABLE public.streams TO anon, authenticated;
