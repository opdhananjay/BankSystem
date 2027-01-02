using AppTwo.Data.Interfaces;
using AppTwo.Models.Admin;

namespace AppTwo.Services.Interfaces
{
    public class BankService : IBankService
    {
        private readonly IBankRepository _bankRepository;
        private readonly IAdminRepository _adminRepository;
        public BankService(IBankRepository bankRepository, IAdminRepository adminRepository)
        {
            _bankRepository = bankRepository;
            _adminRepository = adminRepository;
        }

        public async Task<List<BankEntity>> GetBankListServiceAsync()
        {
            return await _bankRepository.GetBankListRepoAsync();
        }
    }

}
