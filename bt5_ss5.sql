use ss5
SELECT user_name AS Ten_Khach_Hang,
    CASE 
        -- Bước 1: Xử lý bẫy NULL trước để tránh sai lệch
        WHEN total_orders IS NULL THEN 'Bạc (Mới)' 
        
        -- Bước 2: Phân hạng theo số lượng đơn hàng
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        
        -- Bước 3: Các trường hợp còn lại (dưới 100 đơn)
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users
where total_orders is not null;