using AppTwo.Models;
using AppTwo.Models.Admin;
using AppTwo.Services.Interfaces;
using Microsoft.AspNetCore.Mvc;
using System.Threading.Tasks;

namespace AppTwo.Controllers
{
    public class BankController : Controller
    {
        private readonly IBankService _bankService;

        public BankController(IBankService bankService)
        {
            _bankService = bankService;
        }  
        public async Task<IActionResult> Index()
        {
            var model = new BankViewEntity();
            model.Banks = await _bankService.GetBankListServiceAsync();
            return View(model);
        }

        








    }
}
