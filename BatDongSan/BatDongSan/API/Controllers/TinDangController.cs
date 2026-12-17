using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class TinDangController : ControllerBase
    {
        [HttpGet("cong-khai")]
        public IActionResult CongKhai()
            => Ok(new { thongBao = "Khai báo API Xem tin đăng công khai (Tuần 5)." });

        [Authorize(Roles = VaiTroHangSo.MoiGioi)]
        [HttpPost("create")]
        public IActionResult DangTin([FromBody] TinDangModel model)
            => Ok(new { thongBao = "Khai báo API Đăng tin bán/cho thuê (Tuần 5).", model.TieuDe });

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpPut("duyet/{id:int}")]
        public IActionResult DuyetTin(int id, bool chapNhan)
            => Ok(new { thongBao = "Khai báo API Duyệt/Trả lại tin đăng (Tuần 5).", id, chapNhan });
    }
}
