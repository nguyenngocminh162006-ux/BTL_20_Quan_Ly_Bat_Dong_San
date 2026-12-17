using DAL;
using Model;

namespace BLL
{
    public class HeThongBusiness : IHeThongBusiness
    {
        private readonly IHeThongRepository _repo;
        public HeThongBusiness(IHeThongRepository repo) => _repo = repo;

        public TrangThaiHeThongModel KiemTraSucKhoe() => _repo.KiemTraSucKhoe();
        public List<VaiTroModel> LayDanhSachVaiTro() => _repo.LayDanhSachVaiTro();
        public List<DuAnModel> LayDanhSachDuAn() => _repo.LayDanhSachDuAn();
    }
}
