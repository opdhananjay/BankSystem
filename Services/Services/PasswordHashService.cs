using Microsoft.AspNetCore.Identity;

namespace AppTwo.Services.Services
{
    public class PasswordHashService
    {
        private readonly PasswordHasher<object> _passwordHasher;

        public PasswordHashService()
        {
            _passwordHasher = new PasswordHasher<object>();
        }

        // Generate a secure hash from the plain password.
        public string HashPassword(string password)
        {
            return _passwordHasher.HashPassword(null!, password);
        }

        // Verify entered password against the stored hash.
        public bool VerifyPassword(string hashedPassword, string enteredPassword)
        {
            var result = _passwordHasher.VerifyHashedPassword(
                null!,
                hashedPassword,
                enteredPassword
            );

            return result != PasswordVerificationResult.Failed;
        }
    }
}