namespace Model
{
    public class ThongBaoModel
    {
        public int MaThongBao { get; set; }
        public int MaTaiKhoan { get; set; }
        public string TieuDe { get; set; }
        public string NoiDung { get; set; }
        public string KenhGui { get; set; }
        public bool DaDoc { get; set; }
        public DateTime NgayTao { get; set; }
    }
}
