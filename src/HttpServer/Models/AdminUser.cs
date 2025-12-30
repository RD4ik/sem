using HttpServer.Orm;

namespace HttpServer.Models
{
    [Table("admin_users")]
    public class AdminUser
    {
        [Key] public int Id { get; set; }

        [Column("login")]
        public string Login { get; set; } = "";

        [Column("password_hash")]
        public string PasswordHash { get; set; } = "";
    }
}
