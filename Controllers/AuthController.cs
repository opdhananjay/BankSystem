using AppTwo.Models.Auth;
using AppTwo.Services.Interfaces;
using Microsoft.AspNetCore.Mvc;
using System.Threading.Tasks;

namespace AppTwo.Controllers
{
    [Route("[controller]")]
    [ApiController]
    public class AuthController : Controller
    {
        private readonly IAuthService _authService;
        public AuthController(IAuthService authService)
        {
            _authService = authService;
        }

        // Razor View
        [HttpGet("/")]
        public IActionResult Login()
        {
            return View();
        }

        // Razor View
        [HttpGet("/Auth/Register")]
        public IActionResult Register()
        {
            return View();
        }

        [HttpPost("Login")]
        public async Task<IActionResult> Login([FromBody] LoginViewModel mdl)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(new
                {
                    success = false,
                    message = "Please enter valid login details."
                });
            }

            var result = await _authService.LoginServiceRepository(mdl);

            if (!result)
            {
                return Ok(new
                {
                    success = false,
                    message = "Login Unsuccessful",
                });
            }

            return Ok(new
            {
                success = result,
                message = "Login successful.",
                redirectUrl = "/Admin/Dashboard"
            });
        }



        [HttpPost("RegisterAdmin")]
        public async Task<IActionResult> RegisterAdmin([FromBody] AdminRegistrationRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _authService.RegisterAdminAsync(request);
            return Json(response);  
        }








    }
}
