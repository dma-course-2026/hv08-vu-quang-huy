-- file: 02-practice.sql
-- bắt đầu với 8 dòng mẫu; không chạy lại sau khi đã sửa/xóa

-- core d: đọc dữ liệu ban đầu

-- q1: xem danh mục đầy đủ
select * from public.hw13_products
order by product_id asc;

-- q2: tìm sản phẩm từ 80.000 đồng trở lên và còn tồn
select product_id, product_name, unit_price, stock_quantity from public.hw13_products
where unit_price >= 80000 and stock_quantity > 0
order by product_id asc;

-- q3: lấy tối đa 3 sản phẩm có giá cao nhất trong khoảng yêu cầu
select product_id, product_name, unit_price from public.hw13_products
where unit_price between 10000 and 100000
order by unit_price desc, product_id asc
limit 3;

-- q4: tìm sản phẩm chưa có ghi chú
select product_id, product_name, note from public.hw13_products
where note is null
order by product_id asc;

-- q5: tính giá trị tồn kho theo đơn giá
select product_id, product_name, unit_price, stock_quantity, unit_price * stock_quantity as inventory_value from public.hw13_products
order by product_id asc;

-- q6: lọc nhóm văn phòng phẩm hoặc gia dụng còn tồn
select product_id, product_name, category, stock_quantity from public.hw13_products
where (category = 'Văn phòng phẩm' or category = 'Gia dụng') and stock_quantity > 0
order by product_id asc;

-- core e: sửa/xóa

-- m1: xem trước sản phẩm mã 1
select * from public.hw13_products
where product_id = 1;

update public.hw13_products
set unit_price = 120000, stock_quantity = 7
where product_id = 1;

-- m1: kiểm tra sau khi sửa
select * from public.hw13_products
where product_id = 1;

-- m2: xem trước sản phẩm mã 2
select * from public.hw13_products
where product_id = 2;

update public.hw13_products
set is_active = false
where product_id = 2;

-- m2: kiểm tra sau khi sửa
select * from public.hw13_products
where product_id = 2;

-- m3: xem trước bản ghi mã 8 còn tồn kho bằng 0
select * from public.hw13_products
where product_id = 8 and stock_quantity = 0;

delete from public.hw13_products
where product_id = 8 and stock_quantity = 0;

-- m3: kiểm tra sau khi xóa
select * from public.hw13_products
where product_id = 8;

-- core f: thay đổi cột và kiểm tra cuối

-- thêm cột description
alter table public.hw13_products add column description varchar(200);

-- kiểm tra cột mới
select product_id, description from public.hw13_products
order by product_id asc;

-- đổi tên cột thành internal_note
alter table public.hw13_products rename column description to internal_note;

-- kiểm tra cột mới
select product_id, internal_note from public.hw13_products
order by product_id asc;

-- xóa cột internal_note
alter table public.hw13_products
drop column internal_note;

-- kiểm tra trạng thái cuối
select * from public.hw13_products
order by product_id asc;

-- stretch: tùy chọn

-- tìm mã trong danh sách
select * from public.hw13_products
where product_id in (1, 3, 7)
order by product_id asc;

-- tìm tên theo mẫu
select product_id, product_name from public.hw13_products
where product_name ilike '%ổ%'
order by product_id asc;

-- liệt kê nhóm sản phẩm
select distinct category from public.hw13_products
order by category asc;

-- thống kê tất cả sản phẩm theo nhóm
select category, count(*) as product_count, sum(stock_quantity) as total_stock from public.hw13_products
group by category
order by category asc;

-- thống kê sản phẩm đang còn bán
select category, count(*) as active_product_count, sum(stock_quantity) as active_total_stock from public.hw13_products
where is_active = true
group by category
order by category asc;
