namespace Model
{
    public class NhatKyHeThongModel
    {
        public int MaNhatKy { get; set; }
        public int? MaTaiKhoan { get; set; }
        public string HanhDong { get; set; }
        public string TenDoiTuong { get; set; }
        public int MaDoiTuong { get; set; }
        public string GiaTriCu { get; set; }
        public string GiaTriMoi { get; set; }
        public DateTime NgayTao { get; set; }
    }
}
