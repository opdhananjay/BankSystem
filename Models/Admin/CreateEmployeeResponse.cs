namespace AppTwo.Models.Admin
{
    public class CreateEmployeeResponse
    {
        public bool Success { get; set; }
        public string Message { get; set; }
        public string EmployeeId { get; set; }
        public string EmployeeNumber { get; set; }
    }
}
