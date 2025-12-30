using System.Threading.Tasks;
using HttpServer.Http;
using HttpServer.Templating;

namespace HttpServer.Mvc
{
    public abstract class ActionResult
    {
        public abstract Task ExecuteAsync(HttpContext context, TemplateEngine engine);
    }
}
