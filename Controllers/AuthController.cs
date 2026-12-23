using Microsoft.AspNetCore.Mvc;

namespace AppTwo.Controllers
{
    public class AuthController : Controller
    {

        
        public async Task<IActionResult> Login()
        {

            return View();
        }


    }
}
