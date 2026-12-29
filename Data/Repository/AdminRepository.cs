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

    }
}
