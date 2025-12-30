using System;
using System.IO;
using System.Text.Json;
using System.Threading.Tasks;
using HttpServer.Http;
using HttpServer.Mvc;
using HttpServer.Data.Repositories;
using HttpServer.Models;
using HttpServer.Config;

namespace HttpServer.Controllers
{
    public class HomeController : Controller
    {
        private readonly ITourRepository _tours;
        private readonly string _domain;

        public HomeController(HttpContext ctx, string cs)
            : base(ctx, cs)
        {
            _tours = new TourRepository(cs);
            _domain = LoadDomainFromConfig();
        }

        private string LoadDomainFromConfig()
        {
            try
            {
                var configPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "appsettings.json");
                if (!File.Exists(configPath))
                    return "http://localhost:1111";

                var json = File.ReadAllText(configPath);
                var config = JsonSerializer.Deserialize<AppSettings>(json);
                return config?.Domain?.TrimEnd('/') ?? "http://localhost:1111";
            }
            catch
            {
                return "http://localhost:1111";
            }
        }

        public async Task Index()
        {
            var filter = TourFilter.Build(Context);
            var tours = _tours.Search(filter);

            var model = new ViewIndexModel
            {
                Tours = tours,
                Filter = filter,
                Domain = _domain
            };

            await ExecuteResultAsync(View("Index", model));
        }

        public Task Details()
        {
            if (!int.TryParse(Context.Request.QueryString["id"], out var id))
                return ExecuteResultAsync(new ContentResult("Invalid tour ID"));

            var tour = _tours.GetById(id);
            if (tour == null)
                return ExecuteResultAsync(new ContentResult("Tour not found"));

            var model = new ViewDetailsModel
            {
                Tour = tour,
                Domain = _domain
            };

            return ExecuteResultAsync(View("Details", model));
        }
    }

    public class ViewIndexModel
    {
        public IEnumerable<Tour> Tours { get; set; } = new List<Tour>();
        public TourFilter Filter { get; set; } = new();
        public string Domain { get; set; } = "http://localhost:1111";
    }

    public class ViewDetailsModel
    {
        public Tour Tour { get; set; } = new();
        public string Domain { get; set; } = "http://localhost:1111";
    }

    public class ContentResult : ActionResult
    {
        private readonly string _content;
        public ContentResult(string content) => _content = content;

        public override async Task ExecuteAsync(HttpContext ctx, Templating.TemplateEngine engine)
        {
            ctx.Response.StatusCode = 400;
            await ctx.WriteStringAsync(_content);
        }
    }
}