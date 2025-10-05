insert into users(email,password_hash,role,locale) values('ivan@depilcompany.com','demo','admin','pt-BR') on conflict (email) do nothing;
insert into brands(name) values ('Demo Brand') on conflict do nothing;
insert into products(brand_id,asin,sku,title,unit_cost,price) select id,'B0DEMOASIN','SKU123','Snow Many Foam',4.45,24.90 from brands limit 1;
insert into inventory_snapshots(product_id,available,reserved,inbound) select id,1072,35,80 from products limit 1;
insert into ads_metrics(product_id,keyword,clicks,spend,sales,orders,acos,roas,cpc) select id,'foam cannon',120,85.00,420.00,18,20.2,4.9,0.71 from products limit 1;
insert into profits_daily(product_id,date,revenue,amazon_fees,ads_spend,unit_cost,net_profit) select id,current_date,800.00,120.00,85.00,4.45,800-120-85-(4.45*18) from products limit 1;
