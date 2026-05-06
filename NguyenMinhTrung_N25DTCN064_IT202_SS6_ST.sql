-- Bẫy dữ liệu logic (NOT IN vs NULL): Nếu bạn dùng cấu trúc WHERE room_id NOT IN (SELECT room_id FROM Bookings), hệ thống có nguy cơ trả 
-- về 0 kết quả nếu trong bảng Bookings có chứa dù chỉ 1 bản ghi có room_id bị NULL. Hãy giải thích ngắn gọn bằng toán học tại sao lại 
-- có thảm họa này.
-- Nếu dùng not in thì mà trong tập hợp bookings đang chứa NULL thì lúc này nó so sánh id từ bảng rooms sẽ có trường hợp biểu thức id = NULL
-- nghĩa là bị unknow chính vì thế biểu thức lúc đó là unknow nên sai trả về 0 bản ghi

-- Thiết kế giải pháp an toàn: Bạn sẽ khắc phục bẫy NULL ở trên như thế nào? (Bằng cách sửa Subquery hoặc chuyển sang dùng LEFT JOIN + IS 
-- NULL).
-- Em sẽ khắc phục bãy NULL ở trên bằng cách sử dụng left join kết hợp với is NULL ở where nghĩa là bước đầu là dùng để nối 2 bảng bằng left
-- join sau đó dùng where để hiển thị những bản ghi đúng yêu cầu là phòng chết
 

-- Code hoàn chỉnh: Cung cấp câu SQL an toàn và tối ưu nhất để tìm ra "Phòng Chết".
CREATE DATABASE hotel_management;
USE hotel_management;

CREATE TABLE rooms (
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(10) NOT NULL
);

CREATE TABLE bookings (
	id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT,
    status ENUM('CONFIRMED','CANCELLED'),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
	FOREIGN KEY (room_id) REFERENCES rooms (id)
);

INSERT INTO rooms (name) VALUES ('Room 1'), ('Room 2'),  ('Room 3'), ('Room 4'), ('Room 5'),  ('Room 6');  

INSERT INTO bookings (room_id, status, created_at) VALUES(1, 'CONFIRMED', '2025-01-10 10:00:00'),
(1, 'CANCELLED', '2025-02-15 12:00:00'),(2, 'CONFIRMED', '2025-03-20 14:00:00'), (5, 'CONFIRMED', '2025-04-01 09:00:00'),
(5, 'CANCELLED', '2025-04-05 11:00:00'),(NULL, 'CONFIRMED', '2025-05-01 08:00:00');

SELECT * FROM rooms
LEFT JOIN bookings ON bookings.room_id = rooms.id
WHERE bookings.room_id IS NULL;
