using BLL;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Model;

namespace API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class DuAnController : ControllerBase
    {
        private readonly IHeThongBusiness _bus;
        public DuAnController(IHeThongBusiness bus) => _bus = bus;

        [HttpGet("get-all")]
        public IActionResult LayTatCa() => Ok(_bus.LayDanhSachDuAn());

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpPost("create")]
        public IActionResult Them([FromBody] DuAnModel model)
            => Ok(new { thongBao = "Khai báo API Thêm dự án (triển khai Tuần 4).", model.TenDuAn });

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpPut("update/{id:int}")]
        public IActionResult Sua(int id, [FromBody] DuAnModel model)
            => Ok(new { thongBao = "Khai báo API Sửa dự án (triển khai Tuần 4).", id });

        [Authorize(Roles = VaiTroHangSo.QuanTri)]
        [HttpDelete("delete/{id:int}")]
        public IActionResult XoaMem(int id)
            => Ok(new { thongBao = "Khai báo API Xóa mềm dự án (triển khai Tuần 4).", id });
    }
}
