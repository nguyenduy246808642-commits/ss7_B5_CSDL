-- Nếu dùng GROUP BY:
-- SQL sẽ gộp tất cả khóa học lại
-- mất từng dòng chi tiết (title bị mất)

-- Nếu chỉ dùng AVG():
-- bạn chỉ có trung bình
-- không còn từng khóa học



SELECT 
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM Courses
    ) AS Price_Difference
FROM Courses;