-- Run once in a new Supabase project.
create table public.mirai_families (
  id uuid primary key default gen_random_uuid(),
  label text not null
);
create table public.mirai_members (
  family_id uuid not null references public.mirai_families(id),
  user_id uuid primary key references auth.users(id)
);
create table public.mirai_state (
  family_id uuid primary key references public.mirai_families(id),
  payload jsonb not null default '{"ledger":{},"goals":[],"assets":{},"reminder":null}',
  revision integer not null default 0
);
alter table public.mirai_families enable row level security;
alter table public.mirai_members enable row level security;
alter table public.mirai_state enable row level security;
revoke all on public.mirai_families, public.mirai_members, public.mirai_state from anon, authenticated;
grant select on public.mirai_members, public.mirai_state to authenticated;
grant update (payload, revision) on public.mirai_state to authenticated;
create policy own_membership on public.mirai_members for select to authenticated
using (user_id = (select auth.uid()));
create policy read_family on public.mirai_state for select to authenticated
using (family_id in (select family_id from public.mirai_members));
create policy edit_family on public.mirai_state for update to authenticated
using (family_id in (select family_id from public.mirai_members))
with check (family_id in (select family_id from public.mirai_members));

-- Create your family once and copy the returned UUID.
with family as (insert into public.mirai_families(label) values ('家族') returning id)
insert into public.mirai_state(family_id) select id from family returning family_id;

-- For each approved adult, create their user in Authentication first.
-- Then replace both UUIDs and run the following statement:
-- insert into public.mirai_members(family_id,user_id) values ('FAMILY_UUID','USER_UUID');
