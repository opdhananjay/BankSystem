namespace AppTwo.Models.Admin
{
    public class EmployeeViewEntity
    {
        public List<EmployeeEntity> Employees { get; set; } = new();
        public List<BankEntity> Banks { get; set; } = new();
    }
}
