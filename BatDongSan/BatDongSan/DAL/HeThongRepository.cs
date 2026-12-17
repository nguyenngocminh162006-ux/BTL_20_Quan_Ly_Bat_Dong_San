using DAL.HoTro;
using Model;

namespace DAL
{
    public class HeThongRepository : IHeThongRepository
    {
        private readonly IHoTroCsdl _db;
        public HeThongRepository(IHoTroCsdl db) => _db = db;

        public TrangThaiHeThongModel KiemTraSucKhoe()
        {
            bool ok = _db.KiemTraKetNoi(out string tenCsdl, out int soBang, out string loi);
            return new TrangThaiHeThongModel
            {
                TrangThaiApi = "Healthy",
                KetNoiCsdl = ok,
                TenCsdl = tenCsdl,
                SoBang = soBang,
                ThongBao = ok ? "Kết nối SQL Server thành công." : $"Lỗi SQL Server: {loi}",
                ThoiGian = DateTime.Now
            };
        }

        public List<VaiTroModel> LayDanhSachVaiTro()
        {
            var dt = _db.ExecuteSProcedureReturnDataTable(out string loi, "sp_VaiTro_LayTatCa");
            if (!string.IsNullOrEmpty(loi))
                dt = _db.ExecuteQuery("SELECT * FROM VaiTro ORDER BY MaVaiTro", out loi);
            if (!string.IsNullOrEmpty(loi)) throw new Exception(loi);
            return dt.ConvertTo<VaiTroModel>();
        }

        public List<DuAnModel> LayDanhSachDuAn()
        {
            var dt = _db.ExecuteSProcedureReturnDataTable(out string loi, "sp_DuAn_LayTatCa");
            if (!string.IsNullOrEmpty(loi))
                dt = _db.ExecuteQuery("SELECT * FROM DuAn WHERE DaXoaMem = 0 ORDER BY MaDuAn DESC", out loi);
            if (!string.IsNullOrEmpty(loi)) throw new Exception(loi);
            return dt.ConvertTo<DuAnModel>();
        }
    }
}
