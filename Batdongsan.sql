-- =====================================================================
-- CƠ SỞ DỮ LIỆU: HỆ THỐNG QUẢN LÝ BẤT ĐỘNG SẢN (SQL SERVER)
-- Tổ chức theo 4 phân hệ nghiệp vụ | 15 bảng | 

-- =====================================================================

IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = N'QuanLyBatDongSan')
BEGIN
    CREATE DATABASE QuanLyBatDongSan;
END
GO

USE QuanLyBatDongSan;
GO

-- =====================================================================
-- PHÂN HỆ 1: TÀI KHOẢN, VAI TRÒ & XÁC THỰC KYC
-- (VaiTro, TaiKhoan, KhachHang, HoSoXacMinhDanhTinh, MoiGioi)
-- =====================================================================

-- 1.1. Bảng Vai trò
CREATE TABLE VaiTro (
    MaVaiTro    INT PRIMARY KEY,
    KyHieuVaiTro  VARCHAR(20) NOT NULL UNIQUE,
    TenVaiTro   NVARCHAR(50) NOT NULL,
    MoTa        NVARCHAR(255) NULL
);
GO

-- 1.2. Bảng Tài khoản
CREATE TABLE TaiKhoan (
    MaTaiKhoan         INT PRIMARY KEY,
    Email              VARCHAR(100) NOT NULL UNIQUE,
    MatKhauBam         VARCHAR(255) NOT NULL,
    HoTen              NVARCHAR(100) NOT NULL,
    SoDienThoai        VARCHAR(15) NOT NULL,
    MaVaiTro           INT NOT NULL,
    BatXacThuc2Lop     BIT NOT NULL DEFAULT 0,
    TrangThaiHoatDong  BIT NOT NULL DEFAULT 1,
    NgayTao            DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_TaiKhoan_VaiTro FOREIGN KEY (MaVaiTro) REFERENCES VaiTro(MaVaiTro)
);
GO

-- 1.3. Bảng Khách hàng (customers)
CREATE TABLE KhachHang (
    MaKhachHang   INT PRIMARY KEY,
    MaTaiKhoan    INT NOT NULL UNIQUE,
    SoCccd        VARCHAR(20) NULL,
    NgaySinh      DATE NULL,
    DiaChi        NVARCHAR(255) NULL,
    TrangThaiKyc  NVARCHAR(30) NOT NULL DEFAULT N'Chưa nộp'
                  CHECK (TrangThaiKyc IN (N'Chưa nộp', N'Chờ duyệt', N'Đã xác minh', N'Từ chối')),
    CONSTRAINT FK_KhachHang_TaiKhoan FOREIGN KEY (MaTaiKhoan) REFERENCES TaiKhoan(MaTaiKhoan)
);
GO

CREATE UNIQUE INDEX UX_KhachHang_SoCccd
    ON KhachHang(SoCccd)
    WHERE SoCccd IS NOT NULL;
GO

-- 1.4. Bảng Hồ sơ xác minh danh tính (KYC)
CREATE TABLE HoSoXacMinhDanhTinh (
    MaHoSoKyc     INT PRIMARY KEY,
    MaKhachHang   INT NOT NULL,
    LoaiGiayTo    NVARCHAR(50) NOT NULL,
    AnhMatTruoc   NVARCHAR(500) NOT NULL,
    AnhMatSau     NVARCHAR(500) NOT NULL,
    AnhChanDung   NVARCHAR(500) NULL,
    TrangThai     NVARCHAR(30) NOT NULL DEFAULT N'Chờ duyệt'
                  CHECK (TrangThai IN (N'Chờ duyệt', N'Đã xác minh', N'Từ chối')),
    LyDoTuChoi    NVARCHAR(500) NULL,
    NguoiDuyet    INT NULL,
    NgayDuyet     DATETIME2(0) NULL,
    NgayNop       DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_HoSoKyc_KhachHang FOREIGN KEY (MaKhachHang) REFERENCES KhachHang(MaKhachHang),
    CONSTRAINT FK_HoSoKyc_NguoiDuyet FOREIGN KEY (NguoiDuyet) REFERENCES TaiKhoan(MaTaiKhoan)
);
GO

-- 1.5. Bảng Môi giới (agents)
CREATE TABLE MoiGioi (
    MaMoiGioi           INT PRIMARY KEY,
    MaTaiKhoan          INT NOT NULL UNIQUE,
    SoChungChi          VARCHAR(50) NOT NULL UNIQUE,
    TyLeHoaHongMacDinh  FLOAT NOT NULL DEFAULT 2 CHECK (TyLeHoaHongMacDinh >= 0 AND TyLeHoaHongMacDinh <= 100),
    TrangThaiHoatDong   BIT NOT NULL DEFAULT 1,
    CONSTRAINT FK_MoiGioi_TaiKhoan FOREIGN KEY (MaTaiKhoan) REFERENCES TaiKhoan(MaTaiKhoan)
);
GO

-- =====================================================================
-- PHÂN HỆ 2: DỰ ÁN, CĂN HỘ & TIN ĐĂNG
-- (DuAn, CanHo, TinDang, HinhAnhTinDang)
-- =====================================================================

-- 2.1. Bảng Dự án bất động sản (projects)
CREATE TABLE DuAn (
    MaDuAn      INT PRIMARY KEY,
    KyHieuDuAn    VARCHAR(30) NOT NULL UNIQUE,
    TenDuAn     NVARCHAR(200) NOT NULL,
    DiaChi      NVARCHAR(255) NOT NULL,
    QuanHuyen   NVARCHAR(100) NOT NULL,
    TinhThanh   NVARCHAR(100) NOT NULL,
    ChuDauTu    NVARCHAR(150) NOT NULL,
    TongSoCan   INT NOT NULL DEFAULT 0 CHECK (TongSoCan >= 0),
    TrangThai   NVARCHAR(30) NOT NULL DEFAULT N'Đang mở bán'
                CHECK (TrangThai IN (N'Đang mở bán', N'Sắp mở bán', N'Hoàn thành')),
    DaXoaMem    BIT NOT NULL DEFAULT 0,
    NgayTao     DATETIME2(0) NOT NULL DEFAULT GETDATE()
);
GO

-- 2.2. Bảng Căn hộ (properties)
CREATE TABLE CanHo (
    MaCanHo      INT PRIMARY KEY,
    MaDuAn       INT NOT NULL,
    MaSoCan      VARCHAR(30) NOT NULL,
    Tang         INT NOT NULL CHECK (Tang >= 1),
    DienTich     FLOAT NOT NULL CHECK (DienTich > 0),
    SoPhongNgu   INT NOT NULL DEFAULT 1 CHECK (SoPhongNgu >= 0),
    SoPhongTam   INT NOT NULL DEFAULT 1 CHECK (SoPhongTam >= 0),
    GiaBan       BIGINT NOT NULL CHECK (GiaBan > 0),
    GiaChoThue   BIGINT NULL CHECK (GiaChoThue IS NULL OR GiaChoThue > 0),
    TrangThai    NVARCHAR(30) NOT NULL DEFAULT N'Còn trống'
                 CHECK (TrangThai IN (N'Còn trống', N'Đang giao dịch', N'Đã bán', N'Đã thuê')),
    DaXoaMem     BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_CanHo_DuAn FOREIGN KEY (MaDuAn) REFERENCES DuAn(MaDuAn),
    CONSTRAINT UQ_CanHo_DuAn_MaSoCan UNIQUE (MaDuAn, MaSoCan)
);
GO

-- 2.3. Bảng Tin đăng (listings)
CREATE TABLE TinDang (
    MaTinDang     INT PRIMARY KEY,
    MaCanHo       INT NOT NULL,
    MaMoiGioi     INT NOT NULL,
    TieuDe        NVARCHAR(255) NOT NULL,
    LoaiGiaoDich  NVARCHAR(20) NOT NULL CHECK (LoaiGiaoDich IN (N'Bán', N'Cho thuê')),
    GiaNiemYet    BIGINT NOT NULL CHECK (GiaNiemYet > 0),
    TyLeHoaHong   FLOAT NOT NULL CHECK (TyLeHoaHong >= 0 AND TyLeHoaHong <= 100),
    MoTa          NVARCHAR(MAX) NULL,
    TrangThai     NVARCHAR(30) NOT NULL DEFAULT N'Chờ duyệt'
                  CHECK (TrangThai IN (N'Nháp', N'Chờ duyệt', N'Đã duyệt', N'Trả lại', N'Đã giao dịch')),
    LyDoTraLai    NVARCHAR(500) NULL,
    NguoiDuyet    INT NULL,
    NgayDuyet     DATETIME2(0) NULL,
    DaXoaMem      BIT NOT NULL DEFAULT 0,
    NgayTao       DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_TinDang_CanHo FOREIGN KEY (MaCanHo) REFERENCES CanHo(MaCanHo),
    CONSTRAINT FK_TinDang_MoiGioi FOREIGN KEY (MaMoiGioi) REFERENCES MoiGioi(MaMoiGioi),
    CONSTRAINT FK_TinDang_NguoiDuyet FOREIGN KEY (NguoiDuyet) REFERENCES TaiKhoan(MaTaiKhoan)
);
GO

-- 2.4. Bảng Hình ảnh tin đăng
CREATE TABLE HinhAnhTinDang (
    MaAnh         INT PRIMARY KEY,
    MaTinDang     INT NOT NULL,
    DuongDanAnh   NVARCHAR(500) NOT NULL,
    LaAnhDaiDien  BIT NOT NULL DEFAULT 0,
    ThuTuHienThi  INT NOT NULL DEFAULT 1,
    NgayTao       DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_HinhAnhTinDang_TinDang FOREIGN KEY (MaTinDang) REFERENCES TinDang(MaTinDang)
);
GO

-- =====================================================================
-- PHÂN HỆ 3: HỢP ĐỒNG, HÓA ĐƠN & HOA HỒNG MÔI GIỚI
-- (HopDong, PhienBanHopDong, HoaDon, HoaHongMoiGioi)
-- =====================================================================

-- 3.1. Bảng Hợp đồng (contracts)
CREATE TABLE HopDong (
    MaHopDong        INT PRIMARY KEY,
    SoHopDong        VARCHAR(30) NOT NULL UNIQUE,
    MaTinDang        INT NOT NULL,
    MaCanHo          INT NOT NULL,
    MaKhachHang      INT NOT NULL,
    MaMoiGioi        INT NOT NULL,
    LoaiHopDong      NVARCHAR(20) NOT NULL CHECK (LoaiHopDong IN (N'Mua bán', N'Cho thuê')),
    TongGiaTri       BIGINT NOT NULL CHECK (TongGiaTri > 0),
    NgayBatDau       DATE NULL,
    NgayKetThuc      DATE NULL,
    PhienBanHienTai  INT NOT NULL DEFAULT 1,
    TrangThai        NVARCHAR(30) NOT NULL DEFAULT N'Nháp'
                     CHECK (TrangThai IN (N'Nháp', N'Chờ ký', N'Đã ký', N'Đã hủy')),
    NgayKy           DATETIME2(0) NULL,
    DuLieuChuKy      NVARCHAR(MAX) NULL,
    DuongDanPdf      NVARCHAR(500) NULL,
    LyDoHuy          NVARCHAR(500) NULL,
    DaXoaMem         BIT NOT NULL DEFAULT 0,
    NgayTao          DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_HopDong_TinDang FOREIGN KEY (MaTinDang) REFERENCES TinDang(MaTinDang),
    CONSTRAINT FK_HopDong_CanHo FOREIGN KEY (MaCanHo) REFERENCES CanHo(MaCanHo),
    CONSTRAINT FK_HopDong_KhachHang FOREIGN KEY (MaKhachHang) REFERENCES KhachHang(MaKhachHang),
    CONSTRAINT FK_HopDong_MoiGioi FOREIGN KEY (MaMoiGioi) REFERENCES MoiGioi(MaMoiGioi),
    CONSTRAINT CK_HopDong_NgayThue CHECK (NgayKetThuc IS NULL OR NgayBatDau IS NULL OR NgayKetThuc >= NgayBatDau)
);
GO

-- 3.2. Bảng Phiên bản hợp đồng (lưu trữ Versioning & PDF)
CREATE TABLE PhienBanHopDong (
    MaPhienBan      INT PRIMARY KEY,
    MaHopDong       INT NOT NULL,
    SoPhienBan      INT NOT NULL CHECK (SoPhienBan >= 1),
    NoiDungBanChup  NVARCHAR(MAX) NOT NULL,
    DuongDanPdf     NVARCHAR(500) NULL,
    NguoiTao        INT NOT NULL,
    NgayTao         DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_PhienBan_HopDong FOREIGN KEY (MaHopDong) REFERENCES HopDong(MaHopDong),
    CONSTRAINT FK_PhienBan_NguoiTao FOREIGN KEY (NguoiTao) REFERENCES TaiKhoan(MaTaiKhoan),
    CONSTRAINT UQ_PhienBan_HopDong_So UNIQUE (MaHopDong, SoPhienBan)
);
GO

-- 3.3. Bảng Hóa đơn (invoices)
CREATE TABLE HoaDon (
    MaHoaDon       INT PRIMARY KEY,
    SoHoaDon       VARCHAR(30) NOT NULL UNIQUE,
    MaHopDong      INT NOT NULL,
    DotThanhToan   NVARCHAR(50) NOT NULL DEFAULT N'Đợt 1',
    TienTruocThue  BIGINT NOT NULL CHECK (TienTruocThue >= 0),
    TienThue       BIGINT NOT NULL DEFAULT 0 CHECK (TienThue >= 0),
    TongTien       BIGINT NOT NULL CHECK (TongTien > 0),
    TrangThai      NVARCHAR(30) NOT NULL DEFAULT N'Chưa thanh toán'
                   CHECK (TrangThai IN (N'Chưa thanh toán', N'Đã thanh toán', N'Đã hủy')),
    NgayThanhToan  DATETIME2(0) NULL,
    LyDoHuy        NVARCHAR(500) NULL,
    DaXoaMem       BIT NOT NULL DEFAULT 0,
    NgayTao        DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_HoaDon_HopDong FOREIGN KEY (MaHopDong) REFERENCES HopDong(MaHopDong)
);
GO

-- 3.4. Bảng Hoa hồng môi giới
CREATE TABLE HoaHongMoiGioi (
    MaHoaHong      INT PRIMARY KEY,
    MaHopDong      INT NOT NULL UNIQUE,
    MaMoiGioi      INT NOT NULL,
    TyLeHoaHong    FLOAT NOT NULL CHECK (TyLeHoaHong >= 0 AND TyLeHoaHong <= 100),
    SoTienHoaHong  BIGINT NOT NULL CHECK (SoTienHoaHong >= 0),
    TrangThai      NVARCHAR(30) NOT NULL DEFAULT N'Chờ chi trả'
                   CHECK (TrangThai IN (N'Chờ chi trả', N'Đã chi trả', N'Đã hủy')),
    NgayChiTra     DATETIME2(0) NULL,
    NgayTao        DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_HoaHong_HopDong FOREIGN KEY (MaHopDong) REFERENCES HopDong(MaHopDong),
    CONSTRAINT FK_HoaHong_MoiGioi FOREIGN KEY (MaMoiGioi) REFERENCES MoiGioi(MaMoiGioi)
);
GO

-- =====================================================================
-- PHÂN HỆ 4: NHẬT KÝ HỆ THỐNG & THÔNG BÁO (HỖ TRỢ BÁO CÁO & GIÁM SÁT)
-- (NhatKyHeThong, ThongBao)
-- =====================================================================

-- 4.1. Bảng Nhật ký hệ thống (Audit Log)
CREATE TABLE NhatKyHeThong (
    MaNhatKy     INT PRIMARY KEY,
    MaTaiKhoan   INT NULL,
    HanhDong     VARCHAR(50) NOT NULL,
    TenDoiTuong  VARCHAR(50) NOT NULL,
    MaDoiTuong   INT NOT NULL,
    GiaTriCu     NVARCHAR(MAX) NULL,
    GiaTriMoi    NVARCHAR(MAX) NULL,
    NgayTao      DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_NhatKy_TaiKhoan FOREIGN KEY (MaTaiKhoan) REFERENCES TaiKhoan(MaTaiKhoan)
);
GO

-- 4.2. Bảng Thông báo
CREATE TABLE ThongBao (
    MaThongBao  INT PRIMARY KEY,
    MaTaiKhoan  INT NOT NULL,
    TieuDe      NVARCHAR(200) NOT NULL,
    NoiDung     NVARCHAR(1000) NOT NULL,
    KenhGui     VARCHAR(20) NOT NULL DEFAULT 'IN_APP' CHECK (KenhGui IN ('IN_APP', 'EMAIL')),
    DaDoc       BIT NOT NULL DEFAULT 0,
    NgayTao     DATETIME2(0) NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_ThongBao_TaiKhoan FOREIGN KEY (MaTaiKhoan) REFERENCES TaiKhoan(MaTaiKhoan)
);
GO

-- =====================================================================
-- CHỈ MỤC TỐI ƯU TÌM KIẾM, LỌC & DASHBOARD BẤT ĐỘNG SẢN
-- =====================================================================
CREATE INDEX IX_DuAn_DiaDiem ON DuAn(TinhThanh, QuanHuyen) WHERE DaXoaMem = 0;
CREATE INDEX IX_CanHo_LocGia ON CanHo(MaDuAn, TrangThai, GiaBan) WHERE DaXoaMem = 0;
CREATE INDEX IX_TinDang_TrangThai ON TinDang(TrangThai, LoaiGiaoDich, GiaNiemYet) WHERE DaXoaMem = 0;
CREATE INDEX IX_HopDong_TrangThai ON HopDong(TrangThai, NgayKy) WHERE DaXoaMem = 0;
CREATE INDEX IX_HoaDon_HopDong ON HoaDon(MaHopDong, TrangThai) WHERE DaXoaMem = 0;
CREATE INDEX IX_NhatKy_DoiTuong ON NhatKyHeThong(TenDoiTuong, MaDoiTuong, NgayTao DESC);
GO

USE QuanLyBatDongSan;
GO

-- 1. Vai trò chuẩn (3 vai trò RBAC)
IF NOT EXISTS (SELECT 1 FROM VaiTro WHERE MaVaiTro = 1)
    INSERT INTO VaiTro VALUES (1, 'QUAN_TRI', N'Quản trị viên', N'Quản trị hệ thống, duyệt tin, duyệt KYC');
IF NOT EXISTS (SELECT 1 FROM VaiTro WHERE MaVaiTro = 2)
    INSERT INTO VaiTro VALUES (2, 'MOI_GIOI', N'Môi giới', N'Đăng tin bán/cho thuê, lập hợp đồng');
IF NOT EXISTS (SELECT 1 FROM VaiTro WHERE MaVaiTro = 3)
    INSERT INTO VaiTro VALUES (3, 'KHACH_HANG', N'Khách hàng', N'Tìm căn hộ, nộp KYC, ký hợp đồng');
GO

-- 2. Tài khoản mẫu khởi tạo
IF NOT EXISTS (SELECT 1 FROM TaiKhoan WHERE MaTaiKhoan = 1)
    INSERT INTO TaiKhoan (MaTaiKhoan, Email, MatKhauBam, HoTen, SoDienThoai, MaVaiTro)
    VALUES (1, 'admin@bds.vn', 'HASH_ADMIN_123', N'Nguyễn Ngọc Minh', '0901000001', 1);
IF NOT EXISTS (SELECT 1 FROM TaiKhoan WHERE MaTaiKhoan = 2)
    INSERT INTO TaiKhoan (MaTaiKhoan, Email, MatKhauBam, HoTen, SoDienThoai, MaVaiTro)
    VALUES (2, 'moigioi1@bds.vn', 'HASH_MG_123', N'Trần Minh Quân', '0901000002', 2);
IF NOT EXISTS (SELECT 1 FROM TaiKhoan WHERE MaTaiKhoan = 3)
    INSERT INTO TaiKhoan (MaTaiKhoan, Email, MatKhauBam, HoTen, SoDienThoai, MaVaiTro)
    VALUES (3, 'khach1@bds.vn', 'HASH_KH_123', N'Lê Thu Hà', '0901000003', 3);
GO

-- 3. Môi giới & Khách hàng
IF NOT EXISTS (SELECT 1 FROM MoiGioi WHERE MaMoiGioi = 1)
    INSERT INTO MoiGioi (MaMoiGioi, MaTaiKhoan, SoChungChi, TyLeHoaHongMacDinh)
    VALUES (1, 2, 'CCMG-HN-2026-001', 2.0);
IF NOT EXISTS (SELECT 1 FROM KhachHang WHERE MaKhachHang = 1)
    INSERT INTO KhachHang (MaKhachHang, MaTaiKhoan, SoCccd, NgaySinh, DiaChi, TrangThaiKyc)
    VALUES (1, 3, '033099001234', '1999-05-12', N'Hưng Yên', N'Đã xác minh');
GO

-- 4. Dự án mẫu (3 dự án)
IF NOT EXISTS (SELECT 1 FROM DuAn WHERE MaDuAn = 1)
    INSERT INTO DuAn (MaDuAn, KyHieuDuAn, TenDuAn, DiaChi, QuanHuyen, TinhThanh, ChuDauTu, TongSoCan, TrangThai)
    VALUES (1, 'DA-OCP2', N'Vinhomes Ocean Park 2', N'Nghĩa Trụ', N'Văn Giang', N'Hưng Yên', N'Vingroup', 1200, N'Đang mở bán');
IF NOT EXISTS (SELECT 1 FROM DuAn WHERE MaDuAn = 2)
    INSERT INTO DuAn (MaDuAn, KyHieuDuAn, TenDuAn, DiaChi, QuanHuyen, TinhThanh, ChuDauTu, TongSoCan, TrangThai)
    VALUES (2, 'DA-ECOPARK', N'Ecopark Sky Forest', N'Xuân Quan', N'Văn Giang', N'Hưng Yên', N'Ecopark', 800, N'Đang mở bán');
IF NOT EXISTS (SELECT 1 FROM DuAn WHERE MaDuAn = 3)
    INSERT INTO DuAn (MaDuAn, KyHieuDuAn, TenDuAn, DiaChi, QuanHuyen, TinhThanh, ChuDauTu, TongSoCan, TrangThai)
    VALUES (3, 'DA-SMART', N'Vinhomes Smart City', N'Tây Mỗ', N'Nam Từ Liêm', N'Hà Nội', N'Vingroup', 1500, N'Hoàn thành');
GO

-- 5. Căn hộ mẫu (3 căn)
IF NOT EXISTS (SELECT 1 FROM CanHo WHERE MaCanHo = 1)
    INSERT INTO CanHo (MaCanHo, MaDuAn, MaSoCan, Tang, DienTich, SoPhongNgu, SoPhongTam, GiaBan, GiaChoThue, TrangThai)
    VALUES (1, 1, 'S1-1205', 12, 68.5, 2, 2, 2850000000, 11000000, N'Còn trống');
IF NOT EXISTS (SELECT 1 FROM CanHo WHERE MaCanHo = 2)
    INSERT INTO CanHo (MaCanHo, MaDuAn, MaSoCan, Tang, DienTich, SoPhongNgu, SoPhongTam, GiaBan, GiaChoThue, TrangThai)
    VALUES (2, 2, 'SF2-0802', 8, 75.0, 2, 2, 3200000000, 13000000, N'Còn trống');
IF NOT EXISTS (SELECT 1 FROM CanHo WHERE MaCanHo = 3)
    INSERT INTO CanHo (MaCanHo, MaDuAn, MaSoCan, Tang, DienTich, SoPhongNgu, SoPhongTam, GiaBan, GiaChoThue, TrangThai)
    VALUES (3, 3, 'GS3-1508', 15, 55.0, 1, 1, 2400000000, 9500000, N'Còn trống');
GO

-- 6. Stored Procedures test Tuần 2
CREATE OR ALTER PROCEDURE sp_VaiTro_LayTatCa
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaVaiTro, KyHieuVaiTro, TenVaiTro, MoTa
    FROM VaiTro
    ORDER BY MaVaiTro;
END
GO

CREATE OR ALTER PROCEDURE sp_DuAn_LayTatCa
AS
BEGIN
    SET NOCOUNT ON;
    SELECT *
    FROM DuAn
    WHERE DaXoaMem = 0
    ORDER BY MaDuAn DESC;
END
GO

