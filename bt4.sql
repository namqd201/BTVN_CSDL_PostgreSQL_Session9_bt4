-- Tạo View CustomerSales
CREATE VIEW CustomerSales AS
SELECT
    customer_id,
    SUM(amount) AS total_amount,
    COUNT(sale_id) AS total_orders
FROM
    Sales
GROUP BY
    customer_id;

-- Xem cấu trúc của View
SELECT * FROM CustomerSales;

-- Truy vấn lọc khách hàng mua nhiều (> 1000)
SELECT *
FROM CustomerSales
WHERE total_amount > 1000.00;

-- Thử cập nhật total_amount cho customer_id = 101:
UPDATE CustomerSales
SET total_amount = 9999.00
WHERE customer_id = 101;