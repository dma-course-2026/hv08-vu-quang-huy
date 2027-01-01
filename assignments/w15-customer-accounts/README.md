# Week 15 - Quan ly tai khoan khach hang

## 1. Nhận diện vấn đề

1. **Một dòng đại diện cho gì?** Mỗi dòng đại diện cho một tài khoản cùng thông tin chủ tài khoản và chi nhánh quản lý. Cột `account_id` giúp nhận diện đúng một dòng tài khoản.

2. **Thông tin bị lặp lại:**
   - `C01`, `An`, `B01`, `Hà Nội` lặp ở `A101` và `A102`.
   - `C02`, `Bình`, `B01`, `Hà Nội` xuất hiện ở `A103`.
   - `C03`, `Chi`, `B02`, `Đà Nẵng` lặp ở `A104` và `A105`.

3. **Nếu An đổi tên:** Cần sửa tên ở cả `A101` và `A102`. Nếu chỉ sửa một dòng, tài khoản còn lại vẫn đọc tên cũ; dữ liệu trở nên mâu thuẫn.

4. **Chi nhánh B03 chưa có khách:** Không thể ghi vào bảng Excel ban đầu mà không tạo khách hoặc tài khoản giả, vì chỉ có các cột liên quan đến tài khoản và khách hàng. Sau khi tách, `branch` cho phép lưu `B03` độc lập.

5. **Xóa A103:** Ngoài hồ sơ tài khoản `A103`, bảng Excel có thể không còn dòng nào chứa thông tin khách `C02/Bình` và chi nhánh `B01/Hà Nội`. Dùng thiết kế tách sẽ giữ hồ sơ khách Bình sau khi đóng tài khoản.

## 2. Thiết kế dữ liệu

### Bảng `w15_homework.branch`

| branch_id | branch_name |
|---|---|
| B01 | Hà Nội |
| B02 | Đà Nẵng |

**Grain:** Mỗi dòng đại diện cho một chi nhánh.

**Khóa:** `branch_id` là PK.

**Lý do cùng bảng:** Mã chi nhánh xác định duy nhất tên chi nhánh; tên chỉ cần sửa một nơi. Dựa trên tình huống B03 mới mở, bảng này cho phép tồn tại chi nhánh trước khi có khách hàng.

### Bảng `w15_homework.customer`

| customer_id | customer_name | branch_id |
|---|---|---|
| C01 | An | B01 |
| C02 | Bình | B01 |
| C03 | Chi | B02 |

**Grain:** Mỗi dòng đại diện cho một khách hàng.

**Khóa:** `customer_id` là PK.

**FK:** `branch_id` tham chiếu `w15_homework.branch(branch_id)`.

**Lý do cùng bảng:** Mã khách xác định duy nhất tên khách và chi nhánh quản lý. Tên An chỉ lưu một lần cho cả hai tài khoản. Khách cũng vẫn tồn tại dù chưa có tài khoản hoặc đóng tài khoản cuối cùng.

### Bảng `w15_homework.account`

| account_id | account_type | customer_id |
|---|---|---|
| A101 | Thanh toán | C01 |
| A102 | Tiết kiệm | C01 |
| A103 | Thanh toán | C02 |
| A104 | Thanh toán | C03 |
| A105 | Tiết kiệm | C03 |

**Grain:** Mỗi dòng đại diện cho một tài khoản.

**Khóa:** `account_id` là PK.

**FK:** `customer_id` tham chiếu `w15_homework.customer(customer_id)`.

**Lý do cùng bảng:** Mỗi tài khoản có một loại và thuộc về đúng một khách. Các tên khách không được lặp lại trong bảng tài khoản.

## 3. ERD

Quan hệ: một chi nhánh có thể quản lý nhiều khách hàng; một khách hàng có thể có nhiều tài khoản.

![ERD w15_customer_accounts](images/erd-w15-customer-accounts.svg)

## 4. Thứ tự chạy

1. Mở PostgreSQL/DBeaver với database `dma_course`.
2. Chạy toàn bộ
   `course-materials/03.sql-data_modeling-architecture/week.15.grain-normalization/sql/03-homework-input.sql`
   một lần để tạo `w15_input.account_export`.
3. Chạy toàn bộ `homework.sql` từ trên xuống dưới.

Nếu bảng mẫu đã được nạp, chỉ chạy lại câu `SELECT` cuối của file input để kiểm tra năm dòng.

## 5. Kết quả tự kiểm tra

- **Q1:** 3 dòng. Mỗi dòng đại diện cho một khách hàng cùng chi nhánh quản lý.
- **Q2:** 5 dòng. Mỗi dòng đại diện cho một tài khoản cùng tên chủ tài khoản.
- **Q3:** 5 dòng. Sau JOIN khôi phục đúng 5 dòng ban đầu, không thiếu và không lặp tài khoản.
- **Q4:** Sau khi thêm `C04/Dung`, kết quả có 6 dòng. Dung xuất hiện một lần, các cột `account_id` và `account_type` có giá trị `NULL` vì Dung chưa mở tài khoản.
- Số dòng Q4 có thể lớn hơn số khách hàng vì một khách có thể có nhiều tài khoản: C01 và C03 mỗi người có 2 dòng.
