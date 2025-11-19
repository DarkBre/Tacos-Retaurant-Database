INSERT INTO NguoiDung (ID_ND, Email, MatKhau, TrangThai, VaiTro) VALUES
(101, 'minh.ql@taco.vn', 'hash_minh', 'active', N'Quản lý'),
(102, 'thao.tn@taco.vn', 'hash_thao', 'active', N'Thu Ngân'),
(103, 'cuong.bt@taco.vn', 'hash_cuong', 'active', N'Bếp'),
(104, 'vu.pv@taco.vn', 'hash_vu', 'active', N'Phục vụ'),
(105, 'han.bep@taco.vn', 'hash_han', 'active', N'Bếp'),
(106, 'huy.pv@taco.vn', 'hash_huy', 'active', N'Phục vụ'),
(201, 'khang.d@cus.com', 'hash_khang', 'active', N'Khách hàng'),
(202, 'linh.ng@cus.com', 'hash_linh', 'active', N'Khách hàng'),
(203, 'tai.bd@cus.com', 'hash_tai', 'active', N'Khách hàng'),
(204, 'yen.nt@cus.com', 'hash_yen', 'active', N'Khách hàng'),
(205, 'tuan.m@cus.com', 'hash_tuan', 'active', N'Khách hàng'),
(301, 'khang.vn@cus.com', 'hash_khang', 'active', N'Khách hàng'),
(302, 'ngoc.bt@cus.com', 'hash_ngoc', 'active', N'Khách hàng'),
(303, 'linh.tt@cus.com', 'hash_linh', 'active', N'Khách hàng'),
(304, 'tuan.pv@cus.com', 'hash_tuan', 'active', N'Khách hàng'),
(305, 'mai.vh@cus.com', 'hash_mai', 'active', N'Khách hàng');

INSERT INTO Ban (ID_Ban, TenBan, ViTri, TrangThai) VALUES
(1, N'Bàn 01', N'Tầng 1', N'Trống'),
(2, N'Bàn 11', N'Ngoài trời', N'Đang phục vụ'),
(3, N'Bàn 03', N'Tầng 1', N'Trống'),
(4, N'Bàn 04', N'Tầng 1', N'Trống'),
(5, N'Bàn 21', N'Tầng 2', N'Trống'),
(6, N'Bàn 22', N'Tầng 2', N'Trống'),
(7, N'Bàn ngoài 05', N'Ngoài trời', N'Trống');

INSERT INTO NhanVien (ID_NV, TenNV, NgayVaoLam, SoDienThoai, ChucVu, TinhTrang, ID_ND, ID_NQL) VALUES
(1, N'Nguyễn Quang Minh', '2023-01-01', '0901112233', N'Quản lý', N'Đang làm', 101, NULL),
(2, N'Lê Thanh Thảo', '2023-03-15', '0902223344', N'Thu ngân', N'Đang làm', 102, 1),
(3, N'Trần Văn Cường', '2023-01-01', '0903334455', N'Bếp trưởng', N'Đang làm', 103, 1),
(4, N'Vũ Văn An', '2024-05-10', '0904445566', N'Phục vụ', N'Đang làm', 104, 1),
(5, N'Hàn Thị Thúy', '2024-08-01', '0905556677', N'Bếp', N'Đang làm', 105, 3),
(6, N'Huy Trọng Nghĩa', '2024-09-15', '0906667788', N'Phục vụ', N'Đang làm', 106, 1);

INSERT INTO Khachhang (ID_KH, TenKhachHang, NgayThamGia, DoanhSo, DiemTichLuy, ID_ND) VALUES
(1, N'Đặng Văn Khang', '2023-10-10', 500000, 1200, 201),
(2, N'Nguyễn Thùy Linh', '2024-01-25', 250000, 650, 202),
(3, N'Lê Minh Tài', '2024-03-20', 150000, 300, 203),
(4, N'Nguyễn Thu Yến', '2024-07-01', 500000, 1000, 204),
(5, N'Hoàng Anh Tuấn', '2023-09-15', 70000, 150, 205),
(6, N'Nguyễn Đình Khang', '2024-10-01', 50000, 100, 301),
(7, N'Bùi Thanh Ngọc', '2024-09-15', 350000, 700, 302),
(8, N'Trần Thùy Linh', '2024-08-28', 120000, 240, 303),
(9, N'Phạm Văn Tuấn', '2023-11-05', 600000, 1200, 304),
(10, N'Võ Hải Mai', '2023-01-10', 950000, 1900, 305);

INSERT INTO NguyenLieu (ID_NL, TenNguyenLieu, DonViTinh, SoLuongTonKho) VALUES
(100, N'Thịt bò xay', N'kg', 50.50),
(101, N'Vỏ bánh Taco mềm', N'cái', 500.00),
(102, N'Thịt gà phi lê', N'kg', 80.00),
(103, N'Chanh', N'kg', 10.00),
(104, N'Sốt phô mai', N'lít', 15.00),
(105, N'Hành tây', N'kg', 25.00),
(106, N'Bánh ngô cứng', N'cái', 300.00),
(107, N'Kem chua', N'lít', 5.00),
(108, N'Tôm tươi', N'kg', 30.00),
(109, N'Rau diếp xoăn', N'kg', 12.00),
(110, N'Bột ớt Paprika', N'kg', 5.00),
(111, N'Ớt chuông đỏ', N'kg', 20.00),
(112, N'Rau thơm Cilantro', N'kg', 5.50),
(113, N'Bột mì', N'kg', 90.00),
(114, N'Siro đường', N'lít', 30.00),
(115, N'Hạt tiêu đen', N'kg', 5.00),
(116, N'Mù tạt vàng', N'lít', 15.00),
(117, N'Dầu ăn', N'lít', 40.00);

INSERT INTO MonAn (ID_MonAn, TenMon, DonGia, Loai, TrangThai) VALUES
(1, N'Taco Bò Nướng', 45000, N'Taco', N'Đang bán'),
(2, N'Burrito Gà Cay', 80000, N'Burrito', N'Đang bán'),
(3, N'Nước Chanh Tươi', 25000, N'Đồ uống', N'Đang bán'),
(4, N'Khoai tây chiên', 30000, N'Món phụ', N'Đang bán'),
(5, N'Soda Cam', 20000, N'Đồ uống', N'Đang bán'),
(6, N'Súp Bò Mexico', 45000, N'Súp', N'Đang bán'),
(7, N'Quesadilla Phô Mai', 65000, N'Quesadilla', N'Đang bán'),
(8, N'Burrito Tôm Cay', 85000, N'Burrito', N'Đang bán'),
(9, N'Taco Gà Cay Phô Mai', 50000, N'Taco', N'Đang bán'),
(10, N'Combo 1 Người', 99000, N'Combo', N'Đang bán');

INSERT INTO PhieuNhapKhau (ID_NK, NgayNhapKho, TongTien, ID_NV) VALUES
(1000, GETDATE(), 500000, 1),
(1001, DATEADD(DAY, -5, GETDATE()), 720000, 2),
(1002, DATEADD(DAY, -3, GETDATE()), 400000, 1),
(1007, GETDATE(), 50000, 1),
(1008, GETDATE(), 25000, 1),
(1009, GETDATE(), 10000, 1);

INSERT INTO CTNK (ID_NK, ID_NL, SoLuong, DonGiaNhap, ThanhTien) VALUES
(1000, 100, 10.00, 50000, 500000),
(1001, 101, 100.00, 1500, 150000),
(1001, 102, 12.00, 47500, 570000),
(1002, 105, 20.00, 20000, 400000),
(1007, 100, 5.00, 80000, 400000),
(1007, 102, 10.00, 45000, 450000),
(1008, 105, 5.00, 15000, 75000),
(1008, 107, 1.00, 40000, 40000),
(1009, 114, 2.00, 30000, 60000);

INSERT INTO PhieuXuatKhau (ID_XK, NgayXuatKho, ID_NV) VALUES
(2000, GETDATE(), 3),
(2001, DATEADD(DAY, -4, GETDATE()), 3),
(2002, DATEADD(DAY, -2, GETDATE()), 2);

INSERT INTO CTXK (ID_XK, ID_NL, SoLuong) VALUES
(2000, 103, 1.00),
(2001, 101, 5.00),
(2001, 105, 3.00),
(2002, 103, 2.00);

INSERT INTO HoaDon (ID_HoaDon, NgayHoaDon, TienMonAn, TongTien, TrangThai, ID_KH, ID_Ban, ID_NV) VALUES
(3000, GETDATE(), 180000, 180000, N'Đã thanh toán', 2, 1, 1),
(3006, GETDATE(), 200000, 200000, N'Đã thanh toán', 3, 2, 1),
(3007, DATEADD(HOUR, -1, GETDATE()), 50000, 50000, N'Đã thanh toán', NULL, NULL, 1),
(3008, DATEADD(HOUR, -2, GETDATE()), 155000, 155000, N'Đã thanh toán', 4, 1, 2),
(3009, DATEADD(HOUR, -3, GETDATE()), 99000, 99000, N'Chờ thanh toán', 5, 2, 2),
(3010, DATEADD(HOUR, -4, GETDATE()), 75000, 75000, N'Đã thanh toán', NULL, 1, 3);

INSERT INTO CTHD (ID_HoaDon, ID_MonAn, SoLuong, ThanhTien, DonGiaBan) VALUES
(3000, 1, 2, 90000, 45000),
(3000, 2, 1, 80000, 80000),
(3006, 1, 2, 90000, 45000),
(3006, 2, 1, 80000, 80000),
(3006, 3, 1, 25000, 25000),
(3007, 2, 1, 80000, 80000),
(3008, 9, 3, 150000, 50000),
(3008, 3, 1, 25000, 25000),
(3009, 10, 1, 99000, 99000),
(3010, 7, 1, 65000, 65000);


