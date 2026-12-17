-- Storage policies call these private SECURITY DEFINER helpers while signing
-- private media and while cleaning up a user's unattached uploads.
grant usage on schema private to authenticated;
grant execute on function private.can_access_attachment(text) to authenticated;
grant execute on function private.is_unattached(text) to authenticated;
