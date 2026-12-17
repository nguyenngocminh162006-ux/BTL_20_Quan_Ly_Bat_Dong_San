using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class KycController : ControllerBase
    {
        [Authorize(Roles = VaiTroHangSo.KhachHang)]
        [HttpPost("nop-ho-so")]
        public IActionResult NopHoSo([FromBody] HoSoXacMinhDanhTinhModel model)
            => Ok(new { thongBao = "Khai báo API Nộp hồ sơ KYC (Tuần 3).", model.LoaiGiayTo });

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpGet("cho-duyet")]
        public IActionResult DanhSachChoDuyet()
            => Ok(new { thongBao = "Khai báo API Danh sách KYC chờ duyệt (Tuần 3)." });

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpPut("duyet/{id:int}")]
        public IActionResult Duyet(int id, bool chapNhan)
            => Ok(new { thongBao = "Khai báo API Duyệt KYC (Tuần 3).", id, chapNhan });
    }
}
