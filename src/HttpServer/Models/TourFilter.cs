using System.Collections.Generic;
using HttpServer.Http;

namespace HttpServer.Models
{
    public class TourFilter
    {
        public int? MinPrice { get; set; }
        public int? MaxPrice { get; set; }

        public string? DepartureCity { get; set; }

        public List<string> Resorts { get; } = new();

        public int? MinStars { get; set; }
        public int? MaxStars { get; set; }
        public string? RatingLevel { get; set; }

        public List<int> Months { get; } = new();
        public List<int> Nights { get; } = new();
        public bool Nights14Plus { get; set; }

        public List<int> Meals { get; } = new();

        public List<string> Types { get; } = new();

        public List<string> Operators { get; } = new();

        public static TourFilter Build(HttpContext context)
        {
            var q = System.Web.HttpUtility.ParseQueryString(context.Request.Url.Query);

            var filter = new TourFilter
            {
                MinPrice = ReadInt(q["priceMin"]),
                MaxPrice = ReadInt(q["priceMax"]),
                DepartureCity = q["city"],
                RatingLevel = q["rating"]
            };

            var starsValue = q["starsMin"];
            if (starsValue == "low")
            {
                filter.MinStars = 1;
                filter.MaxStars = 3;
            }
            else if (int.TryParse(starsValue, out var exact))
            {
                filter.MinStars = exact;
                filter.MaxStars = exact;
            }

            foreach (var key in q.AllKeys)
            {
                if (string.IsNullOrWhiteSpace(key)) continue;
                if (!ReadBool(q[key])) continue;

                if (key.StartsWith("resort_"))
                    filter.Resorts.Add(key["resort_".Length..].ToLowerInvariant());

                if (key.StartsWith("meal_") &&
                    int.TryParse(key["meal_".Length..], out var mealId))
                    filter.Meals.Add(mealId);

                if (key.StartsWith("type_"))
                    filter.Types.Add(key["type_".Length..].ToLowerInvariant());

                if (key.StartsWith("operator_"))
                    filter.Operators.Add(key["operator_".Length..].ToLowerInvariant());

                if (key == "month_december") filter.Months.Add(12);
                if (key == "month_january") filter.Months.Add(1);

                if (key == "nights_14_plus")
                    filter.Nights14Plus = true;
                else if (key.StartsWith("nights_") &&
                         int.TryParse(key["nights_".Length..], out var n))
                    filter.Nights.Add(n);
            }

            return filter;
        }

        private static int? ReadInt(string? v)
            => int.TryParse(v, out var i) ? i : null;

        private static bool ReadBool(string? v)
            => v == "1" || v == "true" || v == "on";
    }
}
