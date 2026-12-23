# Chuẩn bị

- Kết nối PostgreSQL bằng database `dma_course` và user `dma`.
- Chạy setup Bài 01 trước nếu hai bảng mẫu chưa có:
  [01-setup-week-14.md](../../../course-materials/03.sql-data_modeling-architecture/week.14.join-grain-normalization/01-setup-week-14.md).
- Hai bảng `public.product_categories` và `public.dml_products` phải có đủ 3 danh mục và 5 sản phẩm.
- Chạy file `homework.sql` theo thứ tự từ trên xuống dưới, sau khi đã xác nhận hai bảng mẫu.
- File chỉ tạo và ghi dữ liệu cho `public.stock_receipts`; không thay đổi `stock_quantity`.

# Kết quả
- Sau phần sửa và xóa, `public.stock_receipts` còn đúng 4 dòng.
- Mã `102` được sửa số lượng từ 4 thành 5.
- Mã `105` bị xóa.
- Hai lần nhập gần nhất theo ngày và mã lần nhập là `104`, `102`.
- **Q1:** 4 dòng. Áo xuất hiện hai lần vì Áo có hai lần nhập khác nhau, mã `101` và `102`.
- **Q2:** 6 dòng. Gồm 4 lần nhập và 2 dòng có `receipt_id = NULL` cho Túi và Mũ.
- **Q3:** Trả về hai sản phẩm chưa có lần nhập: Túi và Mũ.

# Giải thích

Không phải dữ liệu trùng. Một dòng của `stock_receipts` đại diện cho một lần nhập. Sản phẩm Áo có hai dòng nhập riêng biệt, mã `101` và `102`, nên khi JOIN lần nhập với sản phẩm Áo thì Áo xuất hiện hai lần. Grain của kết quả Q1 là một lần nhập, còn grain của bảng sản phẩm là một sản phẩm.
