namespace Model
{
    public class HoaDonModel
    {
        public int MaHoaDon { get; set; }
        public string SoHoaDon { get; set; }
        public int MaHopDong { get; set; }
        public string DotThanhToan { get; set; }
        public long TienTruocThue { get; set; }
        public long TienThue { get; set; }
        public long TongTien { get; set; }
        public string TrangThai { get; set; }
        public DateTime? NgayThanhToan { get; set; }
        public string LyDoHuy { get; set; }
        public bool DaXoaMem { get; set; }
        public DateTime NgayTao { get; set; }
    }
}
