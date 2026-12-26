-- Chạy một lần trong Supabase: SQL Editor > New query > dán > Run
create table if not exists public.docs (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id text not null,
  name text, pages int, done int,
  meta jsonb, tr jsonb, pos jsonb,
  has_file boolean default false,
  updated_at timestamptz default now(),
  primary key (user_id, id)
);
alter table public.docs enable row level security;
create policy "docs own" on public.docs for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

insert into storage.buckets (id, name, public) values ('papers', 'papers', false)
  on conflict (id) do nothing;
create policy "papers select" on storage.objects for select
  using (bucket_id = 'papers' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "papers insert" on storage.objects for insert
  with check (bucket_id = 'papers' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "papers update" on storage.objects for update
  using (bucket_id = 'papers' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "papers delete" on storage.objects for delete
  using (bucket_id = 'papers' and (storage.foldername(name))[1] = auth.uid()::text);
