using AppTwo.Models;
using AppTwo.Models.Admin;
using AppTwo.Services.Interfaces;
using Microsoft.AspNetCore.Mvc;

namespace AppTwo.Controllers
{
    public class AdminController : Controller
    {
        private readonly IBankService _bankService;
        private readonly IAdminService _adminService;
        public AdminController(IBankService bankService,IAdminService adminService)
        {
            _bankService = bankService;
            _adminService = adminService;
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
            if(request is null)
            {
                return BadRequest();
            }

            var response = await _adminService.SaveUpdateBankService(request);
            return Ok(response);
        }
        public async Task<IActionResult> Employees()
        {
            var model = new EmployeeViewEntity();
            model.Banks = await _bankService.GetBankListServiceAsync();
            model.Employees = await _adminService.GetEmployees();
            return View(model);
        }
        public async Task<IActionResult> CreateEmployee([FromBody] EmployeeEntity request)
        {
            if(request is null)
            {
                return BadRequest();
            }
            var response = await _adminService.SaveEmployeeService(request);
            return Ok(response);
        }

        public async Task<IActionResult> Customers()
        {
            var model = new CustomerViewEntity();
            model.Customers = await _adminService.GetCustomerServiceAsync();
            return View(model);
        }

        public async Task<IActionResult> CreateCustomer([FromBody] CustomerEntity customerEntity)
        {

            return Ok();
        }







    }
}
