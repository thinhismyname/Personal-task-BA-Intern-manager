--Read Uncommitted + vấn đề Dirty Read
BEGIN TRAN
SET TRAN ISOLATION LEVEL READ UNCOMMITTED
	SELECT * 
	FROM HANGHOA
	WHERE MAHH= 'BU'
COMMIT
-- Read Commited + vấn đề Dirty Read
BEGIN TRAN
SET TRAN ISOLATION LEVEL READ COMMITTED
	SELECT * 
	FROM KHACHHANG
	WHERE  MAKH='KH002'
COMMIT
-- Repeatable Read + vấn đề Unrepeatable Read
BEGIN TRAN
	UPDATE HANGHOA
	SET TENHH = N'Bàn ủi LG'
	WHERE MAHH = 'BU'
COMMIT

--trường hợp 3
EXEC SP_ThemPhieuGiaoHang 'GH10','02/02/11','DH01'

