using AppTwo.Data.Interfaces;
using AppTwo.Models.Admin;
using AppTwo.Services.Interfaces;
using System.Data;

namespace AppTwo.Services.Services
{
    public class AdminService: IAdminService
    {
        private readonly IAdminRepository _adminRepository;
       
        public AdminService(IAdminRepository adminRepository)
        {
            _adminRepository = adminRepository;
            
        }

        public async Task<CreateBankResponse> SaveUpdateBankService(CreateBankRequest request)
        {
            DataTable response = await _adminRepository.SaveUpdateBankRepo(request);

            if (response == null || response.Rows.Count == 0)
            {
                return new CreateBankResponse
                {
                    Success = false,
                    Message = "Failed"
                };
            }

            return new CreateBankResponse
            {
                Success = Convert.ToBoolean(response.Rows[0]["Success"]),
                Message = ("" + response.Rows[0]["Message"])
            };
        }
        public async Task<List<EmployeeEntity>> GetEmployees()
        {
            return await _adminRepository.GetEmployeeDetailsRepo();
        }

        public async Task<CreateEmployeeResponse> SaveEmployeeService(EmployeeEntity request)
        {
            DataTable dt = await _adminRepository.SaveEmployeeRepo(request);
            
            if (dt == null || dt.Rows.Count == 0)
            {
                return new CreateEmployeeResponse
                {
                    Success = false,
                    Message = "",
                };
            }

            var row = dt.Rows[0];

            return new CreateEmployeeResponse 
            { 
                Success = Convert.ToBoolean(row["Success"]),
                Message = Convert.ToString(row["Message"]),
                EmployeeId = request.Gaction == "N" ? Convert.ToString(row["EmployeeId"]):"",
                EmployeeNumber = request.Gaction == "N" ? Convert.ToString(row["EmployeeNumber"]):""
            };
        }

        public async Task<List<CustomerEntity>> GetCustomerServiceAsync()
        {
            return await _adminRepository.GetCustomersAsync();
        }
    }
}
