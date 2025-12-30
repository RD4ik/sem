using System.Linq;
using HttpServer.Models;
using HttpServer.Orm;
using System.Collections.Generic;

namespace HttpServer.Data.Repositories
{
    public class TourRepository : ITourRepository
    {
        private readonly string _connectionString;

        public TourRepository(string connectionString)
        {
            _connectionString = connectionString;
        }

        private DbContext OpenDb() => new DbContext(_connectionString);

        public IEnumerable<Tour> GetAll()
        {
            using var db = OpenDb();
            var tours = db.GetAll<Tour>().ToList();
            AttachCities(db, tours);
            return tours;
        }

        public Tour? GetById(int id)
        {
            using var db = OpenDb();
            var tour = db.GetById<Tour>(id);
            if (tour == null) return null;

            tour.City = db.GetById<City>(tour.CityId);
            return tour;
        }

        public IEnumerable<Tour> Search(string? text)
        {
            using var db = OpenDb();
            var tours = db.GetAll<Tour>().ToList();

            if (!string.IsNullOrWhiteSpace(text))
            {
                tours = tours.Where(t =>
                    (t.Title ?? "").Contains(text, System.StringComparison.OrdinalIgnoreCase) ||
                    (t.Description ?? "").Contains(text, System.StringComparison.OrdinalIgnoreCase)
                ).ToList();
            }

            AttachCities(db, tours);
            return tours;
        }

        public IEnumerable<Tour> Search(TourFilter filter)
        {
            using var db = OpenDb();
            var tours = db.GetAll<Tour>().ToList();

            if (filter.MinPrice.HasValue)
                tours = tours.Where(t => t.Price >= filter.MinPrice.Value).ToList();

            if (filter.MaxPrice.HasValue)
                tours = tours.Where(t => t.Price <= filter.MaxPrice.Value).ToList();

            if (filter.MinStars.HasValue && filter.MaxStars.HasValue)
            {
                tours = tours.Where(t =>
                    t.Stars >= filter.MinStars.Value &&
                    t.Stars <= filter.MaxStars.Value
                ).ToList();
            }

            if (!string.IsNullOrWhiteSpace(filter.RatingLevel))
            {
                tours = filter.RatingLevel switch
                {
                    "excellent" => tours.Where(t => t.Rating >= 8).ToList(),
                    "normal"    => tours.Where(t => t.Rating >= 6 && t.Rating < 8).ToList(),
                    "bad"       => tours.Where(t => t.Rating < 6).ToList(),
                    _           => tours
                };
            }

            if (filter.Months.Any())
                tours = tours.Where(t => filter.Months.Contains(t.StartDate.Month)).ToList();

            if (filter.Nights.Any() || filter.Nights14Plus)
            {
                tours = tours.Where(t =>
                    (filter.Nights14Plus && t.Nights >= 14) ||
                    filter.Nights.Contains(t.Nights)
                ).ToList();
            }

            if (filter.Meals.Any())
            {
                tours = tours.Where(t =>
                    filter.Meals.Contains(t.MealId)
                ).ToList();
            }

            if (filter.Types.Any())
            {
                tours = tours.Where(t =>
                    !string.IsNullOrWhiteSpace(t.Type) &&
                    filter.Types.Contains(t.Type.ToLowerInvariant())
                ).ToList();
            }

            if (filter.Operators.Any())
            {
                tours = tours.Where(t =>
                    !string.IsNullOrWhiteSpace(t.Operator) &&
                    filter.Operators.Contains(t.Operator.ToLowerInvariant())
                ).ToList();
            }

            AttachCities(db, tours);

            if (filter.Resorts.Any())
            {
                tours = tours.Where(t =>
                    t.City != null &&
                    filter.Resorts.Contains(t.City.Name.ToLowerInvariant())
                ).ToList();
            }

            return tours;
        }

        public void Create(Tour tour)
        {
            using var db = OpenDb();
            db.Insert(tour);
        }

        public void Update(Tour tour)
        {
            using var db = OpenDb();
            db.Update(tour);
        }

        public void Delete(int id)
        {
            using var db = OpenDb();
            db.Delete<Tour>(id);
        }

        private static void AttachCities(DbContext db, IList<Tour> tours)
        {
            if (tours.Count == 0) return;

            var cityIds = tours.Select(t => t.CityId).Distinct().ToList();
            var cities = db.GetAll<City>()
                           .Where(c => cityIds.Contains(c.Id))
                           .ToDictionary(c => c.Id);

            foreach (var tour in tours)
                if (cities.TryGetValue(tour.CityId, out var city))
                    tour.City = city;
        }
    }
}
