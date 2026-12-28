using Microsoft.AspNetCore.Mvc;

namespace AppTwo.Controllers
{
    public class EmployeeController : Controller
    {
        public IActionResult Dashboard()
        {
            return View();
        }

    }
}
