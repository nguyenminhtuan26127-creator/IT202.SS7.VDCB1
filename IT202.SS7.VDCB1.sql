/*
Toán tử = chỉ so sánh được với 1 giá trị.
Subquery của instructor_id = 5 trả về nhiều mức giá
(do giảng viên Trần Văn A có nhiều khóa học),
nên SQL không thể thực hiện phép:
    1 giá trị = nhiều giá trị
→ gây lỗi: Subquery returns more than 1 row.

Cần dùng IN để so sánh với một tập giá trị.
*/
-- Dữ liệu mẫu
CREATE DATABASE course_management;
USE course_management;

CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    price DECIMAL(10,2),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

INSERT INTO Instructors 
VALUES
	(5, 'Tran Van A'),
	(6, 'Le Van B');

INSERT INTO Courses (title, price, instructor_id) 
VALUES
	('SQL Basic', 100, 5),
	('SQL Advanced', 200, 5),
	('Database Design', 300, 5),
	('Java Core', 100, 6),
	('Python', 200, 6),
	('Web Dev', 400, 6);
    
-- Viết lại câu truy vấn
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);