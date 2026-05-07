CREATE DATABASE b1_ss6;
USE b1_ss6;

-- Trong SQL, thứ tự thực thi là: FROM WHERE GROUP BY HAVING SELECT.
-- Mệnh đề WHERE được dùng để lọc dữ liệu trên từng dòng trước khi quá trình gom nhóm (GROUP BY) diễn ra. Do đó, bạn không thể sử dụng các hàm tổng hợp như SUM() bên trong WHERE.

-- cach sua
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;