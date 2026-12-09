-- NEXUS GameHub: thêm danh mục và hai liên kết do ADMIN_PANEL quản lý
alter table public.games
 add column if not exists category text not null default 'other',
 add column if not exists main_url text,
 add column if not exists backup_url text;

update public.games set category='other'
where category is null or category not in ('action','adventure','other');

-- Cho GameHub đọc các game đang hoạt động. Không cấp quyền ghi cho khách.
drop policy if exists "Public can read active games" on public.games;
create policy "Public can read active games"
on public.games for select to anon, authenticated
using (is_active = true);
