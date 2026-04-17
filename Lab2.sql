-- a) Tạo Database có tên QLBongDa.  
USE master;
GO

IF DB_ID('QLBongDa') IS NOT NULL
BEGIN
    ALTER DATABASE QLBongDa SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE QLBongDa;
END
GO

CREATE DATABASE QLBongDa;
GO

USE QLBongDa;
GO

-- b) Tạo mới các Table CAUTHU, QUOCGIA, CAULACBO, TINH, HUANLUYENVIEN, 
-- SANVD, HLV_CLB,  TRANDAU, BANGXH như mô tả trên.
CREATE TABLE QUOCGIA (
    MAQG VARCHAR(5) PRIMARY KEY,
    TENQG NVARCHAR(60) NOT NULL
);

CREATE TABLE TINH (
    MATINH VARCHAR(5) PRIMARY KEY,
    TENTINH NVARCHAR(100) NOT NULL
);

CREATE TABLE SANVD (
    MASAN VARCHAR(5) PRIMARY KEY,
    TENSAN NVARCHAR(100) NOT NULL,
    DIACHI NVARCHAR(200)
);

CREATE TABLE CAULACBO (
    MACLB VARCHAR(5) PRIMARY KEY,
    TENCLB NVARCHAR(100) NOT NULL,
    MASAN VARCHAR(5) NOT NULL,
    MATINH VARCHAR(5) NOT NULL,
    FOREIGN KEY (MASAN) REFERENCES SANVD(MASAN),
    FOREIGN KEY (MATINH) REFERENCES TINH(MATINH)
);

CREATE TABLE CAUTHU (
    MACT NUMERIC IDENTITY(1,1) PRIMARY KEY,
    HOTEN NVARCHAR(100) NOT NULL,
    VITRI NVARCHAR(20) NOT NULL,
    NGAYSINH DATETIME,
    DIACHI NVARCHAR(200),
    MACLB VARCHAR(5) NOT NULL,
    MAQG VARCHAR(5) NOT NULL,
    SO INT NOT NULL,
    FOREIGN KEY (MACLB) REFERENCES CAULACBO(MACLB),
    FOREIGN KEY (MAQG) REFERENCES QUOCGIA(MAQG)
);

CREATE TABLE HUANLUYENVIEN (
    MAHLV VARCHAR(5) PRIMARY KEY,
    TENHLV NVARCHAR(100) NOT NULL,
    NGAYSINH DATETIME,
    DIACHI NVARCHAR(200),
    DIENTHOAI NVARCHAR(20),
    MAQG VARCHAR(5) NOT NULL,
    FOREIGN KEY (MAQG) REFERENCES QUOCGIA(MAQG)
);

CREATE TABLE HLV_CLB (
    MAHLV VARCHAR(5),
    MACLB VARCHAR(5),
    VAITRO NVARCHAR(100) NOT NULL,
    PRIMARY KEY (MAHLV, MACLB),
    FOREIGN KEY (MAHLV) REFERENCES HUANLUYENVIEN(MAHLV),
    FOREIGN KEY (MACLB) REFERENCES CAULACBO(MACLB)
);

CREATE TABLE TRANDAU (
    MATRAN NUMERIC IDENTITY(1,1) PRIMARY KEY,
    NAM INT NOT NULL,
    VONG INT NOT NULL,
    NGAYTD DATETIME NOT NULL,
    MACLB1 VARCHAR(5) NOT NULL,
    MACLB2 VARCHAR(5) NOT NULL,
    MASAN VARCHAR(5) NOT NULL,
    KETQUA VARCHAR(5) NOT NULL,
    FOREIGN KEY (MACLB1) REFERENCES CAULACBO(MACLB),
    FOREIGN KEY (MACLB2) REFERENCES CAULACBO(MACLB),
    FOREIGN KEY (MASAN) REFERENCES SANVD(MASAN)
);

CREATE TABLE BANGXH (
    MACLB VARCHAR(5),
    NAM INT,
    VONG INT,
    SOTRAN INT NOT NULL,
    THANG INT NOT NULL,
    HOA INT NOT NULL,
    THUA INT NOT NULL,
    HIEUSO VARCHAR(5) NOT NULL,
    DIEM INT NOT NULL,
    HANG INT NOT NULL,
    PRIMARY KEY (MACLB, NAM, VONG),
    FOREIGN KEY (MACLB) REFERENCES CAULACBO(MACLB)
);
GO

-- c) Nhập liệu cho các Table trên. 
INSERT INTO QUOCGIA (MAQG, TENQG) VALUES
('VN', N'Việt Nam'),
('ANH', N'Anh Quốc'),
('TBN', N'Tây Ban Nha'),
('BDN', N'Bồ Đào Nha'),
('BRA', N'Brazil'),
('ITA', N'Ý'),
('THA', N'Thái Lan');

INSERT INTO TINH (MATINH, TENTINH) VALUES
('BD', N'Bình Dương'),
('GL', N'Gia Lai'),
('DN', N'Đà Nẵng'),
('KH', N'Khánh Hòa'),
('PY', N'Phú Yên'),
('LA', N'Long An');

INSERT INTO SANVD (MASAN, TENSAN, DIACHI) VALUES
('GD', N'Gò Đậu', N'123 QL1, TX Thủ Dầu Một, Bình Dương'),
('PL', N'Pleiku', N'22 Hồ Tùng Mậu, Thống Nhất, Thị xã Pleiku, Gia Lai'),
('CL', N'Chi Lăng', N'127 Võ Văn Tần, Đà Nẵng'),
('NT', N'Nha Trang', N'128 Phan Chu Trinh, Nha Trang, Khánh Hòa'),
('TH', N'Tuy Hòa', N'57 Trường Chinh, Tuy Hòa, Phú Yên'),
('LA', N'Long An', N'102 Hùng Vương, Tp Tân An, Long An');

INSERT INTO CAULACBO (MACLB, TENCLB, MASAN, MATINH) VALUES
('BBD', N'BECAMEX BÌNH DƯƠNG', 'GD', 'BD'),
('HAGL', N'HOÀNG ANH GIA LAI', 'PL', 'GL'),
('SDN', N'SHB ĐÀ NẴNG', 'CL', 'DN'),
('KKH', N'KHATOCO KHÁNH HÒA', 'NT', 'KH'),
('TPY', N'THÉP PHÚ YÊN', 'TH', 'PY'),
('GDT', N'GẠCH ĐỒNG TÂM LONG AN', 'LA', 'LA');

INSERT INTO CAUTHU (HOTEN, VITRI, NGAYSINH, DIACHI, MACLB, MAQG, SO) VALUES
(N'Nguyễn Vũ Phong', N'Tiền vệ', CONVERT(DATETIME, '20/02/1990', 103), NULL, 'BBD', 'VN', 17),
(N'Nguyễn Công Vinh', N'Tiền đạo', CONVERT(DATETIME, '10/03/1992', 103), NULL, 'HAGL', 'VN', 9),
(N'Trần Tấn Tài', N'Tiền vệ', CONVERT(DATETIME, '12/11/1989', 103), NULL, 'BBD', 'VN', 8),
(N'Phan Hồng Sơn', N'Thủ môn', CONVERT(DATETIME, '10/06/1991', 103), NULL, 'HAGL', 'VN', 1),
(N'Ronaldo', N'Tiền vệ', CONVERT(DATETIME, '12/12/1989', 103), NULL, 'SDN', 'BRA', 7),
(N'Robinho', N'Tiền vệ', CONVERT(DATETIME, '12/10/1989', 103), NULL, 'SDN', 'BRA', 8),
(N'Vidic', N'Hậu vệ', CONVERT(DATETIME, '15/10/1987', 103), NULL, 'HAGL', 'ANH', 3),
(N'Trần Văn Santos', N'Thủ môn', CONVERT(DATETIME, '21/10/1990', 103), NULL, 'BBD', 'BRA', 1),
(N'Nguyễn Trường Sơn', N'Hậu vệ', CONVERT(DATETIME, '26/08/1993', 103), NULL, 'BBD', 'VN', 4);

INSERT INTO HUANLUYENVIEN (MAHLV, TENHLV, NGAYSINH, DIACHI, DIENTHOAI, MAQG) VALUES
('HLV01', N'Vital', CONVERT(DATETIME, '15/10/1955', 103), NULL, '0918011075', 'BDN'),
('HLV02', N'Lê Huỳnh Đức', CONVERT(DATETIME, '20/05/1972', 103), NULL, '01223456789', 'VN'),
('HLV03', N'Kiatisuk', CONVERT(DATETIME, '11/12/1970', 103), NULL, '01990123456', 'THA'),
('HLV04', N'Hoàng Anh Tuấn', CONVERT(DATETIME, '10/06/1970', 103), NULL, '0989112233', 'VN'),
('HLV05', N'Trần Công Minh', CONVERT(DATETIME, '07/07/1973', 103), NULL, '0909099990', 'VN'),
('HLV06', N'Trần Văn Phúc', CONVERT(DATETIME, '02/03/1965', 103), NULL, '01650101234', 'VN');

INSERT INTO HLV_CLB (MAHLV, MACLB, VAITRO) VALUES
('HLV01', 'BBD', N'HLV Chính'),
('HLV02', 'SDN', N'HLV Chính'),
('HLV03', 'HAGL', N'HLV Chính'),
('HLV04', 'KKH', N'HLV Chính'),
('HLV05', 'GDT', N'HLV Chính'),
('HLV06', 'BBD', N'HLV thủ môn');

INSERT INTO TRANDAU (NAM, VONG, NGAYTD, MACLB1, MACLB2, MASAN, KETQUA) VALUES
(2009, 1, CONVERT(DATETIME, '07/02/2009', 103), 'BBD', 'SDN', 'GD', '3-0'),
(2009, 1, CONVERT(DATETIME, '07/02/2009', 103), 'KKH', 'GDT', 'NT', '1-1'),
(2009, 2, CONVERT(DATETIME, '16/02/2009', 103), 'SDN', 'KKH', 'CL', '2-2'),
(2009, 2, CONVERT(DATETIME, '16/02/2009', 103), 'TPY', 'BBD', 'TH', '5-0'),
(2009, 3, CONVERT(DATETIME, '01/03/2009', 103), 'TPY', 'GDT', 'TH', '0-2'),
(2009, 3, CONVERT(DATETIME, '01/03/2009', 103), 'KKH', 'BBD', 'NT', '0-1'),
(2009, 4, CONVERT(DATETIME, '07/03/2009', 103), 'KKH', 'TPY', 'NT', '1-0'),
(2009, 4, CONVERT(DATETIME, '07/03/2009', 103), 'BBD', 'GDT', 'GD', '2-2');

INSERT INTO BANGXH (MACLB, NAM, VONG, SOTRAN, THANG, HOA, THUA, HIEUSO, DIEM, HANG) VALUES
('BBD', 2009, 1, 1, 1, 0, 0, '3-0', 3, 1),
('KKH', 2009, 1, 1, 0, 1, 0, '1-1', 1, 2),
('GDT', 2009, 1, 1, 0, 1, 0, '1-1', 1, 3),
('TPY', 2009, 1, 0, 0, 0, 0, '0-0', 0, 4),
('SDN', 2009, 1, 1, 0, 0, 1, '0-3', 0, 5),
('TPY', 2009, 2, 1, 1, 0, 0, '5-0', 3, 1),
('BBD', 2009, 2, 2, 1, 0, 1, '3-5', 3, 2),
('KKH', 2009, 2, 2, 0, 2, 0, '3-3', 2, 3),
('GDT', 2009, 2, 1, 0, 1, 0, '1-1', 1, 4),
('SDN', 2009, 2, 2, 1, 1, 0, '2-5', 1, 5),
('BBD', 2009, 3, 3, 2, 0, 1, '4-5', 6, 1),
('GDT', 2009, 3, 2, 1, 1, 0, '3-1', 4, 2),
('TPY', 2009, 3, 2, 1, 0, 1, '5-2', 3, 3),
('KKH', 2009, 3, 3, 0, 2, 1, '3-4', 2, 4),
('SDN', 2009, 3, 2, 1, 1, 0, '2-5', 1, 5),
('BBD', 2009, 4, 4, 2, 1, 1, '6-7', 7, 1),
('GDT', 2009, 4, 3, 1, 2, 0, '5-1', 5, 2),
('KKH', 2009, 4, 4, 1, 2, 1, '4-4', 5, 3),
('TPY', 2009, 4, 3, 1, 0, 2, '5-3', 3, 4),
('SDN', 2009, 4, 2, 1, 1, 0, '2-5', 1, 5);
GO

-------------------------------------------------------------------------
-- CÂU D: TẠO USER VÀ PHÂN QUYỀN
-------------------------------------------------------------------------
-- d) Tạo user và phân quyền cho các user truy xuất CSDL QLBongDa và các thành phần cơ sở dữ liệu:
-- =========================== TẠO TÀI KHOẢN ĐĂNG NHẬP ===========================
USE MASTER
GO
-- 1. BDAdmin
CREATE LOGIN BDAdmin WITH PASSWORD = '123', CHECK_POLICY = OFF;

-- 2. BDBK
CREATE LOGIN BDBK WITH PASSWORD = '123', CHECK_POLICY = OFF;

-- 3. BDRead
CREATE LOGIN BDRead WITH PASSWORD = '123', CHECK_POLICY = OFF;

-- 4. BDU01
CREATE LOGIN BDU01 WITH PASSWORD = '123', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF;

-- 5. BDU02
CREATE LOGIN BDU02 WITH PASSWORD = '123', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF;

-- 6. BDU03
CREATE LOGIN BDU03 WITH PASSWORD = '123', CHECK_POLICY = OFF;

-- 7. BDU04
CREATE LOGIN BDU04 WITH PASSWORD = '123', CHECK_POLICY = OFF;

-- 8. BDProfile
CREATE LOGIN BDProfile WITH PASSWORD = '123', CHECK_POLICY = OFF;

-- =========================== TẠO USER TRONG DATABASE ===========================
USE QLBongDa;
GO

CREATE USER BDAdmin FOR LOGIN BDAdmin;
CREATE USER BDBK FOR LOGIN BDBK;
CREATE USER BDRead FOR LOGIN BDRead;
CREATE USER BDU01 FOR LOGIN BDU01;
CREATE USER BDU02 FOR LOGIN BDU02;
CREATE USER BDU03 FOR LOGIN BDU03;
CREATE USER BDU04 FOR LOGIN BDU04;
CREATE USER BDProfile FOR LOGIN BDProfile;

-- =========================== PHÂN QUYỀN ===========================
-- 1. BDAdmin: Được toàn quyền trên CSDL QLBongDa
ALTER ROLE db_owner ADD MEMBER BDAdmin;

-- 2. BDBK: Được phép backup CSDL QLBongDa
ALTER ROLE db_backupoperator ADD MEMBER BDBK;

-- 3. BDRead: Chỉ được phép xem dữ liệu trong CSDL QLBongDa
ALTER ROLE db_datareader ADD MEMBER BDRead;

-- 4. Cấp quyền CREATE TABLE cho BDU01 được phép thêm mới table
GRANT ALTER ON SCHEMA::dbo TO BDU01;
GRANT CREATE TABLE TO BDU01;

-- 5. Cấp quyền CREATE TABLE cho BDU02 được phép cập nhật các table, không được phép thêm mới hoặc xóa table.
GRANT SELECT, UPDATE ON SCHEMA::dbo TO BDU02;

-- 6. BDU03: Chỉ được phép thao tác table CauLacBo, không được phép thao tác các table khác.
GRANT SELECT, INSERT, UPDATE, DELETE ON CAULACBO TO BDU03;

-- 7. BDU04 Chỉ được phép thao tác table CAUTHU, trong đó
--- Không được phép xem cột ngày sinh (NGAYSINH)
--- Không được phép chỉnh sửa giá trị trong cột Vị trí (VITRI)
--- Không được phép thao tác các table khác.
GRANT SELECT, INSERT, UPDATE, DELETE ON CAUTHU TO BDU04;
DENY SELECT ON CAUTHU (NGAYSINH) TO BDU04;
DENY UPDATE ON CAUTHU (VITRI) TO BDU04; 

-- 8. BDProfile Được phép thao tác SQL Profile
USE master;
GO
GRANT ALTER TRACE TO BDProfile;
GO

-------------------------------------------------------------------------
-- CÂU E: TẠO STORED PROCEDURE THƯỜNG
-------------------------------------------------------------------------
--e) Tạo stored procedure với yêu cầu cho biết mã số, họ tên, ngày sinh, địa chỉ và vị trí
--của các cầu thủ thuộc đội bóng “SHB Đà Nẵng” và tên quốc tịch = “Brazil”, trong đó
--tên đội bóng/câu lạc bộ và tên quốc tịch/quốc gia là 2 tham số của stored procedure.
--i) Tên stored procedure: SP_SEL_NO_ENCRYPT
--ii) Danh sách tham số: @TenCLB, @TenQG
GO
CREATE PROCEDURE SP_SEL_NO_ENCRYPT
    @TenCLB NVARCHAR(100),
    @TenQG NVARCHAR(60)
AS
BEGIN
    SELECT ct.MACT, ct.HOTEN, ct.NGAYSINH, ct.DIACHI, ct.VITRI
    FROM CAUTHU ct
    JOIN CAULACBO clb ON ct.MACLB = clb.MACLB
    JOIN QUOCGIA qg ON ct.MAQG = qg.MAQG
    WHERE clb.TENCLB = @TenCLB
      AND qg.TENQG = @TenQG;
END;
GO

-------------------------------------------------------------------------
-- CÂU F: TẠO STORED PROCEDURE ĐƯỢC MÃ HOÁ
-------------------------------------------------------------------------
--f) Tạo stored procedure với yêu cầu như câu e, với nội dung stored được mã hóa.
--i) Tên stored procedure: SP_SEL_ENCRYPT
--ii) Danh sách tham số: @TenCLB, @TenQG
GO
CREATE PROCEDURE SP_SEL_ENCRYPT
    @TenCLB NVARCHAR(100),
    @TenQG NVARCHAR(60)
WITH ENCRYPTION
AS
BEGIN
    SELECT ct.MACT, ct.HOTEN, ct.NGAYSINH, ct.DIACHI, ct.VITRI
    FROM CAUTHU ct
    JOIN CAULACBO clb ON ct.MACLB = clb.MACLB
    JOIN QUOCGIA qg ON ct.MAQG = qg.MAQG
    WHERE clb.TENCLB = @TenCLB
      AND qg.TENQG = @TenQG;
END;
GO

-------------------------------------------------------------------------
-- CÂU G: THỰC THI STORED PROCEDURE
-------------------------------------------------------------------------
--g) Thực thi 2 stored procedure trên với tham số truyền vào @TenCLB = “SHB Đà Nẵng” và @TenQG = “Brazil”
--xem kết quả và nhận xét.
EXEC SP_SEL_NO_ENCRYPT N'SHB Đà Nẵng', N'Brazil';
EXEC SP_SEL_ENCRYPT N'SHB Đà Nẵng', N'Brazil';

-------------------------------------------------------------------------
-- CÂU H: TRẢ LỜI CÂU HỎI
-------------------------------------------------------------------------
--h) Giả sử trong CSDL có 100 stored procedure, có cách nào để Encrypt toàn bộ 100 stored
--procedure trước khi cài đặt cho khách hàng không? Nếu có, hãy mô tả các bước thực hiện.


-------------------------------------------------------------------------
-- CÂU I: TẠO VÀ PHÂN QUYỀN TRÊN VIEWS
-------------------------------------------------------------------------
USE QLBongDa;
GO
-- =========================== TẠO VIEW ===========================
-- 1. Cho biết mã số, họ tên, ngày sinh, địa chỉ và vị trí của các cầu thủ thuộc đội 
-- bóng “SHB Đà Nẵng” có quốc tịch “Brazil”. 
CREATE OR ALTER VIEW vCau1 
AS
SELECT 
    CT.MACT, CT.HOTEN, CT.NGAYSINH, CT.DIACHI, CT.VITRI
FROM CAUTHU CT
        INNER JOIN CAULACBO CLB ON CT.MACLB = CLB.MACLB
        INNER JOIN QUOCGIA QG ON CT.MAQG = QG.MAQG
WHERE CLB.TENCLB = N'SHB ĐÀ NẴNG' AND QG.TENQG = N'Brazil';
GO

-- 2. Cho biết kết quả (MATRAN, NGAYTD, TENSAN, TENCLB1, TENCLB2, 
-- KETQUA)  các trận đấu vòng 3 của mùa bóng năm 2009. 
CREATE OR ALTER VIEW vCau2 
AS
SELECT 
    TD.MATRAN, TD.NGAYTD, S.TENSAN, 
    CLB1.TENCLB AS TENCLB1, CLB2.TENCLB AS TENCLB2, TD.KETQUA
FROM TRANDAU TD
        INNER JOIN SANVD S ON TD.MASAN = S.MASAN
        INNER JOIN CAULACBO CLB1 ON TD.MACLB1 = CLB1.MACLB
        INNER JOIN CAULACBO CLB2 ON TD.MACLB2 = CLB2.MACLB
WHERE TD.VONG = 3 AND TD.NAM = 2009;
GO

-- 3. Cho biết mã huấn luyện viên, họ tên, ngày sinh, địa chỉ, vai trò và tên CLB 
-- đang làm việc của các huấn luyện viên có quốc tịch “Việt Nam”. 
CREATE OR ALTER VIEW vCau3 
AS
SELECT 
    HLV.MAHLV, HLV.TENHLV, HLV.NGAYSINH, HLV.DIACHI, HC.VAITRO, CLB.TENCLB
FROM HUANLUYENVIEN HLV
        INNER JOIN HLV_CLB HC ON HLV.MAHLV = HC.MAHLV
        INNER JOIN CAULACBO CLB ON HC.MACLB = CLB.MACLB
        INNER JOIN QUOCGIA QG ON HLV.MAQG = QG.MAQG
WHERE QG.TENQG = N'Việt Nam';
GO

-- 4. Cho biết mã câu lạc bộ, tên câu lạc bộ, tên sân vận động, địa chỉ và số lượng 
-- cầu thủ nước ngoài (có quốc tịch khác “Việt Nam”) tương ứng của các câu lạc bộ 
-- có nhiều hơn 2 cầu thủ nước ngoài. 
CREATE OR ALTER VIEW vCau4 
AS
SELECT 
    CLB.MACLB, CLB.TENCLB, S.TENSAN, S.DIACHI, COUNT(CT.MACT) AS SoLuongCauThuNN
FROM CAULACBO CLB
        INNER JOIN SANVD S ON CLB.MASAN = S.MASAN
        INNER JOIN CAUTHU CT ON CLB.MACLB = CT.MACLB
        INNER JOIN QUOCGIA QG ON CT.MAQG = QG.MAQG
WHERE QG.TENQG <> N'Việt Nam'
GROUP BY CLB.MACLB, CLB.TENCLB, S.TENSAN, S.DIACHI
HAVING COUNT(CT.MACT) > 2;
GO

-- View 5: Tên tỉnh và số lượng cầu thủ vị trí tiền đạo của các CLB thuộc tỉnh đó
CREATE OR ALTER VIEW vCau5 
AS
SELECT t.TENTINH, COUNT(ct.MACT) AS SoLuongTienDao
FROM TINH t
JOIN CAULACBO clb ON t.MATINH = clb.MATINH
JOIN CAUTHU ct ON clb.MACLB = ct.MACLB
WHERE ct.VITRI = N'Tiền đạo'
GROUP BY t.TENTINH;
GO

-- View 6: Tên CLB và tên tỉnh của CLB đang ở vị trí cao nhất (hạng 1) vòng 3 năm 2009
CREATE OR ALTER VIEW vCau6 
AS
SELECT clb.TENCLB, t.TENTINH
FROM BANGXH bxh
JOIN CAULACBO clb ON bxh.MACLB = clb.MACLB
JOIN TINH t ON clb.MATINH = t.MATINH
WHERE bxh.VONG = 3 AND bxh.NAM = 2009 AND bxh.HANG = 1;
GO

-- View 7: Tên HLV đang làm việc tại 1 CLB mà chưa có số điện thoại
CREATE OR ALTER VIEW vCau7 
AS
SELECT hlv.TENHLV
FROM HUANLUYENVIEN hlv
JOIN HLV_CLB hc ON hlv.MAHLV = hc.MAHLV
WHERE hlv.DIENTHOAI IS NULL OR hlv.DIENTHOAI = '';
GO

-- Xem lại View 8: HLV quốc tịch Việt Nam chưa làm việc tại bất kỳ CLB nào
CREATE OR ALTER VIEW vCau8 AS
SELECT *
FROM HUANLUYENVIEN HLV
WHERE HLV.MAQG = 'VN' 
AND NOT EXISTS (SELECT * FROM HLV_CLB CLB WHERE HLV.MAHLV=CLB.MAHLV)
GO

-- View 9: Danh sách trận đấu của CLB xếp hạng cao nhất (hạng 1) tính đến hết vòng 3 năm 2009
CREATE OR ALTER VIEW vCau9 AS
SELECT td.NGAYTD, s.TENSAN, clb1.TENCLB AS TENCLB1, clb2.TENCLB AS TENCLB2, td.KETQUA
FROM TRANDAU td
JOIN SANVD s ON td.MASAN = s.MASAN
JOIN CAULACBO clb1 ON td.MACLB1 = clb1.MACLB
JOIN CAULACBO clb2 ON td.MACLB2 = clb2.MACLB
WHERE td.MACLB1 = (SELECT MACLB FROM BANGXH WHERE VONG = 3 AND NAM = 2009 AND HANG = 1)
   OR td.MACLB2 = (SELECT MACLB FROM BANGXH WHERE VONG = 3 AND NAM = 2009 AND HANG = 1);
GO

-- View 10: Danh sách trận đấu của CLB xếp hạng thấp nhất (hạng cao nhất trong bảng) vòng 3 năm 2009
CREATE OR ALTER VIEW vCau10 AS
SELECT td.NGAYTD, s.TENSAN, clb1.TENCLB AS TENCLB1, clb2.TENCLB AS TENCLB2, td.KETQUA
FROM TRANDAU td
JOIN SANVD s ON td.MASAN = s.MASAN
JOIN CAULACBO clb1 ON td.MACLB1 = clb1.MACLB
JOIN CAULACBO clb2 ON td.MACLB2 = clb2.MACLB
WHERE td.MACLB1 = (SELECT TOP 1 MACLB FROM BANGXH WHERE VONG = 3 AND NAM = 2009 ORDER BY HANG DESC)
   OR td.MACLB2 = (SELECT TOP 1 MACLB FROM BANGXH WHERE VONG = 3 AND NAM = 2009 ORDER BY HANG DESC);
GO

-- =========================== PHÂN QUYỀN ===========================
-- BDRead: Được phép truy xuất tất cả các View
GRANT SELECT ON vCau1 TO BDRead;
GRANT SELECT ON vCau2 TO BDRead;
GRANT SELECT ON vCau3 TO BDRead;
GRANT SELECT ON vCau4 TO BDRead;
GRANT SELECT ON vCau5 TO BDRead;
GRANT SELECT ON vCau6 TO BDRead;
GRANT SELECT ON vCau7 TO BDRead;
GRANT SELECT ON vCau8 TO BDRead;
GRANT SELECT ON vCau9 TO BDRead;
GRANT SELECT ON vCau10 TO BDRead;

-- BDU01: Chỉ được phép truy xuất các View vCau5 đến vCau10
GRANT SELECT ON vCau5 TO BDU01;
GRANT SELECT ON vCau6 TO BDU01;
GRANT SELECT ON vCau7 TO BDU01;
GRANT SELECT ON vCau8 TO BDU01;
GRANT SELECT ON vCau9 TO BDU01;
GRANT SELECT ON vCau10 TO BDU01;

-- BDU03: Được phép truy xuất view vCau1, vCau2, vCau3, vCau4
GRANT SELECT ON vCau1 TO BDU03;
GRANT SELECT ON vCau2 TO BDU03;
GRANT SELECT ON vCau3 TO BDU03;
GRANT SELECT ON vCau4 TO BDU03;

-- BDU04: Được phép truy xuất view vCau1, vCau2, vCau3, vCau4
GRANT SELECT ON vCau1 TO BDU04;
GRANT SELECT ON vCau2 TO BDU04;
GRANT SELECT ON vCau3 TO BDU04;
GRANT SELECT ON vCau4 TO BDU04;
GO

-------------------------------------------------------------------------
-- CÂU J: TẠO VÀ PHÂN QUYỀN TRÊN STORED PROCEDURES
-------------------------------------------------------------------------
-- =========================== PHÂN QUYỀN ===========================
-- 1. Cho biết mã số, họ tên, ngày sinh, địa chỉ và vị trí của các cầu thủ thuộc đội 
-- bóng “SHB Đà Nẵng” có quốc tịch “Brazil”. 

USE QLBongDa;
GO
REVERT; -- Chạy lệnh này nhiều lần cho đến khi trở về quyền gốc (dbo/sa)
GO
CREATE OR ALTER PROCEDURE SPCau1 
    @TenCLB NVARCHAR(100), 
    @QuocTich NVARCHAR(60)
AS
BEGIN
    SELECT CT.MACT, CT.HOTEN, CT.NGAYSINH, CT.DIACHI, CT.VITRI
    FROM CAUTHU CT
    INNER JOIN CAULACBO CLB ON CT.MACLB = CLB.MACLB
    INNER JOIN QUOCGIA QG ON CT.MAQG = QG.MAQG
    WHERE CLB.TENCLB = @TenCLB AND QG.TENQG = @QuocTich;
END;
GO

-- 2. Cho biết kết quả (MATRAN, NGAYTD, TENSAN, TENCLB1, TENCLB2, 
-- KETQUA)  các trận đấu vòng 3 của mùa bóng năm 2009. 
CREATE OR ALTER PROCEDURE SPCau2 
    @Vong INT, 
    @Nam INT
AS
BEGIN
    SELECT TD.MATRAN, TD.NGAYTD, S.TENSAN, 
           CLB1.TENCLB AS TENCLB1, CLB2.TENCLB AS TENCLB2, TD.KETQUA
    FROM TRANDAU TD
    INNER JOIN SANVD S ON TD.MASAN = S.MASAN
    INNER JOIN CAULACBO CLB1 ON TD.MACLB1 = CLB1.MACLB
    INNER JOIN CAULACBO CLB2 ON TD.MACLB2 = CLB2.MACLB
    WHERE TD.VONG = @Vong AND TD.NAM = @Nam;
END;
GO

-- 3. Cho biết mã huấn luyện viên, họ tên, ngày sinh, địa chỉ, vai trò và tên CLB 
-- đang làm việc của các huấn luyện viên có quốc tịch “Việt Nam”. 
CREATE OR ALTER PROCEDURE SPCau3 
    @QuocTich NVARCHAR(60)
AS
BEGIN
    SELECT HLV.MAHLV, HLV.TENHLV, HLV.NGAYSINH, HLV.DIACHI, HC.VAITRO, CLB.TENCLB
    FROM HUANLUYENVIEN HLV
    INNER JOIN HLV_CLB HC ON HLV.MAHLV = HC.MAHLV
    INNER JOIN CAULACBO CLB ON HC.MACLB = CLB.MACLB
    INNER JOIN QUOCGIA QG ON HLV.MAQG = QG.MAQG
    WHERE QG.TENQG = @QuocTich;
END;
GO

-- 4. Cho biết mã câu lạc bộ, tên câu lạc bộ, tên sân vận động, địa chỉ và số lượng 
-- cầu thủ nước ngoài (có quốc tịch khác “Việt Nam”) tương ứng của các câu lạc bộ 
-- có nhiều hơn 2 cầu thủ nước ngoài.
CREATE OR ALTER PROCEDURE SPCau4 
    @QuocTich NVARCHAR(60), 
    @SoLuongMin INT
AS
BEGIN
    SELECT CLB.MACLB, CLB.TENCLB, S.TENSAN, S.DIACHI, COUNT(CT.MACT) AS SoLuongCauThuNN
    FROM CAULACBO CLB
    INNER JOIN SANVD S ON CLB.MASAN = S.MASAN
    INNER JOIN CAUTHU CT ON CLB.MACLB = CT.MACLB
    INNER JOIN QUOCGIA QG ON CT.MAQG = QG.MAQG
    WHERE QG.TENQG <> @QuocTich
    GROUP BY CLB.MACLB, CLB.TENCLB, S.TENSAN, S.DIACHI
    HAVING COUNT(CT.MACT) > @SoLuongMin;
END;
GO

-- SP 5: Tham số @ViTri, @TenTinh
CREATE OR ALTER PROCEDURE SPCau5 @ViTri NVARCHAR(20), @TenTinh NVARCHAR(100)
AS
BEGIN
    SELECT t.TENTINH, COUNT(ct.MACT) AS SoLuong
    FROM TINH t
    JOIN CAULACBO clb ON t.MATINH = clb.MATINH
    JOIN CAUTHU ct ON clb.MACLB = ct.MACLB
    WHERE ct.VITRI = @ViTri AND t.TENTINH = @TenTinh
    GROUP BY t.TENTINH;
END;
GO

-- SP 6: Tham số @Vong, @Nam, @Hang
GO
CREATE OR ALTER PROCEDURE SPCau6 (@vong INT, @nam INT)
AS
BEGIN
    SELECT 
        CLB.TENCLB, T.TENTINH
    FROM BANGXH BXH
    JOIN CAULACBO CLB ON BXH.MACLB = CLB.MACLB
    JOIN TINH T ON CLB.MATINH = T.MATINH
    WHERE BXH.VONG = @vong 
      AND BXH.NAM = @nam
      AND BXH.HANG = (
          SELECT MIN(HANG) 
          FROM BANGXH 
          WHERE VONG = @vong AND NAM = @nam
      );
END;
GO

-- SP 7: 
CREATE OR ALTER PROCEDURE SPCau7
AS
BEGIN
    SELECT 
        HLV.TENHLV, HLV_CLB.VAITRO, CLB.TENCLB
    FROM HLV_CLB
				JOIN CAULACBO CLB ON HLV_CLB.MACLB = CLB.MACLB
				JOIN HUANLUYENVIEN HLV ON HLV.MAHLV = HLV_CLB.MAHLV
    WHERE (HLV.DIENTHOAI = '' OR HLV.DIENTHOAI IS NULL ) AND HLV_CLB.VAITRO IS NOT NULL;
END;
GO

-- SP 8: Tham số @TenQG
CREATE OR ALTER PROCEDURE SPCau8 @TenQG NVARCHAR(60)
AS
BEGIN
    SELECT hlv.MAHLV, hlv.TENHLV
    FROM HUANLUYENVIEN hlv
    JOIN QUOCGIA qg ON hlv.MAQG = qg.MAQG
    WHERE qg.TENQG = @TenQG
    AND hlv.MAHLV NOT IN (SELECT MAHLV FROM HLV_CLB);
END;
GO

-- SP 9: Tham số @Vong, @Nam, @Hang
CREATE OR ALTER PROCEDURE SPCau9 @Vong INT, @Nam INT
AS
BEGIN
    SELECT 
        td.NGAYTD, s.TENSAN, clb1.TENCLB AS TENCLB1, clb2.TENCLB AS TENCLB2, td.KETQUA
    FROM TRANDAU td 
        JOIN SANVD s ON s.MASAN = td.MASAN
        JOIN CAULACBO clb1 ON clb1.MACLB = td.MACLB1 
        JOIN CAULACBO clb2 ON clb2.MACLB = td.MACLB2
    WHERE 
        td.MACLB1 IN (
            SELECT MACLB        
            FROM BANGXH
            WHERE VONG = @Vong AND NAM = @Nam AND HANG = 1
        )
        OR td.MACLB2 IN (
            SELECT MACLB        
            FROM BANGXH
            WHERE VONG = @Vong AND NAM = @Nam AND HANG = 1
        );
END;
GO

-- SP 10: Tham số @Vong, @Nam
CREATE OR ALTER PROCEDURE SPCau10 @Vong INT, @Nam INT
AS
BEGIN
    DECLARE @MaCLB VARCHAR(5) = (SELECT TOP 1 MACLB FROM BANGXH WHERE VONG = @Vong AND NAM = @Nam ORDER BY HANG DESC);
    SELECT td.NGAYTD, s.TENSAN, clb1.TENCLB, clb2.TENCLB, td.KETQUA
    FROM TRANDAU td
		JOIN SANVD s ON td.MASAN = s.MASAN
		JOIN CAULACBO clb1 ON td.MACLB1 = clb1.MACLB
		JOIN CAULACBO clb2 ON td.MACLB2 = clb2.MACLB
    WHERE td.MACLB1 = @MaCLB OR td.MACLB2 = @MaCLB;
END;
GO

-- =========================== PHÂN QUYỀN ===========================
-- BDRead: Được phép thực thi tất cả các store procedure
GRANT EXECUTE ON OBJECT::SPCau1 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau2 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau3 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau4 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau5 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau6 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau7 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau8 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau9 TO BDRead;
GRANT EXECUTE ON OBJECT::SPCau10 TO BDRead;

-- BDU01: Chỉ được phép thực thi các store procedure SPCau5 đến SPCau10
GRANT EXECUTE ON OBJECT::SPCau5 TO BDU01;
GRANT EXECUTE ON OBJECT::SPCau6 TO BDU01;
GRANT EXECUTE ON OBJECT::SPCau7 TO BDU01;
GRANT EXECUTE ON OBJECT::SPCau8 TO BDU01;
GRANT EXECUTE ON OBJECT::SPCau9 TO BDU01;
GRANT EXECUTE ON OBJECT::SPCau10 TO BDU01;

-- BDU03: Chỉ được phép thực thi các store procedure SPCau1, SPCau2, SPCau3, SPCau4
GRANT EXECUTE ON SPCau1 TO BDU03;
GRANT EXECUTE ON SPCau2 TO BDU03;
GRANT EXECUTE ON SPCau3 TO BDU03;
GRANT EXECUTE ON SPCau4 TO BDU03;

-- BDU04: Chỉ được phép thực thi các store procedure SPCau1, SPCau2, SPCau3, SPCau4
GRANT EXECUTE ON SPCau1 TO BDU04;
GRANT EXECUTE ON SPCau2 TO BDU04;
GRANT EXECUTE ON SPCau3 TO BDU04;
GRANT EXECUTE ON SPCau4 TO BDU04;

-- ============================================ TEST ==============================================

USE QLBongDa;
GO
EXECUTE AS USER = 'BDU01';
SELECT * FROM vCau2;
SELECT * FROM vCau10;
REVERT;
GO

USE QLBongDa;
GO
EXECUTE AS USER = 'BDU01';
EXEC SPCau3 N'Việt Nam';
EXEC SPCau10 3, 2009;
REVERT;
GO

USE QLBongDa
GO
EXECUTE AS USER = 'BDU03'
SELECT * FROM vCau1
SELECT * FROM vCau2
SELECT * FROM vCau3
SELECT * FROM vCau4
REVERT;
GO

REVERT;
REVERT;

USE QLBongDa
GO
EXECUTE AS USER = 'BDU04'
SELECT * FROM vCau1 
SELECT * FROM vCau2 
SELECT * FROM vCau3 
SELECT * FROM vCau4

EXECUTE AS USER = 'BDU04'
EXEC SPCau1 N'SHB Đà Nẵng', 'Brazil' 
EXEC SPCau3 N'Việt Nam' 

