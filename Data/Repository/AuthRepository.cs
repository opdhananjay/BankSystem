using AppTwo.Models.Auth;
using AppTwo.Services.Services;
using Microsoft.AspNetCore.Identity;
using System.Data;
using System.Data.SqlClient;

namespace AppTwo.Data.Interfaces
{
    public class AuthRepository:IAuthRepository
    {
        private readonly IConfiguration _configuration;
        private readonly string _connectionString;
        private readonly PasswordHashService _passwordHasher;

        public AuthRepository(IConfiguration configuration,PasswordHashService passwordHashService)
        {
            _connectionString = configuration.GetConnectionString("DefaultConnection");
            _passwordHasher = passwordHashService;
        }


        private async Task<DataTable> GetLginDetails(LoginViewModel request)
        {
            using(SqlConnection con = new SqlConnection(_connectionString))
            {
                await con.OpenAsync();

                using(SqlCommand cmd = new SqlCommand("sp_Login", con))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Username", request.Username);

                    using(SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        public async Task<bool> LoginRepoAsync(LoginViewModel request)
        {
            var dtLogin = await GetLginDetails(request);
            
            if(dtLogin == null || dtLogin.Rows.Count == 0)
            {
                return false;
            }

            var hashPassword = dtLogin.Rows[0]["PasswordHash"].ToString();

            return _passwordHasher.VerifyPassword(hashPassword, request.Password);
        }

        public async Task<object> RegisterAdminAsycRepo(AdminRegistrationRequest request,string passwordHash)
        {
            using (SqlConnection con = new SqlConnection(_connectionString))
            {
                await con.OpenAsync();

                using(SqlCommand cmd = new SqlCommand("sp_RegisterAdmin", con))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Username", request.Username);
                    cmd.Parameters.AddWithValue("@PasswordHash", passwordHash);

                    using(SqlDataReader reader = await cmd.ExecuteReaderAsync())
                    {
                        while(await reader.ReadAsync())
                        {
                            var result = new 
                            { 
                                Success = reader.GetBoolean(reader.GetOrdinal("Success")),
                                Message = reader["Message"]
                            };

                            return result;

                        }
                    }
                }
            }

            return new
            {
                Success = false,
                Message = "No response received from database."
            };
        }


        


    }
}
