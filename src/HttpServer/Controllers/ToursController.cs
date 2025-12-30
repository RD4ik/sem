using System.Linq;
using System.Text.Json;
using System.Threading.Tasks;
using HttpServer.Http;
using HttpServer.Mvc;
using HttpServer.Data.Repositories;
using HttpServer.Models;

namespace HttpServer.Controllers
{
    public class ToursController : Controller
    {
        private readonly ITourRepository _repo;

        public ToursController(HttpContext ctx, string cs)
            : base(ctx, cs)
        {
            _repo = new TourRepository(cs);
        }

        public Task Search()
        {
            var query = Context.Request.QueryString["q"];
            var tours = _repo.Search(query);

            var model = new
            {
                Title = "Поиск туров",
                Query = query ?? "",
                Tours = tours
            };

            return ExecuteResultAsync(View("Index", model));
        }

        public Task Details()
        {
            if (!int.TryParse(Context.Request.QueryString["id"], out var id))
            {
                return Context.WriteStringAsync(
                    "<h1>Некорректный ID</h1><a href=\"/\">На главную</a>"
                );
            }

            var tour = _repo.GetById(id);
            if (tour == null)
            {
                return Context.WriteStringAsync(
                    "<h1>Тур не найден</h1><a href=\"/\">На главную</a>"
                );
            }

            var model = new
            {
                Title = tour.Title,
                Tour = tour
            };

            return ExecuteResultAsync(View("Details", model));
        }

        public async Task QuickSearch()
        {
            var query = Context.Request.QueryString["term"];

            var tours = _repo.Search(query)
                .Take(10)
                .Select(t => new
                {
                    t.Id,
                    t.Title
                });

            var json = JsonSerializer.Serialize(tours);
            await Context.WriteStringAsync(json, "application/json");
        }
    }
}
