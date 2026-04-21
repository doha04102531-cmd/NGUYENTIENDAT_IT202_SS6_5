-- Trong SQL, phép so sánh với NULL luôn trả về UNKNOWN. Khi NOT IN gặp NULL, toàn bộ điều kiện WHERE bị biến thành UNKNOWN khiến hệ thống không thể xác nhận dòng nào là đúng, dẫn đến kết quả rỗng.


SELECT	 r.room_id, 
		r.room_name
        
FROM  	Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE  b.room_id IS NULL;