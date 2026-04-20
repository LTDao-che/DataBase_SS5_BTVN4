create DATABASE SS5;
USE SS5;


CREATE TABLE ORDERS(
order_id int primary key auto_increment,
order_name varchar(100) not null unique,
CancelReason text
);
-- Giai phap 1
SELECT CancelReason FROM ORDERS
WHERE CancelReason = 'KHACH_HUY' 
   OR CancelReason = 'QUAN_DONG_CUA' 
   OR CancelReason = 'KHONG_CO_TAI_XE' 
   OR CancelReason = 'BOM_HANG';
   
-- Giai phap 2
SELECT CancelReason FROM ORDERS
WHERE CancelReason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- So sanh                    Giải pháp 1 (OR)	                                                     Giải pháp 2 (IN)
-- Khả năng mở rộng       | Khó.Nếu có 20 lý do, câu lệnh sẽ dài hàng chục dòng, rất khó quản lý. | Dễ. Chỉ cần thêm phần tử vào trong dấu ngoặc đơn (...).
-- Hiệu năng (SQL Engine) | Trung bình.Engine phải duyệt qua từng biểu thức logic một.            | Tốt hơn. Đa số SQL Engine tối ưu IN bằng cách sắp xếp tập hợp và tìm kiếm nhanh hơn.
-- if (CancelReason === "") return [];