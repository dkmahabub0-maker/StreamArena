ALTER FUNCTION public.create_family(text)
  SET search_path = pg_catalog, public, auth, pg_temp;
ALTER FUNCTION public.delete_family(uuid)
  SET search_path = pg_catalog, public, auth, pg_temp;
ALTER FUNCTION public.invite_family_member(uuid, text)
  SET search_path = pg_catalog, public, auth, pg_temp;
ALTER FUNCTION public.is_family_member(uuid)
  SET search_path = pg_catalog, public, auth, pg_temp;
ALTER FUNCTION public.leave_family(uuid)
  SET search_path = pg_catalog, public, auth, pg_temp;
ALTER FUNCTION public.remove_family_member(uuid, uuid)
  SET search_path = pg_catalog, public, auth, pg_temp;
ALTER FUNCTION public.set_family_member_role(uuid, uuid, text)
  SET search_path = pg_catalog, public, auth, pg_temp;
