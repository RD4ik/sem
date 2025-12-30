using System.Threading.Tasks;
using HttpServer.Http;
using HttpServer.Templating;

namespace HttpServer.Mvc
{
    public class ViewResult : ActionResult
    {
        private readonly string _viewPath;
        private readonly object _model;

        public ViewResult(string viewPath, object model)
        {
            _viewPath = viewPath;
            _model = model;
        }

        public override Task ExecuteAsync(HttpContext context, TemplateEngine engine)
        {
            var html = engine.Render(_viewPath, _model);
            return context.WriteStringAsync(html);
        }
    }
}
