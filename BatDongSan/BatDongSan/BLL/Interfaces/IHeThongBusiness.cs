using Model;

namespace BLL
{
    public interface IHeThongBusiness
    {
        TrangThaiHeThongModel KiemTraSucKhoe();
        List<VaiTroModel> LayDanhSachVaiTro();
        List<DuAnModel> LayDanhSachDuAn();
    }
}
