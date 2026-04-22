use session_07;
-- bài 4
-- NOT IN (1,2,NULL) làm hỏng câu truy vấn vì 1 giá trị so sánh với null
-- sẽ luôn ra UNKNOWN , giá sử khi so sánh bằng NOT IN ta được TRUE and TRUE and UNKNOWN 
-- ==> tonas bộ sẽ ra UNKNOWN mà where chỉ lấy true ==> không trả về dòng nào
-- Sửa bằng cách thêm điều kiện lọc vào subquery 
SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments
    WHERE course_id IS NOT NULL
);
-- sửa bằng cách thay đổi NOT IN bằng EXISTS
SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);