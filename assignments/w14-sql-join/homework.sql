-- DROP TABLE IF EXISTS public.stock_receipts;
create table stock_receipts (
    receipt_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES dml_products (product_id),
    received_on DATE NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0)
)

insert into stock_receipts (receipt_id, product_id, received_on, quantity)
values
    (101, 1, DATE '2026-01-05', 6),
    (102, 1, DATE '2026-01-08', 4),
    (103, 3, DATE '2026-01-07', 10),
    (104, 4, DATE '2026-01-08', 8),
    (105, 4, DATE '2026-01-09', 2)

select receipt_id, product_id, received_on, quantity from stock_receipts
where receipt_id = 102

update stock_receipts set quantity = 5 where receipt_id = 102

select receipt_id, product_id, received_on, quantity from stock_receipts where receipt_id = 102


select receipt_id, product_id, received_on, quantity from stock_receipts
where receipt_id = 105

delete from stock_receipts where receipt_id = 105

select receipt_id, product_id, received_on, quantity from stock_receipts
where receipt_id = 105

select count(*) as receipt_count from stock_receipts


select receipt_id, product_id, received_on, quantity from stock_receipts
order by received_on desc, receipt_id desc
limit 2


select sr.receipt_id, sr.received_on, p.product_name, sr.quantity, pc.category_description from stock_receipts as sr
join dml_products as p on p.product_id = sr.product_id
join product_categories as pc on pc.category_id = p.category_id
order by sr.receipt_id asc

select p.product_id, p.product_name, sr.receipt_id, sr.received_on from dml_products as p
left join stock_receipts as sr on sr.product_id = p.product_id
order by p.product_id asc, sr.receipt_id asc


select p.product_id, p.product_name from dml_products as p
left join stock_receipts as sr on sr.product_id = p.product_id
where sr.receipt_id is null
order by p.product_id asc

select p.product_id, p.product_name, sr.receipt_id, sr.received_on from stock_receipts as sr
right join dml_products as p on p.product_id = sr.product_id
order by p.product_id asc, sr.receipt_id asc
