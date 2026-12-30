using AppTwo.Data.Interfaces;
using AppTwo.Models.Admin;
using System.Data.SqlClient;

namespace AppTwo.Data.Repository
{
    public class BankRepository: IBankRepository
    {
        private readonly string _connectionString;
        private readonly IConfiguration _configuration;
        public BankRepository(IConfiguration configuration)
        {
            _configuration = configuration;
            _connectionString = _configuration.GetConnectionString("DefaultConnection");
        }

        public async Task<List<BankEntity>> GetBankListRepoAsync()
        {
            var query = @"SELECT BankId, BankName, BankCode, Status, CreatedAt FROM Banks WHERE Status = 'Active'";

            List<BankEntity> banks = new List<BankEntity>();

            using (SqlConnection con = new SqlConnection(_connectionString))
            {
                await con.OpenAsync();

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using(SqlDataReader reader = await cmd.ExecuteReaderAsync())
                    {
                        while(await reader.ReadAsync())
                        {
                            banks.Add(new BankEntity
                            {
                                BankId =  Convert.ToInt32(reader["BankId"]),
                                BankName = reader["BankName"].ToString(),
                                BankCode = reader["BankCode"].ToString(),
                                Status = reader["Status"].ToString(),
                                CreatedAt = Convert.ToDateTime(reader["CreatedAt"])
                            });
                        }
                    }       
                }
            }

            return banks;
        }

    }
}
