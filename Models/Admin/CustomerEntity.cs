namespace AppTwo.Models.Admin
{
    public class CustomerEntity
    {
        public int? CustomerId { get; set; }
        public string? CustomerNumber { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Mobile { get; set; }
        public string Address { get; set; }
        public string Status { get; set; }
        public DateTime? CreatedAt { get; set; }

        public string? UserName { get; set; }
        public string? Password { get; set; }
        public string? Gaction { get; set; }
    }
}
