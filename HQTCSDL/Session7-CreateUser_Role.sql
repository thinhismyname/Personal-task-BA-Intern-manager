--Đề bài Lớp 251_71ITIS30203_0102: 
--Câu 1: Tạo tài khoản (trên master) 
--a) Tạo tài khoản đăng nhập SQLServer với tên đăng nhập nhanvien với password 
--là nv12345678 
CREATE LOGIN nhanvien with password = 'nv12345678'
--b) Tạo tài khoản đăng nhập SQLServer với tên đăng nhập giamdoc với password 
--là giamdoc 
CREATE LOGIN giamdoc with password = 'giamdoc'
--c) Tạo tài khoản đăng nhập SQLServer với tên đăng nhập là truongnhom và password 
--là truongnhom 
CREATE LOGIN truongnhom  with password = 'truongnhom'
--d) Tạo tài khoản đăng nhập SQLServer với tên đăng nhập tonggiamdoc với password 
--là tonggiamdoc 
CREATE LOGIN tonggiamdoc  with password = 'tonggiamdoc'
--e) Tạo tài khoản đăng nhập SQLServer với tên đăng nhập là quanly và password 
--là ql12345678
CREATE LOGIN quanly  with password = 'ql12345678'

--Câu 2: Tạo người dùng (trên database QUANLYNHANVIEN) 
--a) Tạo người dùng tên nhanvien với tài khoản đăng nhập là nhanvien 
CREATE USER nhanvien FOR LOGIN nhanvien
--b) Tạo người dùng tên giamdoc với tài khoản đăng nhập là giamdoc 
CREATE USER giamdoc FOR LOGIN giamdoc
--c) Tạo người dùng có tên truongnhom với tài khoản đăng nhập là truongnhom 
CREATE USER truongnhom FOR LOGIN truongnhom
--d) Tạo người dùng tên tonggiamdoc với tài khoản đăng nhập là tonggiamdoc 
CREATE USER tonggiamdoc FOR LOGIN tonggiamdoc
--e) Tạo người dùng có tên quanly với tài khoản đăng nhập là quanly
CREATE USER quanly FOR LOGIN quanly

--Câu 3: Cấp quyền (trên database QUANLYNHANVIEN) 
--a) Cấp quyền cho những người dùng có tên là: truongnhom, quanly quyền thực thi các 
--câu lệnh SELECT, DELETE, UPDATE trên bảng NHANVIEN, DEAN, 
--PHANCONG.
GRANT SELECT, DELETE, UPDATE ON NHANVIEN TO truongnhom, quanly
GRANT SELECT, DELETE, UPDATE ON DEAN TO truongnhom, quanly
GRANT SELECT, DELETE, UPDATE ON PHANCONG TO truongnhom, quanly
--b) Cho phép những người dùng nhanvien quyền xem các cột: mã nhân viên, tên thân 
--nhân, phái, ngày sinh, quan hệ trên bảng THANNHAN (MA_NVIEN, TENTN, 
--PHAI, NGSINH, QUANHE). 
GRANT SELECT(MA_NVIEN, TENTN, PHAI, NGSINH, QUANHE) ON THANNHAN TO nhanvien
--c) Cấp quyền cho những người dùng tonggiamdoc quyền INSERT, DELETE, 
--UPDATE trên bảng DEAN. 
GRANT INSERT, DELETE, UPDATE ON DEAN TO tonggiamdoc
--d) Cấp quyền cho những người dùng truongnhom, quanly quyền SELECT, INSERT, 
--UPDATE trên bảng PHONGBAN.
GRANT SELECT, INSERT, UPDATE ON PHONGBAN TO truongnhom, quanly
--e) Cấp quyền cho những người dùng giamdoc quyền INSERT, DELETE, UPDATE 
--trên bảng THANNHAN. 
GRANT DELETE, INSERT, UPDATE ON THANNHAN TO giamdoc
--f) Cho phép người dùng quanly quyền xem dữ liệu trên bảng THANNHAN, đồng thời 
--có thể cấp lại quyền này cho những người dùng khác. 
GRANT SELECT ON THANNHAN TO quanly WITH GRANT OPTION
--g) Tạo nhóm tên là xempcong, sau đó cấp quyền xem bảng PHANCONG cho nhóm 
--xempcong này, tiếp tục thêm 2 người dùng tonggiamdoc, truongnhom vào nhóm 
--xempcong này. 
CREATE ROLE xempcong
GRANT SELECT ON PHANCONG TO xempcong
exec Sp_AddRoleMember 'xempcong', 'tonggiamdoc'
exec Sp_AddRoleMember 'xempcong', 'truongnhom'
--h) Tạo nhóm tên là xemtnhan, sau đó cấp quyền xem bảng THANNHAN cho nhóm 
--xemtnhan này, tiếp tục thêm 2 người dùng giamdoc, truongnhom vào nhóm 
--xemtnhan này.
CREATE ROLE xemtnhan
GRANT SELECT ON THANNHAN TO xemtnhan
exec Sp_AddRoleMember 'xemtnhan', 'giamdoc'
exec Sp_AddRoleMember 'xemtnhan', 'truongnhom'
--i) Tạo nhóm tên ghipccong, sau đó cấp quyền INSERT, UPDATE, DELETE bảng 
--PHANCONG cho nhóm ghipccong này, tiếp tục thêm 2 người dùng nhanvien, 
--giamdoc vào nhóm ghipccong này. 
CREATE ROLE ghipccong
GRANT INSERT, UPDATE, DELETE ON PHANCONG TO ghipccong
exec Sp_AddRoleMember 'ghipccong', 'giamdoc'
exec Sp_AddRoleMember 'ghipccong', 'nhanvien'
--j) Cấp quyền tạo cơ sở dữ liệu (Create Database) và tạo bảng (Create Table) cho người 
--dùng có tên là truongnhom. (lưu ý: tạo thêm user trên master). 
CREATE USER truongnhom FOR LOGIN truongnhom
GRANT CREATE DATABASE TO truongnhom
GRANT CREATE TABLE TO truongnhom

