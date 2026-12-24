using System.ComponentModel.DataAnnotations;

namespace AppTwo.Models.Auth
{
    public class CustomerRegistrationViewModel
    {
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Mobile { get; set; }
        public string Address { get; set; }

        public string Username { get; set; }
        public string Password { get; set; }
        public string ConfirmPassword { get; set; }
    }
}
