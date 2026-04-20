USE sesion05;

CREATE TABLE Orders_Admin (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NULL,
    total_amount INT,
    status VARCHAR(50),
    note VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders_Admin (user_id, total_amount, status, note) VALUES
(1, 2500000, 'COMPLETED', 'giao hàng gấp'),
(2, 4500000, 'COMPLETED', 'khách VIP'),
(NULL, 3000000, 'PENDING', 'đơn hệ thống'),
(3, 6000000, 'COMPLETED', 'gấp'),
(4, 3500000, 'CANCELLED', 'gấp'),
(NULL, 4800000, 'COMPLETED', 'test'),
(5, 2200000, 'COMPLETED', 'gấp giao nhanh'),
(6, 10000000, 'COMPLETED', 'gấp'),
(NULL, 1500000, 'PENDING', 'gấp'),
(7, 4100000, 'COMPLETED', 'gấp');

SELECT *
FROM Orders_Admin
WHERE total_amount BETWEEN 2000000 AND 5000000
  AND status != 'CANCELLED'
  AND note LIKE '%gấp%'
  OR user_id IS NULL;

SELECT 
    id,
    user_id,
    total_amount,
    status,
    note,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders_Admin
WHERE 
    total_amount BETWEEN 2000000 AND 5000000
    AND status != 'CANCELLED'
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;