-- The API server uses the Supabase service role for all database operations.
-- RLS remains enabled; these grants provide the SQL privileges checked before
-- RLS is evaluated for the trusted, server-only role.
grant usage on schema public to service_role;

grant select, insert, update, delete on table
  public.profiles,
  public.rooms,
  public.room_members,
  public.messages,
  public.message_attachments,
  public.blocked_users,
  public.reports
to service_role;
