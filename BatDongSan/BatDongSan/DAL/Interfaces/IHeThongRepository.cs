using Model;

namespace DAL
{
    public interface IHeThongRepository
    {
        TrangThaiHeThongModel KiemTraSucKhoe();
        List<VaiTroModel> LayDanhSachVaiTro();
        List<DuAnModel> LayDanhSachDuAn();
    }
}
