using AppTwo.Models.Auth;

namespace AppTwo.Data.Interfaces
{
    public interface IAuthRepository
    {
        Task<object> RegisterAdminAsycRepo(AdminRegistrationRequest request, string passwordHash);
        Task<bool> LoginRepoAsync(LoginViewModel request);

    }
}
