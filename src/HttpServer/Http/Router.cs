using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using HttpServer.Controllers;
using HttpServer.Http;

namespace HttpServer.Http
{
    public class Router
    {
        private readonly string _connectionString;
        private readonly Dictionary<string, RouteHandler> _routes;

        private delegate Task RouteHandler(HttpContext context);

        public Router(string connectionString)
        {
            _connectionString = connectionString;
            _routes = new Dictionary<string, RouteHandler>(StringComparer.OrdinalIgnoreCase);

            RegisterRoutes();
        }

        private void RegisterRoutes()
        {
            Map("/", ctx => new HomeController(ctx, _connectionString).Index());

            Map("/tours", ctx => new ToursController(ctx, _connectionString).Search());
            Map("/tours/details", ctx => new ToursController(ctx, _connectionString).Details());

            // Admin routes — будут проверяться отдельно
            Map("/admin", ctx => new AdminController(ctx, _connectionString).Index());
            Map("/admin/login", ctx => new AdminController(ctx, _connectionString).Login());
            Map("/admin/create", ctx => new AdminController(ctx, _connectionString).Create());
            Map("/admin/edit", ctx => new AdminController(ctx, _connectionString).Edit());
            Map("/admin/delete", ctx => new AdminController(ctx, _connectionString).Delete());

            Map("/api/tours/search", ctx => new ToursController(ctx, _connectionString).QuickSearch());
        }

        private void Map(string path, RouteHandler handler)
        {
            _routes[path] = handler;
        }

        public async Task RouteAsync(HttpContext context)
        {
            var path = PreparePath(context.Request.Url.AbsolutePath);

            if (path.StartsWith("/admin", StringComparison.OrdinalIgnoreCase))
            {
                if (path == "/admin/login")
                {
                    if (_routes.TryGetValue(path, out var handler))
                    {
                        await handler(context);
                        return;
                    }
                }
                else
                {
                    if (!AuthHelper.IsAdmin(context))
                    {
                        context.Response.Redirect("/admin/login");
                        context.Response.OutputStream.Close();
                        return;
                    }

                    if (_routes.TryGetValue(path, out var handler))
                    {
                        await handler(context);
                        return;
                    }
                }
            }

            if (_routes.TryGetValue(path, out var normalHandler))
            {
                await normalHandler(context);
                return;
            }

            await SendNotFound(context);
        }

        private static string PreparePath(string path)
        {
            if (string.IsNullOrEmpty(path))
                return "/";

            path = path.Trim();

            if (path.Length > 1 && path.EndsWith("/"))
                path = path[..^1];

            return path;
        }

        private static Task SendNotFound(HttpContext context)
        {
            context.Response.StatusCode = 404;

            return context.WriteStringAsync(
                "<h1>404</h1>" +
                "<p>Страница не найдена</p>" +
                "<a href=\"/\">Вернуться на главную</a>"
            );
        }
    }
}