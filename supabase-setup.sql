-- 1. 建立 Private bucket「receipts」（或喺 Dashboard > Storage > New bucket，Public 唔好剔）
insert into storage.buckets (id, name, public)
values ('receipts', 'receipts', false)
on conflict (id) do nothing;

-- 2. 你原本嘅兩條 policy：登入用戶可以上傳同讀取
create policy "upload receipts" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'receipts');

create policy "read receipts" on storage.objects
  for select to authenticated
  using (bucket_id = 'receipts');

-- （建議）如果想每個帳號只睇到自己上傳嘅截圖，用以下兩條代替上面兩條。
-- App 上傳路徑係「用戶id/檔名」，所以可以咁限制：
-- create policy "upload own receipts" on storage.objects
--   for insert to authenticated
--   with check (bucket_id = 'receipts' and (storage.foldername(name))[1] = auth.uid()::text);
-- create policy "read own receipts" on storage.objects
--   for select to authenticated
--   using (bucket_id = 'receipts' and (storage.foldername(name))[1] = auth.uid()::text);
