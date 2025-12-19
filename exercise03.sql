CREATE DATABASE IF NOT EXISTS SchoolDB;
USE SchoolDB;

DROP TABLE IF EXISTS Students;

-- Tạo bảng Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,    -- Mã sinh viên là khóa chính
    Name VARCHAR(100),            -- Tên sinh viên
    Age INT,                      -- Tuổi
    Major VARCHAR(100)            -- Chuyên ngành
);

-- Thêm 3 sinh viên mới vào bảng
INSERT INTO Students (StudentID, Name, Age, Major) VALUES 
(1, 'Alice', 20, 'Computer Science'),
(2, 'Bob', 22, 'Mathematics'),
(3, 'Charlie', 21, 'Physics');

DELETE FROM Students
WHERE StudentID = 1;

-- Truy vấn hiển thị kết quả
SELECT * FROM Students;