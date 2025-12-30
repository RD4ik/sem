using System;
using System.IO;
using System.Net;
using System.Threading.Tasks;

namespace HttpServer.Http
{
    public sealed class HttpDev
    {
        private static Lazy<HttpDev>? _lazyInstance;

        private readonly HttpListener _listener;
        private readonly Router _router;

        private bool _started;

        public string ConnectionString { get; }

        private HttpDev(string prefix, string connectionString)
        {
            ConnectionString = connectionString;

            _listener = new HttpListener();
            _listener.Prefixes.Add(prefix);

            _router = new Router(connectionString);
        }

        public static HttpDev Create(string prefix, string connectionString)
        {
            _lazyInstance ??= new Lazy<HttpDev>(() => new HttpDev(prefix, connectionString)
            );

            return _lazyInstance.Value;
        }

        public void Run()
        {
            if (_started)
                return;

            _started = true;
            _listener.Start();

            Console.WriteLine("HTTP server started");

            Task.Run(AcceptLoop);
        }

        public void Shutdown()
        {
            if (!_started)
                return;

            _started = false;
            _listener.Stop();

            Console.WriteLine("HTTP server stopped");
        }

        private async Task AcceptLoop()
        {
            while (_started)
            {
                try
                {
                    var context = await _listener.GetContextAsync();
                    _ = ProcessRequest(context);
                }
                catch (HttpListenerException)
                {
                    if (!_started)
                        return;
                }
                catch (Exception ex)
                {
                    Console.WriteLine("Server error: " + ex.Message);
                }
            }
        }

        private async Task ProcessRequest(HttpListenerContext rawContext)
        {
            var response = rawContext.Response;

            try
            {
                var context = new HttpContext(rawContext, ConnectionString);

                if (IsStaticFile(rawContext.Request.Url!.AbsolutePath))
                {
                    await StaticFileHandler.ServeAsync(context);
                    return;
                }

                await _router.RouteAsync(context);
            }
            catch (Exception ex)
            {
                Console.WriteLine("Request failed: " + ex);

                response.StatusCode = 500;
                await WriteError(response);
            }
            finally
            {
                try
                {
                    response.OutputStream.Close();
                }
                catch
                {
                    /* ignore */
                }
            }
        }

        private static bool IsStaticFile(string path)
        {
            return path.StartsWith("/static/", StringComparison.OrdinalIgnoreCase);
        }

        private static async Task WriteError(HttpListenerResponse response)
        {
            var html = "<h1>500</h1><p>Internal Server Error</p>";
            var bytes = System.Text.Encoding.UTF8.GetBytes(html);
            response.ContentType = "text/html; charset=utf-8";
            await response.OutputStream.WriteAsync(bytes);
        }
    }
}
