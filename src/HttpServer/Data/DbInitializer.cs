using Npgsql;

namespace HttpServer.Data
{
    public static class DbInitializer
    {
        public static void Init(string connectionString)
        {
            using var conn = new NpgsqlConnection(connectionString);
            conn.Open();
        }
    }
}
