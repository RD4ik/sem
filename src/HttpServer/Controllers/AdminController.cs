using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using HttpServer.Http;
using HttpServer.Mvc;
using HttpServer.Data.Repositories;
using HttpServer.Models;
using HttpServer.Orm;
using System.Net;

namespace HttpServer.Controllers
{
    public class AdminController : Controller
    {
        private readonly ITourRepository _repo;
        private const string LOGIN = "admin";
        private const string PASSWORD = "admin123";

        public AdminController(HttpContext ctx, string cs) : base(ctx, cs)
        {
            _repo = new TourRepository(cs);
        }

        public async Task Login()
        {
            if (Context.Request.HttpMethod == "GET")
            {
                await ExecuteResultAsync(View("Login", null));
                return;
            }

            var f = await ReadFormAsync();
            if (f.GetValueOrDefault("login") == LOGIN &&
                f.GetValueOrDefault("password") == PASSWORD)
            {
                AuthHelper.SignIn(Context);
                Context.Response.Redirect("/admin");
                return;
            }

            await Context.WriteStringAsync("<h3>Неверный логин или пароль</h3>");
        }

        public Task Logout()
        {
            AuthHelper.SignOut(Context);
            Context.Response.Redirect("/admin/login");
            return Task.CompletedTask;
        }

        public async Task Index()
        {
            await ExecuteResultAsync(View("Index", new
            {
                Tours = _repo.GetAll()
            }));
        }

        public async Task Create()
        {
            using var db = new DbContext(ConnectionString);

            if (Context.Request.HttpMethod == "GET")
            {
                await ExecuteResultAsync(View("Create", new
                {
                    Cities = db.GetAll<City>()
                }));
                return;
            }

            var f = await ReadFormAsync();

            if (!DateOnly.TryParse(f.GetValueOrDefault("start"), out var start))
            {
                await Context.WriteStringAsync("Некорректная дата начала");
                return;
            }

            if (!DateOnly.TryParse(f.GetValueOrDefault("end"), out var end))
            {
                await Context.WriteStringAsync("Некорректная дата окончания");
                return;
            }

            if (end <= start)
            {
                await Context.WriteStringAsync("Дата окончания должна быть позже даты начала");
                return;
            }

            if (!decimal.TryParse(f.GetValueOrDefault("price"), out var price) || price < 0)
            {
                await Context.WriteStringAsync("Некорректная цена");
                return;
            }

            if (!int.TryParse(f.GetValueOrDefault("stars"), out var stars) || stars < 1 || stars > 5)
            {
                await Context.WriteStringAsync("Звёздность должна быть от 1 до 5");
                return;
            }

            if (!double.TryParse(f.GetValueOrDefault("rating"), out var rating) || rating < 0 || rating > 10)
            {
                await Context.WriteStringAsync("Рейтинг должен быть числом от 0 до 10");
                return;
            }

            if (!int.TryParse(f.GetValueOrDefault("cityId"), out var cityId) || cityId <= 0)
            {
                await Context.WriteStringAsync("Некорректный город");
                return;
            }

            if (!int.TryParse(f.GetValueOrDefault("mealId"), out var mealId) || mealId < 1 || mealId > 5)
            {
                await Context.WriteStringAsync("Некорректное питание");
                return;
            }

            var tour = new Tour
            {
                Title = f.GetValueOrDefault("title") ?? "",
                Description = f.GetValueOrDefault("description") ?? "",
                Price = price,
                Stars = stars,
                Rating = rating,
                CityId = cityId,
                MealId = mealId,
                Type = f.GetValueOrDefault("type") ?? "",
                Operator = f.GetValueOrDefault("operator") ?? "",
                ImagesRaw = f.GetValueOrDefault("images") ?? "",
                StartDate = start,
                EndDate = end
            };

            _repo.Create(tour);
            Context.Response.Redirect("/admin");
        }

        public async Task Edit()
        {
            using var db = new DbContext(ConnectionString);

            if (Context.Request.HttpMethod == "GET")
            {
                if (!int.TryParse(Context.Request.QueryString["id"], out var id))
                {
                    await Context.WriteStringAsync("Некорректный ID");
                    return;
                }

                var tour = _repo.GetById(id);
                if (tour == null)
                {
                    await Context.WriteStringAsync("Тур не найден");
                    return;
                }

                var model = new
                {
                    Tour = tour,
                    Cities = db.GetAll<City>(),

                    Tour_Type_пляжные = tour.Type == "пляжные",
                    Tour_Type_горящие = tour.Type == "горящие",
                    Tour_Type_недорогие = tour.Type == "недорогие",
                    Tour_Type_новогодние = tour.Type == "новогодние",
                    Tour_Type_с_детьми = tour.Type == "с детьми",
                    Tour_Type_горнолыжные = tour.Type == "горнолыжные",
                    Tour_Type_зимние = tour.Type == "зимние",
                    Tour_Type_премиум = tour.Type == "премиум",
                    Tour_Type_свадебные = tour.Type == "свадебные",

                    Tour_Operator_OneTouch = tour.Operator == "OneTouch&Travel",
                    Tour_Operator_Anex = tour.Operator == "Anex",
                    Tour_Operator_Biblio = tour.Operator == "Biblio Globus",
                    Tour_Operator_Coral = tour.Operator == "Coral Travel",
                    Tour_Operator_ICS = tour.Operator == "ICS Travel Group",
                    Tour_Operator_Pegas = tour.Operator == "Pegas Touristik",
                    Tour_Operator_ART = tour.Operator == "ART-TOUR",
                    Tour_Operator_Sunmar = tour.Operator == "Sunmar",
                    Tour_Operator_FUN = tour.Operator == "FUN&SUN",
                    Tour_Operator_LOTI = tour.Operator == "LOTI",
                    Tour_Operator_Intourist = tour.Operator == "Intourist"
                };

                await ExecuteResultAsync(View("Edit", model));
                return;
            }

            var f = await ReadFormAsync();

            if (!int.TryParse(f.GetValueOrDefault("id"), out var editId) || editId <= 0)
            {
                await Context.WriteStringAsync("Некорректный ID");
                return;
            }

            var t = _repo.GetById(editId);
            if (t == null)
            {
                await Context.WriteStringAsync("Тур не найден");
                return;
            }

            if (!DateOnly.TryParse(f.GetValueOrDefault("start"), out var start))
            {
                await Context.WriteStringAsync("Некорректная дата начала");
                return;
            }

            if (!DateOnly.TryParse(f.GetValueOrDefault("end"), out var end))
            {
                await Context.WriteStringAsync("Некорректная дата окончания");
                return;
            }

            if (end <= start)
            {
                await Context.WriteStringAsync("Дата окончания должна быть позже даты начала");
                return;
            }

            if (!decimal.TryParse(f.GetValueOrDefault("price"), out var price) || price < 0)
            {
                await Context.WriteStringAsync("Некорректная цена");
                return;
            }

            if (!int.TryParse(f.GetValueOrDefault("stars"), out var stars) || stars < 1 || stars > 5)
            {
                await Context.WriteStringAsync("Звёздность должна быть от 1 до 5");
                return;
            }

            if (!double.TryParse(f.GetValueOrDefault("rating"), out var rating) || rating < 0 || rating > 10)
            {
                await Context.WriteStringAsync("Рейтинг должен быть числом от 0 до 10");
                return;
            }

            if (!int.TryParse(f.GetValueOrDefault("cityId"), out var cityId) || cityId <= 0)
            {
                await Context.WriteStringAsync("Некорректный город");
                return;
            }

            if (!int.TryParse(f.GetValueOrDefault("mealId"), out var mealId) || mealId < 1 || mealId > 5)
            {
                await Context.WriteStringAsync("Некорректное питание");
                return;
            }

            t.Title = f.GetValueOrDefault("title") ?? "";
            t.Description = f.GetValueOrDefault("description") ?? "";
            t.Price = price;
            t.Stars = stars;
            t.Rating = rating;
            t.CityId = cityId;
            t.MealId = mealId;
            t.Type = f.GetValueOrDefault("type") ?? "";
            t.Operator = f.GetValueOrDefault("operator") ?? "";
            t.ImagesRaw = f.GetValueOrDefault("images") ?? "";
            t.StartDate = start;
            t.EndDate = end;

            _repo.Update(t);
            Context.Response.Redirect("/admin");
        }

        public Task Delete()
        {
            if (int.TryParse(Context.Request.QueryString["theid"], out var id))
            {
                _repo.Delete(id);
            }

            Context.Response.Redirect("/admin");
            return Task.CompletedTask;
        }

        private async Task<Dictionary<string, string>> ReadFormAsync()
        {
            var body = await Context.ReadBodyAsync();
            var dict = new Dictionary<string, string>();

            if (string.IsNullOrWhiteSpace(body))
                return dict;

            foreach (var p in body.Split('&'))
            {
                var kv = p.Split('=', 2);
                dict[Uri.UnescapeDataString(kv[0])] =
                    kv.Length > 1 ? Uri.UnescapeDataString(kv[1]) : "";
            }

            return dict;
        }
    }

    public static class AuthHelper
    {
        private const string CookieName = "admin";

        public static bool IsAdmin(HttpContext ctx)
            => ctx.Request.Cookies[CookieName]?.Value == "1";

        public static void SignIn(HttpContext ctx)
            => ctx.Response.SetCookie(new Cookie(CookieName, "1", "/"));

        public static void SignOut(HttpContext ctx)
            => ctx.Response.SetCookie(new Cookie(CookieName, "", "/")
            {
                Expires = DateTime.Now.AddDays(-1)
            });
    }
}