using AppTwo.Models;

namespace AppTwo.Data.Interfaces
{
    public interface IBankRepository
    {
        Task<List<BankEntity>> GetBankListRepoAsync();
    }
}
