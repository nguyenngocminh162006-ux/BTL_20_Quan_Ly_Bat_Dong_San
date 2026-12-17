using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class HoaDonController : ControllerBase
    {
        [Authorize(Roles = VaiTroHangSo.QuanTri + "," + VaiTroHangSo.MoiGioi)]
        [HttpPost("create")]
        public IActionResult LapHoaDon([FromBody] HoaDonModel model)
            => Ok(new { thongBao = "Khai báo API Lập hóa đơn (Tuần 6).", model.SoHoaDon });
    }
}
