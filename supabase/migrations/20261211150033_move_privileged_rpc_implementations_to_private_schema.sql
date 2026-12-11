-- Move privileged implementations out of the exposed PostgREST schema.
-- Keep public SECURITY INVOKER wrappers so existing supabase.rpc() calls work.
CREATE SCHEMA IF NOT EXISTS private AUTHORIZATION postgres;
REVOKE ALL ON SCHEMA private FROM PUBLIC, anon, authenticated;
GRANT USAGE ON SCHEMA private TO authenticated;

ALTER FUNCTION public.complete_tournament_demo_hosting(uuid, integer) SET SCHEMA private;
ALTER FUNCTION public.create_family(text) SET SCHEMA private;
ALTER FUNCTION public.delete_family(uuid) SET SCHEMA private;
ALTER FUNCTION public.invite_family_member(uuid, text) SET SCHEMA private;
ALTER FUNCTION public.is_family_member(uuid) SET SCHEMA private;
ALTER FUNCTION public.leave_family(uuid) SET SCHEMA private;
ALTER FUNCTION public.remove_family_member(uuid, uuid) SET SCHEMA private;
ALTER FUNCTION public.respond_family_invite(uuid, boolean) SET SCHEMA private;
ALTER FUNCTION public.respond_tournament_invite(uuid, boolean) SET SCHEMA private;
ALTER FUNCTION public.set_family_member_role(uuid, uuid, text) SET SCHEMA private;

REVOKE ALL ON FUNCTION private.complete_tournament_demo_hosting(uuid, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.create_family(text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.delete_family(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.invite_family_member(uuid, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.is_family_member(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.leave_family(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.remove_family_member(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.respond_family_invite(uuid, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.respond_tournament_invite(uuid, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION private.set_family_member_role(uuid, uuid, text) FROM PUBLIC, anon;

GRANT EXECUTE ON FUNCTION private.complete_tournament_demo_hosting(uuid, integer) TO authenticated;
GRANT EXECUTE ON FUNCTION private.create_family(text) TO authenticated;
GRANT EXECUTE ON FUNCTION private.delete_family(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION private.invite_family_member(uuid, text) TO authenticated;
GRANT EXECUTE ON FUNCTION private.is_family_member(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION private.leave_family(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION private.remove_family_member(uuid, uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION private.respond_family_invite(uuid, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION private.respond_tournament_invite(uuid, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION private.set_family_member_role(uuid, uuid, text) TO authenticated;

CREATE FUNCTION public.complete_tournament_demo_hosting(p_tournament_id uuid, p_demo_points integer)
RETURNS jsonb LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.complete_tournament_demo_hosting(p_tournament_id, p_demo_points); $$;
CREATE FUNCTION public.create_family(p_name text)
RETURNS uuid LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.create_family(p_name); $$;
CREATE FUNCTION public.delete_family(p_family_id uuid)
RETURNS boolean LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.delete_family(p_family_id); $$;
CREATE FUNCTION public.invite_family_member(p_family_id uuid, p_username text)
RETURNS uuid LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.invite_family_member(p_family_id, p_username); $$;
CREATE FUNCTION public.is_family_member(p_family_id uuid)
RETURNS boolean LANGUAGE sql STABLE SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.is_family_member(p_family_id); $$;
CREATE FUNCTION public.leave_family(p_family_id uuid)
RETURNS boolean LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.leave_family(p_family_id); $$;
CREATE FUNCTION public.remove_family_member(p_family_id uuid, p_user_id uuid)
RETURNS boolean LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.remove_family_member(p_family_id, p_user_id); $$;
CREATE FUNCTION public.respond_family_invite(p_invite_id uuid, p_accept boolean)
RETURNS boolean LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.respond_family_invite(p_invite_id, p_accept); $$;
CREATE FUNCTION public.respond_tournament_invite(p_invite_id uuid, p_accept boolean)
RETURNS jsonb LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.respond_tournament_invite(p_invite_id, p_accept); $$;
CREATE FUNCTION public.set_family_member_role(p_family_id uuid, p_user_id uuid, p_role text)
RETURNS boolean LANGUAGE sql SECURITY INVOKER
SET search_path TO pg_catalog, private, public, auth, pg_temp
AS $$ SELECT private.set_family_member_role(p_family_id, p_user_id, p_role); $$;

REVOKE ALL ON FUNCTION public.complete_tournament_demo_hosting(uuid, integer) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.create_family(text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.delete_family(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.invite_family_member(uuid, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.is_family_member(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.leave_family(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.remove_family_member(uuid, uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.respond_family_invite(uuid, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.respond_tournament_invite(uuid, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.set_family_member_role(uuid, uuid, text) FROM PUBLIC, anon;

GRANT EXECUTE ON FUNCTION public.complete_tournament_demo_hosting(uuid, integer) TO authenticated;
GRANT EXECUTE ON FUNCTION public.create_family(text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.delete_family(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.invite_family_member(uuid, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.is_family_member(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.leave_family(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.remove_family_member(uuid, uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.respond_family_invite(uuid, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.respond_tournament_invite(uuid, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.set_family_member_role(uuid, uuid, text) TO authenticated;
