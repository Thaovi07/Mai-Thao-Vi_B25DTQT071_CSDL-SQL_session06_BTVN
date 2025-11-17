 --- bài 1 ---

CREATE DATABASE QuanLyThuVien;
USE QuanLyThuVien;

CREATE TABLE TacGia (
    MaTacGia INT AUTO_INCREMENT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);

CREATE TABLE DocGia (
    MaDocGia INT AUTO_INCREMENT PRIMARY KEY,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
);

 --- bài 2 --- 

SELECT * FROM TacGia;
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES 
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

SELECT * FROM DocGia;
INSERT INTO DocGia (TenDocGia, DiaChi, SoDienThoai)
VALUES ('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
 
		--- bài 3 ---
         
-- 1. Lấy danh sách tất cả các tác giả có quốc tịch "Việt Nam". 
SELECT *
FROM TacGia
WHERE QuocTich like 'Việt Nam';

-- 2. Lấy danh sách các độc giả có địa chỉ ở "Hà Nội".
SELECT *
FROM DocGia
WHERE DiaChi LIKE '%Hà Nội%';

-- 3. Hiển thị TenDocGia và SoDienThoai của tất cả độc giả.
SELECT TenDocGia, SoDienThoai
FROM DocGia;

--- bài 4 ---

update doc_gia
set dia_chi = ' 200 đường XYZ, Tp.Thủ Đức'
where ma_doc_gia = 2;

delete from tac_gia
where ma_tac_gia = 3;

------ bài 5 -----

create table sach (
ma_sach int primary key auto_increment,
ten_sach varchar(200) not null,
Nam_xuat_ban int,
Ma_tac_gia int,
foreign key (ma_tac_gia) references tac_gia (ma_tac_gia)
);

insert into sach (ten_sach , Nam_xuat_ban , Ma_tac_gia )
values
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

------ bài 6 ------

select *
from sach
where Nam_xuat_ban >= 1990 and Nam_xuat_ban<= 2000;


select *
from sach
where ten_sach = 'Harry Potter và Hòn đá Phù thủy' or  'Harry Potter và Phòng chứa Bí mật';


select *
from sach
where Ma_tac_gia = 1 and Nam_xuat_ban =2000;

------ bài 7 -------

select *
from sach
ORDER BY Nam_xuat_ban desc;

select s.ten_doc_gia
from doc_gia s
ORDER BY ten_doc_gia asc;

create table ma_phien_muon (
Ma_phien_muon int primary key auto_increment,
ngay_muon date,
ngay_tra date null,
ma_sach int,
foreign key (ma_sach) references sach ( ma_sach),
ma_doc_gia int,
foreign key (ma_doc_gia) references doc_gia(ma_doc_gia)
);


------ bài 8 -------

alter table sach
add trangthai varchar(50);

UPDATE Sach
SET trangThai = 'Còn hàng'
WHERE Nam_xuat_ban < 2000;


UPDATE Sach
SET trangThai = 'Mới nhập'
WHERE Nam_xuat_ban > 2000;

------ bài 9 --------

insert into ma_phien_muon (ma_sach,ngay_muon,ngay_tra)
values
( 1, '2024-01-10', '2024-01-25'),
( 3, '2024-02-15' ,null),
( 2, '2024-03-01', '2024-03-15'),
( 4, '2024-03-05' ,null),
( 5, '2024-04-20', '2024-05-01');

insert into ma_phien_muon (ma_doc_gia)
values
( 1 ),
( 2),
( 1),
( 3),
( 5);


select *
from doc_gia
where ma_doc_gia = 1;

SELECT *
FROM ma_phien_muon
WHERE Ngay_Tra IS NOT NULL;

------ bài 10 ------

SELECT T1.*
FROM doc_gia AS T1
JOIN ma_phien_muon AS T2
  ON T1.ma_doc_gia = T2.ma_doc_gia
WHERE
  T1.ma_doc_gia = 1 AND T2.ngay_tra IS NULL;

DELETE FROM ma_phien_muon
WHERE Ma_phien_muon = 1;

SET SQL_SAFE_UPDATES = 0;


DELETE FROM ma_phien_muon
WHERE Ma_Doc_Gia = 1;

DELETE FROM Doc_Gia
WHERE Ma_Doc_Gia = 1;



