using AppTwo.Data.Interfaces;
using AppTwo.Models.Admin;

namespace AppTwo.Services.Interfaces
{
    public class BankService : IBankService
    {
        private readonly IBankRepository _bankRepository;
        public BankService(IBankRepository bankRepository)
        {
            _bankRepository = bankRepository;
        }

        public async Task<List<BankEntity>> GetBankListServiceAsync()
        {
            return await _bankRepository.GetBankListRepoAsync();
        }
    }

}
