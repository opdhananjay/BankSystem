using AppTwo.Data.Interfaces;
using AppTwo.Models.Admin;
using System.Data;
using System.Data.SqlClient;

namespace AppTwo.Data.Repository
{
    public class AdminRepository: IAdminRepository
    {
        private readonly string _connectionString;
        public AdminRepository(IConfiguration configuration)
        {
            _connectionString = configuration.GetConnectionString("DefaultConnection");
        }

        public async Task<DataTable> SaveUpdateBankRepo(CreateBankRequest request)
        {
            using(SqlConnection connection = new SqlConnection(_connectionString))
            {
                await connection.OpenAsync();

                using(SqlCommand cmd = new SqlCommand("sp_SaveUpdateBank", connection))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@BankId",request.BankId);
                    cmd.Parameters.AddWithValue("@BankName", request.BankName);
                    cmd.Parameters.AddWithValue("@BankCode", request.BankCode);
                    cmd.Parameters.AddWithValue("@Status", request.Status);

                    using(SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        public async Task<List<EmployeeEntity>> GetEmployeeDetailsRepo()
        {
            List<EmployeeEntity> list = new List<EmployeeEntity>();

            using(SqlConnection connection = new SqlConnection(_connectionString))
            {
                await connection.OpenAsync();

                using(SqlCommand cmd = new SqlCommand("sp_GetEmployees", connection))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    
                    using(SqlDataReader reader = await cmd.ExecuteReaderAsync())
                    {
                        while(await reader.ReadAsync())
                        {
                            var obj = new EmployeeEntity
                            {
                                EmployeeId = Convert.ToInt32(reader["EmployeeId"]),
                                EmployeeNumber = Convert.ToString(reader["EmployeeNumber"]),
                                FullName = Convert.ToString(reader["FullName"]),
                                Email = Convert.ToString(reader["Email"]),
                                Mobile = Convert.ToString(reader["Mobile"]),
                                Status = Convert.ToString(reader["Status"]),
                                BankId = Convert.ToInt32(reader["BankId"]),
                                CreatedAt = Convert.ToDateTime(reader["CreatedAt"]),
                                BankName = Convert.ToString(reader["BankName"])
                            };

                            list.Add(obj);
                        }
                    }
                }
            }

            return list;
        }

        public async Task<DataTable> SaveEmployeeRepo(EmployeeEntity request)
        {
            using(SqlConnection connection = new SqlConnection(_connectionString))
            {
                await connection.OpenAsync();

                using(SqlCommand cmd = new SqlCommand("", connection))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    using(SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dataTable = new DataTable();
                        adapter.Fill(dataTable);
                        return dataTable;
                    }
                }
            }
        }
    }
}
