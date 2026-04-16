create extension if not exists pgcrypto;

create table if not exists public.cards (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  player text default '',
  platform text default 'eBay',
  status text not null default '库存',
  price numeric null,
  note text default '',
  selected_for_checkout boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.cards enable row level security;

drop policy if exists "public read cards" on public.cards;
drop policy if exists "public insert cards" on public.cards;
drop policy if exists "public update cards" on public.cards;
drop policy if exists "public delete cards" on public.cards;

create policy "public read cards" on public.cards for select using (true);
create policy "public insert cards" on public.cards for insert with check (true);
create policy "public update cards" on public.cards for update using (true);
create policy "public delete cards" on public.cards for delete using (true);

insert into public.cards (name, player, platform, status, price, note, selected_for_checkout) values
('20-21 光谱 安东尼·爱德华兹', 'Anthony Edwards', 'eBay', '已售出', 1009.0, '买家已付款，待发货', false),
('22-23 光谱 基根·穆雷 1/1', 'Keegan Murray', 'eBay', '已售出', 107.5, '已发货', false),
('18-19 Prizm 泰·吉布森 黑金 /5', 'Taj Gibson', 'eBay', '已售出', 10.5, '已发货', false),
('23-24 光谱 杰伦·威尔逊 RPA /10', 'Jalen Wilson', 'eBay', '已售出', 11.0, '已发货', false),
('22-23 光谱 佩顿·沃特森 1/1', 'Peyton Watson', 'eBay', '已售出', 721.11, '发往鉴定中心', false),
('23-24 光谱 蒂姆·邓肯&约基奇 1/1', 'Tim Duncan & Nikola Jokic', 'eBay', '交易完成', 195.5, '已送达，资金可用', false),
('23-24 光谱 约基奇 1/1 #41', 'Nikola Jokic', 'eBay', '已售出', 336.0, '发往鉴定中心', false),
('21-22 光谱 杰伦·布伦森 1/1', 'Jalen Brunson', 'eBay', '已售出', 349.0, '买家已付款，待发往鉴定', false),
('光谱 泰雷斯·马丁 1/1', 'Tyrese Martin', 'eBay', '已售出', 51.69, '已发货', false),
('Flawless 乔·哈里斯 /25', 'Joe Harris', 'eBay', '已售出', 15.21, '已发货', false),
('21-22 光谱 杰拉米·格兰特 /49', 'Jerami Grant', 'eBay', '已售出', 0.08, '已发货', false),
('22-23 光谱 A.J.格里芬 RPA', 'A.J. Griffin', 'eBay', '已售出', 42.0, '已发货', false),
('20-21 光谱 安东尼·戴维斯 1/1', 'Anthony Davis', 'eBay', '已售出', 77.0, '已发货', false),
('23-24 光谱 凯文·杜兰特 1/1', 'Kevin Durant', 'eBay', '已售出', 259.0, '发往鉴定中心', false),
('光谱 保罗·皮尔斯 Spectacular', 'Paul Pierce', 'eBay', '正在拍卖', null, '当前价 $59.00', false),
('22-23 光谱 小贾巴里·史密斯 Logoman /5', 'Jabari Smith Jr.', 'eBay', '正在拍卖', null, '当前价 $150.00', false),
('21-22 光谱 本·西蒙斯 1/1', 'Ben Simmons', 'eBay', '正在拍卖', null, '当前价 $2.25', false),
('22-23 光谱 约基奇 1/1 #55', 'Nikola Jokic', 'eBay', '正在拍卖', null, '当前价 $179.50', false),
('光谱 Icons 签字 Kiki Vandeweghe 1/1', 'Kiki Vandeweghe', 'eBay', '正在拍卖', null, '当前价 $4.25', false),
('光谱 詹姆斯·布克奈特 球衣签', 'James Bouknight', 'eBay', '正在拍卖', null, '当前价 $0.99', false),
('23-24 光谱 杰森·塔图姆 1/1', 'Jayson Tatum', 'eBay', '正在拍卖', null, '当前价 $102.50', false),
('光谱 Astral Prizm 乌斯曼·加鲁巴 签字 /4', 'Usman Garuba', 'eBay', '正在拍卖', null, '当前价 $0.01', false),
('光谱 格雷迪·迪克 1/1 #153', 'Gradey Dick', 'eBay', '正在拍卖', null, '当前价 $57.00', false),
('光谱 Neon Green Prizm Rookie Auto 兰德里 /49', 'Landry', 'eBay', '正在拍卖', null, '当前价 $2.48', false),
('光谱 萨迪克·贝 /10 #35', 'Saddiq Bey', 'eBay', '正在拍卖', null, '当前价 $1.25', false),
('光谱 Matt Barnes Deep Space Gold 签字 /3', 'Matt Barnes', 'eBay', '正在拍卖', null, '当前价 $6.50', false),
('光谱 Icons 签字 World B. Free /10', 'World B. Free', 'eBay', '正在拍卖', null, '当前价 $2.25', false),
('光谱 亚历山大 1/1 #60', 'Shai Gilgeous-Alexander', 'eBay', '正在拍卖', null, '当前价 $102.50', false),
('光谱 肯尼迪·钱德勒 RPA /10', 'Kennedy Chandler', 'eBay', '正在拍卖', null, '当前价 $1.00', false),
('光谱 泰瑞斯·哈利伯顿 1/1', 'Tyrese Haliburton', 'eBay', '正在拍卖', null, '当前价 $16.50', false),
('光谱 斯科蒂·巴恩斯 1/1 #10', 'Scottie Barnes', 'eBay', '正在拍卖', null, '当前价 $1.75', false),
('光谱 萨迪克·贝 /10 #75', 'Saddiq Bey', 'eBay', '正在拍卖', null, '当前价 $1.00', false)
on conflict do nothing;
