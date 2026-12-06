-- 横須賀支援マップ: 再開したプロジェクト(uykofogwtgyoeauvpmnh)用の修正SQL
-- Keep-Alive が書きこめるように、1行目のデータと読み書きの許可をそろえる
-- 何回実行しても大丈夫です

insert into public.keepalive (id, pinged_at) values (1, now())
  on conflict (id) do nothing;

alter table public.keepalive enable row level security;

drop policy if exists "anon can read keepalive" on public.keepalive;
create policy "anon can read keepalive"
  on public.keepalive for select
  to anon, authenticated
  using (true);

drop policy if exists "anon can update keepalive" on public.keepalive;
create policy "anon can update keepalive"
  on public.keepalive for update
  to anon, authenticated
  using (true)
  with check (true);
