using AppTwo.Data.Interfaces;
using AppTwo.Models.Admin;
using AppTwo.Services.Services;
using System.Data;
using System.Data.SqlClient;

namespace AppTwo.Data.Repository
{
    public class AdminRepository: IAdminRepository
    {
        private readonly string _connectionString;
        private readonly PasswordHashService _passwordHashService;
        public AdminRepository(IConfiguration configuration,PasswordHashService passwordHashService)
        {
            _connectionString = configuration.GetConnectionString("DefaultConnection");
            _passwordHashService = passwordHashService;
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
                                BankName = Convert.ToString(reader["BankName"]),
                                UserName = Convert.ToString(reader["UserName"])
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

                if(request.Gaction == "N")
                {
                    using (SqlCommand cmd = new SqlCommand("sp_RegisterEmployee", connection))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@FullName", request.FullName);
                        cmd.Parameters.AddWithValue("@Email", request.Email);
                        cmd.Parameters.AddWithValue("@Mobile", request.Mobile);
                        cmd.Parameters.AddWithValue("@BankId", request.BankId);
                        cmd.Parameters.AddWithValue("@Username", request.UserName);
                        cmd.Parameters.AddWithValue("@PasswordHash", _passwordHashService.HashPassword(request.Password));

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dataTable = new DataTable();
                            adapter.Fill(dataTable);
                            return dataTable;
                        }
                    }
                }
                else
                {
                    using (SqlCommand cmd = new SqlCommand("sp_UpdateEmployee", connection))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@FullName", request.FullName);
                        cmd.Parameters.AddWithValue("@Email", request.Email);
                        cmd.Parameters.AddWithValue("@Mobile", request.Mobile);
                        cmd.Parameters.AddWithValue("@BankId", request.BankId);
                        cmd.Parameters.AddWithValue("@Username", request.UserName);
                        cmd.Parameters.AddWithValue("@EmployeeId", request.EmployeeId);
                        cmd.Parameters.AddWithValue("@Status", request.Status);

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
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
}
