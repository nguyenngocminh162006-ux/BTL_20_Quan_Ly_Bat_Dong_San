using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class TaiKhoanController : ControllerBase
    {
        [HttpPost("dang-ky")]
        public IActionResult DangKy(string email, string hoTen)
            => Ok(new { thongBao = "Khai báo API Đăng ký (Tuần 3).", email, hoTen });

        [HttpPost("dang-nhap")]
        public IActionResult DangNhap(string email)
            => Ok(new { thongBao = "Khai báo API Đăng nhập cấp JWT (Tuần 3).", email });

        [HttpPost("dat-lai-mat-khau")]
        public IActionResult DatLaiMatKhau(string email)
            => Ok(new { thongBao = "Khai báo API Đặt lại mật khẩu (Tuần 3).", email });

        [Authorize]
        [HttpGet("thong-tin")]
        public IActionResult ThongTinCaNhan()
            => Ok(new { thongBao = "Khai báo API Thông tin cá nhân yêu cầu Bearer JWT (Tuần 3)." });
    }
}
