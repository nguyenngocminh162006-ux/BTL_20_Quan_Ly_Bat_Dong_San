using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize(Roles = VaiTroHangSo.QuanTri)]
    public class BaoCaoController : ControllerBase
    {
        [HttpGet("dashboard")]
        public IActionResult Dashboard()
            => Ok(new { thongBao = "Khai báo API Dashboard thống kê (Tuần 7)." });

        [HttpGet("xuat-pdf")]
        public IActionResult XuatPdf()
            => Ok(new { thongBao = "Khai báo API Xuất báo cáo PDF (Tuần 7)." });
    }
}
