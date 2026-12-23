using AppTwo.Models;

namespace AppTwo.Services.Interfaces
{
    public interface IBankService
    {
        Task<List<BankEntity>> GetBankListServiceAsync();
    }
}
