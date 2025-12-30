using HttpServer.Orm;

namespace HttpServer.Models
{
    [Table("cities")]
    public class City
    {
        [Key] public int Id { get; set; }

        [Column("name")]
        public string Name { get; set; } = "";

        [Column("country_id")]
        public int CountryId { get; set; }

        public Country? Country { get; set; }
    }
}
