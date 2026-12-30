namespace AppTwo.Models.Admin
{
    public class BankEntity
    {
        public int BankId { get; set; }
        public string BankName { get; set; }
        public string BankCode { get; set; }
        public string Status { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}
