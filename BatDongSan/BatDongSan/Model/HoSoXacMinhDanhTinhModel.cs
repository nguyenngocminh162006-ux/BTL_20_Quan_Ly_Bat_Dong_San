namespace Model
{
    public class HoSoXacMinhDanhTinhModel
    {
        public int MaHoSoKyc { get; set; }
        public int MaKhachHang { get; set; }
        public string LoaiGiayTo { get; set; }
        public string AnhMatTruoc { get; set; }
        public string AnhMatSau { get; set; }
        public string AnhChanDung { get; set; }
        public string TrangThai { get; set; }
        public string LyDoTuChoi { get; set; }
        public int? NguoiDuyet { get; set; }
        public DateTime? NgayDuyet { get; set; }
        public DateTime NgayNop { get; set; }
    }
}
