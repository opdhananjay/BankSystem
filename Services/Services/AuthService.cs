using AppTwo.Data.Interfaces;
using AppTwo.Models.Auth;
using AppTwo.Services.Interfaces;

namespace AppTwo.Services.Services
{
    public class AuthService: IAuthService
    {
        private readonly IAuthRepository _authRepository;
        private readonly PasswordHashService _passwordHashService;

        public AuthService(IAuthRepository authRepository,PasswordHashService passwordHashService)
        {
            _authRepository = authRepository;
            _passwordHashService = passwordHashService;
        }

        public async Task<object> RegisterAdminAsync(AdminRegistrationRequest request)
        {
            string passwordHash = _passwordHashService.HashPassword(request.Password);
            var response = await _authRepository.RegisterAdminAsycRepo(request, passwordHash);
            return response;
        }

        public async Task<bool> LoginServiceRepository(LoginViewModel request)
        {
            return await _authRepository.LoginRepoAsync(request);
        }

    }
}
