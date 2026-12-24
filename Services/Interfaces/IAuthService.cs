using AppTwo.Models.Auth;

namespace AppTwo.Services.Interfaces
{
    public interface IAuthService
    {
        Task<object> RegisterAdminAsync(AdminRegistrationRequest request);
        Task<bool> LoginServiceRepository(LoginViewModel request);
    }
}
