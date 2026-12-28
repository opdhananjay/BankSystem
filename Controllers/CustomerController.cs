using Microsoft.AspNetCore.Mvc;

namespace AppTwo.Controllers
{
    public class CustomerController : Controller
    {
        public IActionResult Dashboard()
        {
            return View();
        }
    }
}
