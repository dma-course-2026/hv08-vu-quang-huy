-- file: 01-setup.sql
-- đã kết nối dma_course bằng user dma; chưa có bảng public.hw13_products
-- nếu làm lại, xóa bảng rồi chạy file này

-- core b: kiểm tra kết nối
-- kết quả mong đợi: dma_course và dma
select current_database() as database_name, current_user as user_name;

-- core b: tạo bảng
create table public.hw13_products (
    product_id integer primary key,
    product_code varchar(20) not null unique,
    product_name varchar(100) not null,
    category varchar(50) not null,
    unit_price numeric(12, 2) not null check (unit_price >= 0),
    stock_quantity integer not null default 0 check (stock_quantity >= 0),
    note text,
    created_on date not null default current_date,
    is_active boolean not null default true
);

-- kiểm tra bảng mới: 9 cột, chưa có dòng dữ liệu
select * from public.hw13_products;

-- core c: thêm dữ liệu mẫu
insert into public.hw13_products (
    product_id,
    product_code,
    product_name,
    category,
    unit_price,
    stock_quantity,
    note
) values
    (1, 'P001', 'Áo', 'Thời trang', 100000, 5, null),
    (2, 'P002', 'Túi', 'Thời trang', 150000, 0, 'Mẫu mới'),
    (3, 'P003', 'Bút', 'Văn phòng phẩm', 10000, 10, null),
    (4, 'P004', 'Sổ', 'Văn phòng phẩm', 30000, 8, 'Bìa cứng'),
    (5, 'P005', 'Mũ', 'Thời trang', 80000, 3, null),
    (6, 'P006', 'Thước', 'Văn phòng phẩm', 5000, 20, null),
    (7, 'P007', 'Bình nước', 'Gia dụng', 120000, 4, 'Giữ nhiệt'),
    (8, 'P008', 'Kẹp giấy', 'Văn phòng phẩm', 10000, 0, null);

-- core c: kiểm tra dữ liệu ban đầu
select * from public.hw13_products
order by product_id asc;
