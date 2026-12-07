-- Supabase SQL Editor에서 한 번 실행하세요. 재실행해도 정책이 중복되지 않습니다.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('eddytor-images', 'eddytor-images', true, 12582912,
        array['image/jpeg','image/png','image/webp','image/gif','image/avif','image/svg+xml'])
on conflict (id) do update set public = true, file_size_limit = 12582912,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "eddytor image owner can upload" on storage.objects;
drop policy if exists "eddytor image owner can update" on storage.objects;
drop policy if exists "eddytor image owner can read" on storage.objects;

create policy "eddytor image owner can upload"
on storage.objects for insert to authenticated
with check (bucket_id = 'eddytor-images' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "eddytor image owner can update"
on storage.objects for update to authenticated
using (bucket_id = 'eddytor-images' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'eddytor-images' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "eddytor image owner can read"
on storage.objects for select to authenticated
using (bucket_id = 'eddytor-images' and (storage.foldername(name))[1] = auth.uid()::text);
