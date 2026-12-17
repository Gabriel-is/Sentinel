-- sentinel_rate_limits was created without row level security (004), so the
-- public anon key could read, insert and delete rows through the REST API.
-- Enable RLS with no policy: only the service role (the edge function) can
-- touch the table.
ALTER TABLE sentinel_rate_limits ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON sentinel_rate_limits FROM anon, authenticated;
