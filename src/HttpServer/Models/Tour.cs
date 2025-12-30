using System;
using System.Linq;
using HttpServer.Orm;

namespace HttpServer.Models
{
    [Table("tours")]
    public class Tour
    {
        [Key]
        public int Id { get; set; }

        [Column("title")]
        public string Title { get; set; }

        [Column("description")]
        public string Description { get; set; }

        [Column("price")]
        public decimal Price { get; set; }

        [Column("start_date")]
        public DateOnly StartDate { get; set; }

        [Column("end_date")]
        public DateOnly EndDate { get; set; }

        [Column("stars")]
        public int Stars { get; set; }

        [Column("rating")]
        public double Rating { get; set; }

        [Column("city_id")]
        public int CityId { get; set; }

        [Column("meal_id")]
        public int MealId { get; set; }

        [Column("type")]
        public string Type { get; set; }

        [Column("operator")]
        public string Operator { get; set; }

        [Column("images")]
        public string ImagesRaw { get; set; }

        public City City { get; set; }

        public string Image1
        {
            get
            {
                if (string.IsNullOrWhiteSpace(ImagesRaw))
                    return "";

                return ImagesRaw
                    .Split(',', StringSplitOptions.RemoveEmptyEntries)
                    .Select(x => x.Trim())
                    .FirstOrDefault() ?? "";
            }
        }

        public int Nights =>
            Math.Max(0, EndDate.DayNumber - StartDate.DayNumber);

        public string MealType => MealId switch
        {
            1 => "Без питания",
            2 => "Завтрак",
            3 => "Полупансион",
            4 => "Все включено",
            5 => "Ультра все включено",
            _ => "Без питания"
        };

        public bool IsMeal1 => MealId == 1;
        public bool IsMeal2 => MealId == 2;
        public bool IsMeal3 => MealId == 3;
        public bool IsMeal4 => MealId == 4;
        public bool IsMeal5 => MealId == 5;
    }
}
