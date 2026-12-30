using AppTwo.Models.Admin;

namespace AppTwo.Data.Interfaces
{
    public interface IBankRepository
    {
        Task<List<BankEntity>> GetBankListRepoAsync();
    }
}
