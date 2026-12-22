# W13 — SQL Basic

## Core A

### 1. Phân loại dữ liệu

| Dữ liệu | Loại | Lý do |
|---|---|---|
| Bảng sản phẩm | Có cấu trúc | Có schema rõ ràng gồm cột, kiểu dữ liệu và ràng buộc |
| JSON sự kiện website | Bán cấu trúc | Có thể có các khóa cố định nhưng phần nội dung hoặc trường bổ sung có thể thay đổi |
| Ảnh hóa đơn | Phi cấu trúc | Nội dung hình ảnh không có các trường dữ liệu có cấu trúc sẵn |
| Ghi âm cuộc gọi | Phi cấu trúc | Dữ liệu âm thanh không được tổ chức theo hàng và cột |

### 2. AI/OCR và hóa đơn

AI/OCR có thể phát hiện và trích xuất tên hàng, số lượng, đơn giá, tổng tiền, thuế và mã hóa đơn từ ảnh. Kết quả cần được nhân viên kiểm tra vì OCR có thể nhận sai ký tự, bố cục hoặc một trường bị thiếu. Chỉ sau khi đối chiếu và xác nhận mới lưu dữ liệu trích xuất vào bảng để tổng hợp bằng SQL.

### 3. Vai trò công cụ và khái niệm

- DBeaver: ứng dụng giao diện để kết nối, nhập SQL và xem kết quả.
- JDBC driver: thành phần kết nối DBeaver với PostgreSQL thông qua giao thức JDBC.
- PostgreSQL: hệ quản trị cơ sở dữ liệu quan hệ lưu trữ, bảo vệ và xử lý dữ liệu.
- SQL: ngôn ngữ dùng để tạo bảng, thêm/sửa/xóa dữ liệu và truy vấn dữ liệu.
- `dma_course`: tên database/postgres database đang làm bài.
- `dma`: tên PostgreSQL user dùng để kết nối và thao tác trên database.

### 4. CRUD và SQL

| Thao tác CRUD | SQL |
|---|---|
| Create — tạo dòng dữ liệu | `INSERT` |
| Read — đọc dữ liệu | `SELECT` |
| Update — sửa dữ liệu | `UPDATE` |
| Delete — xóa dữ liệu | `DELETE` |

Chữ C trong CRUD là thêm bản ghi dữ liệu, còn `CREATE TABLE` là tạo cấu trúc/khuôn mẫu của bảng trong DDL. Hai thao tác nằm ở cấp độ khác nhau.

## Môi trường

- Hệ điều hành: Windows
- Phiên bản PostgreSQL: điền từ kết quả `SELECT version();`
- Database: `dma_course`
- User: `dma`

## Thứ tự chạy

1. Chạy `01-setup.sql` một lần để tạo bảng và thêm đúng 8 dòng.
2. Lưu ảnh dữ liệu ban đầu.
3. Chạy `02-practice.sql` theo thứ tự từ Q1–Q6 đến M1–M3 và Core F.
4. Lưu ảnh dữ liệu cuối.
5. Chạy từng câu riêng trong `03-constraint-tests.sql`; không chạy toàn bộ file như script bình thường.
6. Sau đó mới làm Stretch nếu làm.

Làm lại toàn bộ: `DROP TABLE public.hw13_products;` rồi chạy lại `01-setup.sql`.

## Kết quả kiểm tra

- `01-setup.sql`: bảng ban đầu có 9 cột và đúng 8 dòng.
- `02-practice.sql`: mã 1 có giá `120000` và tồn kho `7`; mã 2 có `is_active = FALSE`; mã 8 bị xóa.
- Kết thúc Core: còn 7 dòng, mã 1–7, bảng trở lại 9 cột.
- `03-constraint-tests.sql`: T1 vi phạm khóa chính, T2 vi phạm mã sản phẩm duy nhất, T3 vi phạm `NOT NULL`, T4 vi phạm kiểm tra giá không âm.

Ghi lại thông báo lỗi thực tế của từng câu ở đây hoặc trong comment của file kiểm tra ràng buộc.
