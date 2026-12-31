namespace AppTwo.Models.Admin
{
    public class EmployeeEntity
    {
        public int? EmployeeId { get; set; }
        public string? EmployeeNumber { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Mobile { get; set; }
        public int? BankId { get; set; }
        public string? Status { get; set; }
        public DateTime? CreatedAt { get; set; }
        public string? BankName { get; set; }
        public string? UserName { get; set; }
        public string? Password { get; set; }
        public string? Gaction { get; set; }
    }
}
