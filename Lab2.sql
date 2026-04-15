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
('HLV06', 'BBD', N'HLV Thủ môn');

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

-- d) Tạo user và phân quyền cho các user truy xuất CSDL QLBongDa và các thành phần cơ sở 
-- dữ liệu theo yêu cầu sau:

-- ===================================== TẠO LOGIN CHO USER =======================================
USE master;
GO

CREATE LOGIN BDU03 WITH PASSWORD = '123', CHECK_POLICY = OFF;
CREATE LOGIN BDU04 WITH PASSWORD = '123', CHECK_POLICY = OFF;
CREATE LOGIN BDProfile WITH PASSWORD = '123', CHECK_POLICY = OFF;

-- ================================== TẠO USER Ở MỨC DATABASE =====================================
USE QLBongDa;
GO

CREATE USER BDU03 FOR LOGIN BDU03;
CREATE USER BDU04 FOR LOGIN BDU04;
CREATE USER BDProfile FOR LOGIN BDProfile;

-- ==================================== PHÂN QUYỀN CHI TIẾT =======================================
-- 6. BDU03: Chỉ thao tác table CAULACBO, không thao tác table khác
GRANT SELECT, INSERT, UPDATE, DELETE ON CAULACBO TO BDU03;

-- 7. BDU04: Chỉ thao tác table CAUTHU (Ẩn ngày sinh, không sửa vị trí)
GRANT SELECT, INSERT, UPDATE, DELETE ON CAUTHU TO BDU04;
DENY SELECT ON CAUTHU (NGAYSINH) TO BDU04;
DENY UPDATE ON CAUTHU (VITRI) TO BDU04;  

-- 8. BDProfile: Được phép thao tác SQL Profile 
-- Quyền này phải cấp ở master
USE master;
GO
GRANT ALTER TRACE TO BDProfile;
GO

USE QLBongDa;
GO
-- i) Tạo và phân quyền trên Views
-- ========================================== TẠO VIEW ============================================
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

-- ========================================= PHÂN QUYỀN ===========================================
-- Phân quyền cho BDU03 được phép truy xuất view vCau1, vCau2, vCau3, vCau4
GRANT SELECT ON vCau1 TO BDU03;
GRANT SELECT ON vCau2 TO BDU03;
GRANT SELECT ON vCau3 TO BDU03;
GRANT SELECT ON vCau4 TO BDU03;

-- Phân quyền cho BDU04 được phép truy xuất view vCau1, vCau2, vCau3, vCau4
GRANT SELECT ON vCau1 TO BDU04;
GRANT SELECT ON vCau2 TO BDU04;
GRANT SELECT ON vCau3 TO BDU04;
GRANT SELECT ON vCau4 TO BDU04;
GO

-- j) Tạo và phân quyền trên Stored Procedure 
-- ======================================= TẠO PROCUDURE ==========================================
-- 1. Cho biết mã số, họ tên, ngày sinh, địa chỉ và vị trí của các cầu thủ thuộc đội 
-- bóng “SHB Đà Nẵng” có quốc tịch “Brazil”. 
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

-- ========================================= PHÂN QUYỀN ===========================================
-- Phân quyền cho BDU03 chỉ được phép thực thi các store procedure SPCau1, SPCau2, SPCau3, SPCau4
GRANT EXECUTE ON SPCau1 TO BDU03;
GRANT EXECUTE ON SPCau2 TO BDU03;
GRANT EXECUTE ON SPCau3 TO BDU03;
GRANT EXECUTE ON SPCau4 TO BDU03;

-- Phân quyền cho BDU04 chỉ được phép thực thi các store procedure SPCau1, SPCau2, SPCau3, SPCau4
GRANT EXECUTE ON SPCau1 TO BDU04;
GRANT EXECUTE ON SPCau2 TO BDU04;
GRANT EXECUTE ON SPCau3 TO BDU04;
GRANT EXECUTE ON SPCau4 TO BDU04;

-- ============================================ TEST ==============================================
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


