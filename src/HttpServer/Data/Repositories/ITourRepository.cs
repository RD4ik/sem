using System.Collections.Generic;
using HttpServer.Models;

namespace HttpServer.Data.Repositories
{
    public interface ITourRepository
    {
        IEnumerable<Tour> GetAll();
        Tour? GetById(int id);
        IEnumerable<Tour> Search(string text);
        IEnumerable<Tour> Search(TourFilter filter);

        void Create(Tour tour);
        void Update(Tour tour);
        void Delete(int id);
    }
}
