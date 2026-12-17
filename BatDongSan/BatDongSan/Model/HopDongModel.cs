namespace Model
{
    public class HopDongModel
    {
        public int MaHopDong { get; set; }
        public string SoHopDong { get; set; }
        public int MaTinDang { get; set; }
        public int MaCanHo { get; set; }
        public int MaKhachHang { get; set; }
        public int MaMoiGioi { get; set; }
        public string LoaiHopDong { get; set; }
        public long TongGiaTri { get; set; }
        public DateTime? NgayBatDau { get; set; }
        public DateTime? NgayKetThuc { get; set; }
        public int PhienBanHienTai { get; set; }
        public string TrangThai { get; set; }
        public DateTime? NgayKy { get; set; }
        public string DuLieuChuKy { get; set; }
        public string DuongDanPdf { get; set; }
        public string LyDoHuy { get; set; }
        public bool DaXoaMem { get; set; }
        public DateTime NgayTao { get; set; }
    }
}
