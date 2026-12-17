using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class HopDongController : ControllerBase
    {
        [Authorize(Roles = VaiTroHangSo.MoiGioi)]
        [HttpPost("create")]
        public IActionResult TaoHopDong([FromBody] HopDongModel model)
            => Ok(new { thongBao = "Khai báo API Khởi tạo hợp đồng (Tuần 6).", model.SoHopDong });

        [Authorize(Roles = VaiTroHangSo.KhachHang)]
        [HttpPost("{id:int}/ky")]
        public IActionResult KyTrucTuyen(int id)
            => Ok(new { thongBao = "Khai báo API Ký hợp đồng trực tuyến (Tuần 6).", id });

        [Authorize]
        [HttpGet("{id:int}/xuat-pdf")]
        public IActionResult XuatPdf(int id)
            => Ok(new { thongBao = "Khai báo API Xuất PDF hợp đồng (Tuần 6).", id });
    }
}
