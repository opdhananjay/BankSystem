namespace AppTwo.Models.Admin
{
    public class CreateBankRequest
    {
        public int? BankId { get; set; }
        public string BankName { get; set; }
        public string BankCode { get; set; }
        public string Status { get; set; }
    }
}
