USE QUANLYDONHANG_B2_197CT31537

-----LOAIHANG
INSERT INTO LOAIHANG(maloaihang, tenloaihang)
VALUES(1,N'Bàn ghế'),(2,N'Gia dụng'), (3,N'Trang trí')

-----NHACUNGCAP
INSERT INTO NHACUNGCAP(manhacungcap, tennhacungcap, tengiaodich, diachi, dienthoai, fax, email)
VALUES('NCC001',N'Thành Long',N'TNHH Thành Long',N'45 Nguyễn Khắc Nhu, Cô Giang, Q1, HCM','0919580666','08230123456','thanhlong@gmail.com'),
('NCC002',N'Đại Việt',N'TNHH Đại Việt',N'50 Lê Văn Sỹ, Q10, HCM','0919580888','08230123466','daiviet@gmail.com'),
('NCC003',N'Hoàng Long',N'TNHH Hoàng Long',N'345 Phan Văn Trị, Gò Vấp, HCM','0919580111','08230123456','hoanglong@gmail.com'),
('NCC004',N'Gia Phát',N'TNHH Gia Phát',N'15 Nguyễn Chí Thanh, Q10, HCM','0919580777','08230123333','giaphat@gmail.com'),
('NCC005',N'Nguyễn Kim',N'TNHH Nguyễn Kim',N'35 Đào Duy Từ, Q3, HCM','0919580222','08230123444','nguyenkim@gmail.com')

-----MATHANG
INSERT INTO MATHANG(mahang, tenhang, manhacungcap, maloaihang, soluong, donvitinh, giahang)
VALUES('M001',N'Bàn máy tính','NCC001',1,100,N'Cái',5000000),
('M002',N'Bàn ủi','NCC001',2,500,N'Cái',1000000),
('M003',N'Tranh treo tường','NCC001',3,150,N'Cái',500000),
('M004',N'Máy sấy tóc','NCC002',1,200,N'Cái',3000000),
('M005',N'Nồi cơm điện','NCC002',2,100,N'Cái',5000000),
('M006',N'Quạt máy để bàn','NCC001',1,100,N'Cái',1000000),
('M007',N'Lò vi sóng','NCC003',1,100,N'Cái',5000000),
('M008',N'Máy phun sương','NCC003',2,100,N'Cái',3000000)

-----KHACHHANG
INSERT INTO KHACHHANG(makhachhang, tenkhachhang, tengiaodich, diachi, email, dienthoai, fax)
VALUES('KH0001',N'An Long',N'Công ty TMCP An Long',N'65 Thống Nhất, Gò Vấp, HCM','anlong@gmail.com','0238973455','02834940595'),
('KH0002',N'Phong Vũ',N'Công ty TMCP Phong Vũ',N'650 Hoàng Văn Thụ, Tân Bình, HCM','phongvu@gmail.com','0238973411','02837484755'),
('KH0003',N'Thanh Bình',N'Công ty TMCP Thanh Bình',N'125 Nam Kỳ Khởi Nghĩa, Q1, HCM','thanhbinh@gmail.com','0238973422','9273749482'),
('KH0004',N'Gia Phát',N'TNHH Gia Phát',N'234 Lê Lợi, Q1, HCM','binhtay@gmail.com','0238973455','02838273488'),
('KH0005',N'Mai Thanh',N'Công ty TMCP Mai Thanh',N'32 Nguyễn Văn Nghi, Gò Vấp, HCM','maithanh@gmail.com','0238973209','2930387484')


-----NHANVIEN
INSERT INTO NHANVIEN(manhanvien, ho, ten, ngaysinh, ngaylamviec, diachi, dienthoai, luongcoban, phucap)
VALUES('NV001',N'Lý Thị Huyền', N'Châu','1989-3-3','2000-1-1',N'56 Trần Hưng Đạo, Q5, HCM','0945312788',20000000,1000000),
('NV002',N'Nguyễn Thanh', N'Huy','1990-12-3','2001-2-1',N'526 Nguyễn Kiệm, Gò Vấp, HCM','0945312711',1500000,3000000),
('NV003',N'Phạm Minh', N'Huyên','1989-3-3','2005-7-1',N'88 Cộng Hòa, Tân Bình, HCM','0945312722',10000000,1000000),
('NV004',N'Trương Thế', N'Vinh','1972-3-30','2007-11-8',N'56/3/2 Lý Thường Kiệt, Tân Bình, HCM','0945312328',18000000,1000000),
('NV005',N'Nguyễn Văn', N'Lộc','1985-2-5','2020-1-1',N'2/3 Đường 3/2, Q10, HCM','0943412788',19000000,5000000)

-----DONDATHANG
INSERT INTO DONDATHANG(sohoadon, makhachhang, manhanvien, ngaydathang, ngaygiaohang, ngaychuyenhang, noigiaohang)
VALUES('1','KH0001','NV001','2020-7-9','2020-7-30','2020-7-25',N'65 Thống Nhất, Gò Vấp, HCM'),
('2','KH0002','NV001','2020-8-12','2020-9-5','2020-7-25',N'650 Hoàng Văn Thụ, Tân Bình, HCM'),
('3','KH0003','NV002','2020-11-9','2020-12-9','2020-11-25',N'125 Nam Kỳ Khởi Nghĩa, Q1, HCM'),
('4','KH0004','NV004','2020-11-20','2020-12-30','2020-12-15',N'234 Lê Lợi, Q1, HCM'),
('5','KH0004','NV004','2020-11-22','2020-12-30','2020-12-15',N'4 Hai Bà Trưng, Q1, HCM')



-----CHITIETDATHANG
INSERT INTO CHITIETDATHANG(sohoadon, mahang, giaban, soluong, mucgiamgia)
VALUES('1','M001',5000000,2,15),
('2','M001',5000000,1,10),
('2','M002',1000000,2,5),
('3','M005',5000000,1,15),
('3','M006',1000000,1,5),
('3','M002',1000000,2,5),
('3','M001',5000000,1,5),
('3','M003',500000,1,0),
('3','M004',3000000,1,10),
('6','M001',5000000,1,10),
('6','M002',5000000,1,10),
('6','M005',1000000,1,5)

INSERT INTO DIEUKIENNHAPHANG(mahang, mahang_truoc)
VALUES('M002','M001'),
('M003','M001'),
('M004','M003'),
('M005','M001'),
('M006','M003'),
('M008','M006')


----SELECT
SELECT * FROM LOAIHANG
SELECT * FROM NHACUNGCAP
SELECT * FROM MATHANG
SELECT * FROM KHACHHANG
SELECT * FROM NHANVIEN
SELECT * FROM DONDATHANG
SELECT * FROM CHITIETDATHANG
SELECT * FROM DIEUKIENNHAPHANG
-------------------------------------------------------------------------------------------
--Đề bài Lớp 251_71ITIS30203_0102
--1. Viết một Stored Procedure:
--§ Tên: sp_ThemMatHang
--§ Nhập: @mahang, @tenhang, @manhacungcap, @maloaihang, @soluong,
--@donvitinh, @giahang
--§ Nội dung: Các bước thực hiện
--i) Kiểm tra giá hàng phải là một con số lớn hơn 0, nếu không đúng thì thông báo
--lỗi và chấm dứt thủ tục.
--ii) Kiểm tra đơn vị tính phải là một trong những giá trị (Cái, Thùng, Hộp), , nếu
--không đúng thì thông báo lỗi và chấm dứt thủ tục.
--iii) Nếu hai điều kiện trên thỏa thì thêm mới mặt hàng và thông báo thêm thành
--công.
CREATE PROC SP_ThemMatHang
@mahang VARCHAR(10),
@tenhang NVARCHAR (50),
@manhacungcap VARCHAR(10), 
@maloaihang INT, 
@soluong INT, 
@donvitinh NVARCHAR(20), 
@giahang MONEY
AS
BEGIN 
	IF @giahang <=0
	BEGIN
		PRINT 'SL KHONG DUOC BE HON 0'
		RETURN
	END
	
	IF @donvitinh NOT IN (N'Cái', N'Thùng', N'Hộp')
	BEGIN
		PRINT 'DON VI TINH KHONG DUNG'
		RETURN
	END
	INSERT INTO MATHANG
	VALUES(@mahang, @tenhang, @manhacungcap, @maloaihang, @soluong, @donvitinh, @giahang)
	IF @@ERROR <> 0
		PRINT 'KHONG THEM DUOC'
	ELSE
		PRINT 'THEM THANH CONG'
END
-----------
--2. Viết một Stored Procedure:
--§ Tên: sp_NhanVienLauNam
--§ Nhập: @nam
--§ Nội dung: Nhập vào năm, liệt kê thông tin những nhân viên (MANHANVIEN,
--HO, TEN, NGAYSINH, DIACHI, LUONGCOBAN) có năm sinh lớn hơn năm
--sinh nhập vào.
CREATE PROC sp_NhanVienLauNam
@nam INT
AS 
BEGIN
	SELECT MANHANVIEN, HO, TEN, NGAYSINH, DIACHI, LUONGCOBAN
	FROM NHANVIEN N
	WHERE YEAR(NGAYSINH) > @NAM 
END
----------------------
--3. Viết một Stored Procedure:
--§ Tên: sp_NhanVienHCM
--§ Nhập: không có
--§ Nội dung: Liệt kê thông tin của những nhân viên (MANHANVIEN, HO, TEN,
--NGAYSINH, NGAYLAMVIEC, DIACHI) có địa chỉ ở thành phố Hồ Chí Minh
--(HCM).CREATE PROC sp_NhanVienHCM
AS
BEGIN
	SELECT MANHANVIEN, HO, TEN, NGAYSINH, NGAYLAMVIEC, DIACHI
	FROM NHANVIEN
	WHERE DIACHI LIKE '%HCM%'
END
--------------------
--4. Viết một Stored Procedure:
--§ Tên: sp_NhanVienDongThue
--§ Nhập: @luongcb (mặc định = 10000000) - 10 triệu
--§ Nội dung: Nhập vào lương cơ bản, liệt kê thông tin của những nhân viên
--(MANHANVIEN, HO, TEN, NGAYSINH, DIACHI, LUONGCOBAN) có lương
--cơ bản nhỏ hơn lương cơ bản nhập vào.
CREATE PROC sp_NhanVienDongThue@LUONGCB INT = 10000000ASBEGIN	SELECT MANHANVIEN, HO, TEN, NGAYSINH, DIACHI, LUONGCOBAN	FROM NHANVIEN	WHERE luongcoban < @LUONGCBEND--------------------5. Viết một Stored Procedure:
----§ Tên: sp_MatHangGiaThap
----§ Nhập: @mahang
----§ Nội dung: Nhập vào mã hàng, liệt kê thông tin của những đơn hàng (SOHOADON,
----TENKHACHHANG, MANHANVIEN, NGAYDATHANG) đã từng bán mặt hàng
----nhập vào với giá bán từ 3000000 trở xuống (3 triệu).ALTER PROC sp_MatHangGiaThap@mahang VARCHAR(10)ASBEGIN	SELECT D.SOHOADON,TENKHACHHANG, MANHANVIEN, NGAYDATHANG	FROM KHACHHANG K, DONDATHANG D, chitietdathang C	WHERE D.makhachhang = K.makhachhang	AND C.sohoadon = D.sohoadon 	AND GIABAN <=3000000END
--TEST
EXEC sp_MatHangGiaThap 5000000
EXEC sp_NhanVienDongThue
EXEC sp_NhanVienDongThue 15000000 
EXEC sp_NhanVienHCM
EXEC sp_NhanVienLauNam 1985
EXEC SP_ThemMatHang 'M020',N'Bàn máy tính','NCC001',1,100,N'Cái',5000000
EXEC SP_ThemMatHang 'M023',N'Bàn máy tính','NCC001',1,100,N'Cái',-5000000
EXEC SP_ThemMatHang 'M022',N'Bàn máy tính','NCC001',1,100,N'Lon',5000000
