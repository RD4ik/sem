using System;
using System.IO;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace HttpServer.Http
{
    public class HttpContext
    {
        public HttpListenerRequest Request { get; }
        public HttpListenerResponse Response { get; }
        public string ConnectionString { get; }

        public HttpContext(HttpListenerContext ctx, string connectionString)
        {
            Request = ctx.Request;
            Response = ctx.Response;
            ConnectionString = connectionString;
        }

        public async Task<string> ReadBodyAsync()
        {
            using var reader = new StreamReader(Request.InputStream, Request.ContentEncoding);
            return await reader.ReadToEndAsync();
        }

        public Task WriteStringAsync(string content, string contentType = "text/html; charset=utf-8")
        {
            var bytes = Encoding.UTF8.GetBytes(content);
            Response.ContentType = contentType;
            return Response.OutputStream.WriteAsync(bytes, 0, bytes.Length);
        }
    }
    
    public static class StaticFileHandler
    {
        public static async Task ServeAsync(HttpContext context)
        {
            var requestPath = context.Request.Url!.AbsolutePath;

            var relativePath = requestPath.Substring(1);
            var basePath = AppDomain.CurrentDomain.BaseDirectory;
            var filePath = Path.Combine(basePath, relativePath.Replace('/', Path.DirectorySeparatorChar));

            // Защита от directory traversal
            if (!filePath.StartsWith(basePath, StringComparison.OrdinalIgnoreCase))
            {
                context.Response.StatusCode = 403;
                await WriteSimpleResponse(context.Response, "Forbidden", 403);
                return;
            }

            if (!File.Exists(filePath))
            {
                context.Response.StatusCode = 404;
                await WriteSimpleResponse(context.Response, "Not Found", 404);
                return;
            }

            context.Response.ContentType = GetMimeType(Path.GetExtension(filePath).ToLowerInvariant());

            await using var fileStream = File.OpenRead(filePath);
            context.Response.ContentLength64 = fileStream.Length;
            await fileStream.CopyToAsync(context.Response.OutputStream);
        }

        private static string GetMimeType(string extension)
        {
            return extension switch
            {
                ".css" => "text/css",
                ".js" => "application/javascript",
                ".json" => "application/json",
                ".png" => "image/png",
                ".jpg" => "image/jpeg",
                ".jpeg" => "image/jpeg",
                ".gif" => "image/gif",
                ".svg" => "image/svg+xml",
                ".woff" => "font/woff",
                ".woff2" => "font/woff2",
                ".ttf" => "font/ttf",
                ".html" => "text/html",
                ".htm" => "text/html",
                _ => "application/octet-stream"
            };
        }

        private static async Task WriteSimpleResponse(HttpListenerResponse response, string message, int statusCode)
        {
            response.StatusCode = statusCode;
            response.ContentType = "text/plain; charset=utf-8";
            var bytes = System.Text.Encoding.UTF8.GetBytes(message);
            await response.OutputStream.WriteAsync(bytes);
        }
    }
}
