using System.IO;
using HttpServer.Http;
using HttpServer.Templating;

namespace HttpServer.Mvc
{
    public abstract class Controller
    {
        protected HttpContext Context { get; }
        protected TemplateEngine Engine { get; }
        protected string ConnectionString { get; }

        protected Controller(HttpContext ctx, string connectionString)
        {
            Context = ctx;
            ConnectionString = connectionString;
            Engine = new TemplateEngine();
        }

        protected ViewResult View(string viewName, object model)
        {
            var controllerName = GetType().Name;
            if (controllerName.EndsWith("Controller"))
                controllerName = controllerName.Substring(0, controllerName.Length - "Controller".Length);
            var relativePath = Path.Combine("Views", controllerName, viewName + ".tpl.html")
                                   .Replace("\\", "/");
            return new ViewResult(relativePath, model);
        }

        protected Task ExecuteResultAsync(ActionResult result)
            => result.ExecuteAsync(Context, Engine);
    }
}
