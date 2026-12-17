namespace Model
{
    public static class VaiTroHangSo
    {
        public const string QuanTri = "QUAN_TRI";
        public const string MoiGioi = "MOI_GIOI";
        public const string KhachHang = "KHACH_HANG";
    }

    public class VaiTroModel
    {
        public int MaVaiTro { get; set; }
        public string KyHieuVaiTro { get; set; }
        public string TenVaiTro { get; set; }
        public string MoTa { get; set; }
    }
}
