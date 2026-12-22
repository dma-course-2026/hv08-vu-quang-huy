-- file: 03-constraint-tests.sql
-- bảng đã có 7 dòng mã 1–7
-- chạy riêng từng câu, đều dự kiến báo lỗi

-- t1: trùng product_id = 1
-- các trường bắt buộc còn lại hợp lệ
insert into public.hw13_products (
    product_id,
    product_code,
    product_name,
    category,
    unit_price
) values (
    1, 'P101', 'Sản phẩm thử T1', 'Thử nghiệm', 11111
);

-- t2: trùng product_code = 'P001'
-- product_id mới không trùng
insert into public.hw13_products (
    product_id,
    product_code,
    product_name,
    category,
    unit_price
) values (
    101, 'P001', 'Sản phẩm thử T2', 'Thử nghiệm', 11111
);

-- t3: đặt product_name = null
-- hai mã mới và giá hợp lệ
insert into public.hw13_products (
    product_id,
    product_code,
    product_name,
    category,
    unit_price
) values (
    102, 'P102', null, 'Thử nghiệm', 11111
);

-- t4: đặt unit_price = -1
-- hai mã, tên và các trường khác hợp lệ
insert into public.hw13_products (
    product_id,
    product_code,
    product_name,
    category,
    unit_price
) values (
    103, 'P103', 'Sản phẩm thử T4', 'Thử nghiệm', -1
);

-- xác nhận không có dòng mới
select * from public.hw13_products
order by product_id asc;
