namespace Model
{
    public class TaiKhoanModel
    {
        public int MaTaiKhoan { get; set; }
        public string Email { get; set; }
        public string MatKhauBam { get; set; }
        public string HoTen { get; set; }
        public string SoDienThoai { get; set; }
        public int MaVaiTro { get; set; }
        public bool BatXacThuc2Lop { get; set; }
        public bool TrangThaiHoatDong { get; set; }
        public DateTime NgayTao { get; set; }
    }
}
