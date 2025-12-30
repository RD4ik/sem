using HttpServer.Orm;

namespace HttpServer.Models
{
    [Table("countries")]
    public class Country
    {
        [Key] public int Id { get; set; }

        [Column("name")]
        public string Name { get; set; } = "";
    }
}
