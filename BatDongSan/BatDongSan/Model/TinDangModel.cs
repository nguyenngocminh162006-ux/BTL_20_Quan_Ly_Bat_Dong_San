namespace Model
{
    public class TinDangModel
    {
        public int MaTinDang { get; set; }
        public int MaCanHo { get; set; }
        public int MaMoiGioi { get; set; }
        public string TieuDe { get; set; }
        public string LoaiGiaoDich { get; set; }
        public long GiaNiemYet { get; set; }
        public double TyLeHoaHong { get; set; }
        public string MoTa { get; set; }
        public string TrangThai { get; set; }
        public string LyDoTraLai { get; set; }
        public int? NguoiDuyet { get; set; }
        public DateTime? NgayDuyet { get; set; }
        public bool DaXoaMem { get; set; }
        public DateTime NgayTao { get; set; }
    }
}
