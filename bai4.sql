/* PHÂN TÍCH & ĐỀ XUẤT CHO BÀI TOÁN XÓA DỮ LIỆU:
1. Các cách làm :
   - Cách 1 (Tạo bảng phụ): Cứ cái nào xóa thì bê nó sang một bảng thùng rác 
   - Cách 2 (Xóa mềm): Không xóa thật, chỉ thêm một check để đánh dấu dòng này đã bị xóa rồi.

2. So sánh kiểu :
   - Tốc độ: Cách 1  hơn vì bảng chính ít dòng, máy tìm đồ nhanh hơn.
   - Dung lượng: Cách 1 giúp bảng chính gọn nhẹ, giải phóng được chỗ trống.
   - Độ an toàn: Cách 2. Dữ liệu vẫn nằm đó, lỡ tay xóa nhầm thì chỉ cần đổi cái nhãn là xong, không phải mất công bê đi bê lại giữa các bảng.

=> lịa chọn: Cách 2 (Xóa mềm).
Lý do là vì dữ liệu đơn hàng rất quan trọng. Làm cách này cho chắc , không sợ mất dữ liệu vĩnh viễn
*/

-- BẮT ĐẦU VIẾT CODE

USE session03;
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName NVARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), 
    IsDeleted TINYINT DEFAULT 0 
);
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
(N'Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
(N'Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
(N'Trần Thị B', '2023-05-20', 300000, 'Canceled'),           
(N'Lê Văn C', '2024-01-05', 850000, 'Completed');
SET SQL_SAFE_UPDATES = 0;
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';
SELECT * FROM ORDERS WHERE IsDeleted = 0;
SELECT * FROM ORDERS WHERE IsDeleted = 1;