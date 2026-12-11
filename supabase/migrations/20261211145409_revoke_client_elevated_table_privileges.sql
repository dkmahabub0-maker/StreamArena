-- RLS does not protect TRUNCATE, and clients do not need schema-level
-- REFERENCES or TRIGGER privileges. Remove these elevated table privileges.
REVOKE TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA public FROM anon, authenticated;
