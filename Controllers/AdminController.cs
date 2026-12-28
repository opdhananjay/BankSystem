using Microsoft.AspNetCore.Mvc;

namespace AppTwo.Controllers
{
    public class AdminController : Controller
    {
        public IActionResult Dashboard()
        {
            return View();
        }
    }
}
