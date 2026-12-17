using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class HoaHongController : ControllerBase
    {
        [Authorize(Roles = VaiTroHangSo.QuanTri + "," + VaiTroHangSo.MoiGioi)]
        [HttpGet("danh-sach")]
        public IActionResult DanhSach()
            => Ok(new { thongBao = "Khai báo API Danh sách hoa hồng môi giới (Tuần 6)." });

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpPut("chi-tra/{id:int}")]
        public IActionResult ChiTra(int id)
            => Ok(new { thongBao = "Khai báo API Chi trả hoa hồng (Tuần 6).", id });
    }
}
