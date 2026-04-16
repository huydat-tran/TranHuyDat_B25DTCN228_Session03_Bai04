-- Cách 1: Tạo một bảng mới chứa các đơn hàng đã cancelled và xóa ở bảng chính
-- Ưu điểm nhanh gọn, thuận tiện

-- Cách 2: Sao lưu database vào máy rồi tiến hành xóa
-- Ưu điểm: Tốt
-- Nhược điểm: Hàng triệu bản ghi nên rất tốn thời gian, xử lí lâun 

-- Nên chọn cachs 1
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY,
    CustomerName NVARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    `Status` VARCHAR(20),
    isDeleted BIT DEFAULT 0
);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES 
(N'Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
(N'Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
(N'Trần Thị B', '2023-05-20', 300000, 'Canceled'),
(N'Lê Văn C', '2024-01-05', 850000, 'Completed');

CREATE TABLE ORDERS_CANCELLED (
	OrderID INT PRIMARY KEY,
    CustomerName NVARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    `Status` VARCHAR(20),
    ArchivedDate DATETIME DEFAULT(current_date())
);

INSERT INTO ORDERS_CANCELLED (OrderID, CustomerName, OrderDate, TotalAmount, `Status`)
SELECT OrderID, CustomerName, OrderDate, TotalAmount, Status
FROM ORDERS
WHERE `Status` ='Cancelled';

DELETE FROM ORDERS
WHERE Status = 'Canceled';