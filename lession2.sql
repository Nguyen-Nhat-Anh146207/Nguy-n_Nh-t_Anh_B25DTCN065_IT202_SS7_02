CREATE DATABASE lession_2;
USE lession_2;

/*
Derived Table (bảng dẫn xuất) là một subquery nằm trong mệnh đề FROM, được xem như một bảng tạm thời để truy vấn bên ngoài tiếp tục xử lý.
Chuẩn SQL yêu cầu mỗi bảng trong FROM phải có tên (alias) vì:
 Trình phân tích cú pháp (parser) cần một tên để tham chiếu
 Truy vấn ngoài cần biết “đang làm việc với bảng nào”
 Tránh mơ hồ khi join hoặc lồng nhiều bảng
Về mặt logic: derived table không có tên sẵn, nên bạn phải đặt tên cho nó
 Nếu không có alias → MySQL không biết gọi bảng này là gì → báo lỗi
*/

SELECT SUM(toatl_spent)
FROM (
     SELECT student_id, SUM(amount) AS total_spent
     FROM Payments 
	GROUP BY student_id
    HAVING SUM(amount) > 10000000
);

-- sửa 
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;