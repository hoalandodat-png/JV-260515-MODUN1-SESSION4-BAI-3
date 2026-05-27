
CREATE SCHEMA qltapthe;

CREATE TABLE qltapthe.students(
                                    id SERIAL PRIMARY KEY,
                                    full_name VARCHAR(100),
                                    gender VARCHAR(10),
                                    birth_year INT,
                                    major VARCHAR(50),
                                    gpa DECIMAL(3,2)
);
-- Cách 1 Bỏ qua các dòng bị trùng (Dùng ON CONFLICT)
INSERT INTO qltapthe.students(id, full_name, gender, birth_year, major, gpa)
VALUES ('1','Nguyễn Văn A','Nam','2002','CNTT','3.6'),
       ('2','Trần Thị Bích Ngọc','Nữ','2001','Kinh tế','3.2'),
       ('3','Lê Quốc Cường','Nam','2003','CNTT','2.7'),
       ('4','Phạm Minh Anh','Nữ','2000','Luật','3.9'),
       ('5','Nguyễn Văn A','Nam','2002','CNTT','3.6'),
       ('6','Lưu Đức Tài',NULL,'2004','Cơ khí',NULL),
       ('7','Võ Thị Thu Hằng','Nữ','2001','CNTT','3.0'),
ON CONFLICT (id) DO NOTHING;
-- Dọn sạch dữ liệu cũ trong bảng
TRUNCATE TABLE qltapthe.students;

-- Sau đó chạy lại nguyên văn câu lệnh INSERT của bạn
INSERT INTO qltapthe.students(id, full_name, gender, birth_year, major, gpa)
VALUES ('1','Nguyễn Văn A','Nam','2002','CNTT','3.6'),
       ('2','Trần Thị Bích Ngọc','Nữ','2001','Kinh tế','3.2'),
       ('3','Lê Quốc Cường','Nam','2003','CNTT','2.7'),
       ('4','Phạm Minh Anh','Nữ','2000','Luật','3.9'),
       ('5','Nguyễn Văn A','Nam','2002','CNTT','3.6'),
       ('6','Lưu Đức Tài',NULL,'2004','Cơ khí',NULL),
       ('7','Võ Thị Thu Hằng','Nữ','2001','CNTT','3.0');
-- Thêm sinh viên “Phan Hoàng Nam”, giới tính Nam, sinh năm 2003, ngành CNTT, GPA 3.8
INSERT INTO qltapthe.students(id, full_name, gender, birth_year, major, gpa)
VALUES ('8','Phan Hoàng Nam','Nam','2003','CNTT','3.8');

-- Cập nhật dữ liệu: Sinh viên “Lê Quốc Cường” vừa cải thiện học lực, cập nhật gpa = 3.4
UPDATE qltapthe.students
SET gpa = '3.4'
WHERE full_name = 'Lê Quốc Cường';

-- Xóa dữ liệu: Xóa tất cả sinh viên có gpa IS NULL
DELETE FROM qltapthe.students
WHERE gpa IS NULL;

-- Truy vấn cơ bản: Hiển thị sinh viên ngành CNTT có gpa >= 3.0, chỉ lấy 3 kết quả đầu tiên
SELECT *
FROM qltapthe.students
WHERE qltapthe.students.major = 'CNTT'
  AND qltapthe.students.gpa >= '3.0'
LIMIT 3;

-- Loại bỏ trùng lặp: Liệt kê danh sách ngành học duy nhất
SELECT DISTINCT qltapthe.students.major
FROM qltapthe.students;

-- Sắp xếp: Hiển thị sinh viên ngành CNTT, sắp xếp giảm dần theo GPA, sau đó tăng dần theo tên
SELECT *
FROM qltapthe.students
WHERE qltapthe.students.major = 'CNTT'
ORDER BY qltapthe.students.gpa DESC,
        qltapthe.students.full_name ASC;

-- Tìm kiếm: Tìm sinh viên có tên bắt đầu bằng “Nguyễn”
SELECT *
FROM qltapthe.students
WHERE qltapthe.students.full_name LIKE 'Nguyễn%';

-- Khoảng giá trị: Hiển thị sinh viên có năm sinh từ 2001 đến 2003
SELECT *
FROM qltapthe.students
WHERE qltapthe.students.birth_year BETWEEN '2001' AND '2003';

```