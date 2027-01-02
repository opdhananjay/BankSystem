using AppTwo.Models.Admin;
using System.Data;

namespace AppTwo.Services.Interfaces
{
    public interface IAdminService
    {
        Task<CreateBankResponse> SaveUpdateBankService(CreateBankRequest request);
        Task<List<EmployeeEntity>> GetEmployees();
        Task<CreateEmployeeResponse> SaveEmployeeService(EmployeeEntity request);
        Task<List<CustomerEntity>> GetCustomerServiceAsync();
    }
}
