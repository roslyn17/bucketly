-- Row level security decides which profile *rows* a request can read; these
-- column grants decide which *columns*. The app only needs the ones listed
-- here (a user's own account details come from supabase.auth.getUser()).
--
-- Any column added to profiles later is unreadable from the app until it is
-- granted here too, so new columns are private by default.
--
-- Apply this after the app version that stops selecting other columns is
-- deployed.
revoke select on public.profiles from anon, authenticated;

grant select (id, display_name, avatar_url, is_public, created_at, updated_at)
  on public.profiles to anon, authenticated;
