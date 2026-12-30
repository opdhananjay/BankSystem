using AppTwo.Models.Admin;

namespace AppTwo.Services.Interfaces
{
    public interface IBankService
    {
        Task<List<BankEntity>> GetBankListServiceAsync();
    }
}
