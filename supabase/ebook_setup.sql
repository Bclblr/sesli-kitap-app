-- Additive e-book conversion. Review existing books/admins policies before applying.
-- Existing recordings, book rows, user libraries and subscriptions are not deleted.
begin;
alter table public.books
  add column if not exists translator text not null default '',
  add column if not exists source_url text not null default '',
  add column if not exists chapters jsonb not null default '[]'::jsonb,
  add column if not exists ebook_ready boolean not null default false,
  add column if not exists rights_confirmed boolean not null default false;
alter table public.books add constraint ebook_chapters_array check (jsonb_typeof(chapters) = 'array');
alter table public.books add constraint ebook_publish_requirements check (
  not ebook_ready or (rights_confirmed and jsonb_array_length(chapters)>0)
);
-- Existing permissive policies cannot bypass this additional restriction for e-books.
alter table public.books enable row level security;
create policy ebook_reader_visibility on public.books as restrictive for select to public
using (not ebook_ready or (published and not premium) or exists (select 1 from public.admins a where a.user_id=(select auth.uid())));
create policy ebook_admin_insert on public.books as restrictive for insert to public
with check (exists (select 1 from public.admins a where a.user_id=(select auth.uid())));
create policy ebook_admin_update on public.books as restrictive for update to public
using (exists (select 1 from public.admins a where a.user_id=(select auth.uid())))
with check (exists (select 1 from public.admins a where a.user_id=(select auth.uid())));
-- A draft with entered text must also remain private, even when ebook_ready=false.
create policy ebook_draft_visibility on public.books as restrictive for select to public
using (jsonb_array_length(chapters)=0 or (ebook_ready and published and not premium) or exists (select 1 from public.admins a where a.user_id=(select auth.uid())));
commit;
