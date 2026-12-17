using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CanHoController : ControllerBase
    {
        [HttpGet("tim-kiem")]
        public IActionResult TimKiem(string tinhThanh = null, long? giaTu = null, long? giaDen = null, int trang = 1)
            => Ok(new { thongBao = "Khai báo API Tìm kiếm & lọc giá căn hộ (Tuần 4).", tinhThanh, giaTu, giaDen, trang });

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpPost("create")]
        public IActionResult Them([FromBody] CanHoModel model)
            => Ok(new { thongBao = "Khai báo API Thêm căn hộ (Tuần 4).", model.MaSoCan });
    }
}
