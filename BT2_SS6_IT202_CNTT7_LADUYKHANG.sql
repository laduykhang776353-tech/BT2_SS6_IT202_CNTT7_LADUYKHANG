SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;

-- GIải thích sai chỗ: room_name
-- GROUP BY hotel_id → mỗi khách sạn chỉ còn 1 dòng
-- Nhưng 1 khách sạn có nhiều room_name → không xác định được phải lấy room_name nào

-- Mọi cột trong SELECT phải: nằm trong GROUP BY, hoặc là hàm tổng hợp (MIN, MAX, SUM,...)

-- => MySQL bật ONLY_FULL_GROUP_BY sẽ báo lỗi

-- Câu truy vấn đúng theo yêu cầu
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;