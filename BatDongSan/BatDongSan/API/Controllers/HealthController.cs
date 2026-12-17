using BLL;
using Microsoft.AspNetCore.Mvc;

namespace API.Controllers
{
    [ApiController]
    public class HealthController : ControllerBase
    {
        private readonly IHeThongBusiness _bus;
        public HealthController(IHeThongBusiness bus) => _bus = bus;

        [HttpGet("/health")]
        public IActionResult KiemTraSucKhoe()
        {
            var kq = _bus.KiemTraSucKhoe();
            return kq.KetNoiCsdl ? Ok(kq) : StatusCode(503, kq);
        }

        [HttpGet("api/vaitro")]
        public IActionResult LayVaiTro() => Ok(_bus.LayDanhSachVaiTro());
    }
}
