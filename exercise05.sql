CREATE DATABASE IF NOT EXISTS SchoolManagement;
USE SchoolManagement;

DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;

-- Tạo bảng students
CREATE TABLE students (
    studentID INT PRIMARY KEY, 
    studentName VARCHAR(50),
    major VARCHAR(50)
);

-- Tạo bảng courses
CREATE TABLE courses (
    courseID INT PRIMARY KEY, 
    courseName VARCHAR(100),
    instructor VARCHAR(50)
);

-- =============================================
-- Thêm dữ liệu
-- =============================================

-- Thêm 4 sinh viên
INSERT INTO students (studentID, studentName, major) VALUES
(1, 'Nguyen Van A', 'Computer Science'), 
(2, 'Tran Thi B', 'Marketing'),
(3, 'Le Van C', 'Physics'),             
(4, 'Pham Thi D', 'Design');

-- Thêm 3 môn học
INSERT INTO courses (courseID, courseName, instructor) VALUES
(1, 'Database Systems', 'Dr. Smith'),
(2, 'Basic Math', 'Prof. Johnson'),      
(3, 'Old History', 'Mrs. Davis');    

-- =============================================
-- Cập nhật dữ liệu
-- =============================================

-- Cập nhật tên môn học có CourseID = 2 thành 'Advanced Mathematics'
UPDATE courses 
SET courseName = 'Advanced Mathematics' 
WHERE courseID = 2;

-- Cập nhật chuyên ngành của sinh viên có StudentID = 3 thành 'Engineering'
UPDATE students 
SET major = 'Engineering' 
WHERE studentID = 3;

-- =============================================
-- 4. DELETE: Xóa dữ liệu
-- =============================================

-- Xóa sinh viên với StudentID = 1 khỏi bảng Students
DELETE FROM students 
WHERE studentID = 1;

-- Xóa môn học với CourseID = 3 khỏi bảng Courses
DELETE FROM courses 
WHERE courseID = 3;

-- =============================================
-- Truy vấn kiểm tra kết quả
-- =============================================

-- Lấy thông tin tất cả sinh viên (Còn lại ID 2, 3, 4)
SELECT * FROM students;

-- Lấy thông tin tất cả môn học (Còn lại ID 1, 2)
SELECT * FROM courses;