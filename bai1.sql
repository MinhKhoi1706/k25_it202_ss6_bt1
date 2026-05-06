SELECT city, SUM(total_price) AS revenue
FROM Bookings 
WHERE status = COMPLETED AND SUM(total_price) > 0	-- WHERE chạy trước GROUP BY, dùng hàm sum trong where là không hợp lệ sum là hàm chỉ dùng sau khi group
GROUP BY city;

-- sửa lại cho đúng
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;