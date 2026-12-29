using AppTwo.Models.Admin;
using AppTwo.Models.Auth;
using System.Data;

namespace AppTwo.Data.Interfaces
{
    public interface IAdminRepository
    {
        Task<DataTable> SaveUpdateBankRepo(CreateBankRequest request);
    }
}
