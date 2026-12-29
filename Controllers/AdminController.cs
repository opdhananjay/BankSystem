using AppTwo.Models;
using AppTwo.Models.Admin;
using AppTwo.Services.Interfaces;
using Microsoft.AspNetCore.Mvc;

namespace AppTwo.Controllers
{
    public class AdminController : Controller
    {
        private readonly IBankService _bankService;
        public AdminController(IBankService bankService)
        {
            _bankService = bankService;
        }

        public IActionResult Dashboard()
        {
            return View();
        }

        public async Task<IActionResult> Banks()
        {
            var model = new BankViewEntity();
            model.Banks = await _bankService.GetBankListServiceAsync();
            return View(model);
        }

        public async Task<IActionResult> CreateBank([FromBody] CreateBankRequest request)
        {
            return Ok();
        }



    }
}
