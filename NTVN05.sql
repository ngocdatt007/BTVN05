-- ============================
-- BÀI 1: TẠO CƠ SỞ DỮ LIỆU VÀ BẢNG
-- ============================

-- Tạo cơ sở dữ liệu
CREATE DATABASE IF NOT EXISTS CompanyDB;

-- Sử dụng cơ sở dữ liệu
USE CompanyDB;

-- Tạo bảng Employees
CREATE TABLE IF NOT EXISTS Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- ============================
-- BÀI 2: THÊM DỮ LIỆU NHÂN VIÊN BAN ĐẦU
-- ============================

INSERT INTO Employees (FirstName, LastName, HireDate, Salary)
VALUES 
('Nguyen', 'An', '2020-01-15', 4500),
('Tran', 'Binh', '2019-03-10', 5200),
('Le', 'Cuong', '2021-06-20', 4800);

-- Kiểm tra dữ liệu sau khi thêm
SELECT * FROM Employees;

-- ============================
-- BÀI 3: CẬP NHẬT THÔNG TIN NHÂN VIÊN
-- ============================

-- Cập nhật lương của nhân viên có EmployeeID = 2 thành 4800
UPDATE Employees
SET Salary = 4800
WHERE EmployeeID = 2;

-- Cập nhật ngày tuyển dụng của nhân viên có EmployeeID = 3
UPDATE Employees
SET HireDate = '2022-01-05'
WHERE EmployeeID = 3;

-- Kiểm tra kết quả cập nhật
SELECT * FROM Employees;

-- ============================
-- BÀI 4: THÊM NHÂN VIÊN MỚI SAU CẬP NHẬT
-- ============================

INSERT INTO Employees (FirstName, LastName, HireDate, Salary)
VALUES
('Pham', 'Dung', '2023-07-12', 6000),
('Hoang', 'Giang', '2022-09-30', 4900);

-- Kiểm tra dữ liệu sau khi thêm mới
SELECT * FROM Employees;

-- ============================
-- BÀI 5: XÓA NHÂN VIÊN NGHỈ VIỆC / LƯƠNG THẤP
-- ============================

-- Xóa nhân viên có EmployeeID = 1
DELETE FROM Employees
WHERE EmployeeID = 1;

-- Xóa tất cả nhân viên có lương < 5000
DELETE FROM Employees
WHERE Salary < 5000;

-- Kiểm tra lại dữ liệu sau khi xóa
SELECT * FROM Employees;

