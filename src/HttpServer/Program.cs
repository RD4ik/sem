using System;
using System.IO;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;

namespace HttpServer
{
    internal class Program
    {
        private static HttpServer.Http.HttpDev? _server;
        private static readonly CancellationTokenSource _cts = new();

        static async Task Main(string[] args)
        {
            var configPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "appsettings.json");
            if (!File.Exists(configPath))
                throw new FileNotFoundException("appsettings.json не найден!");

            using var doc = JsonDocument.Parse(File.ReadAllText(configPath));
            var root = doc.RootElement;

            var domain = root.GetProperty("Domain").GetString() ?? "http://localhost";
            var port = root.GetProperty("Port").GetString() ?? "1233";
            var connectionString = Environment.GetEnvironmentVariable("DB_CONNECTION") 
                                   ?? root.GetProperty("ConnectionString").GetString();

            if (string.IsNullOrWhiteSpace(connectionString))
                throw new InvalidOperationException("ConnectionString не задан!");

            var urlPrefix = $"{domain}:{port}/";

            if (domain.EndsWith("/")) domain = domain.TrimEnd('/');
            urlPrefix = $"{domain}:{port}/";

            Console.WriteLine("Инициализация БД...");
            HttpServer.Data.DbInitializer.Init(connectionString);

            _server = HttpServer.Http.HttpDev.Create(urlPrefix, connectionString);
            _server.Run();

            Console.WriteLine($"Сервер запущен на: {urlPrefix}");
            Console.WriteLine("Введите '/stop' для остановки.");

            await ListenForCommandsAsync(_cts.Token);
        }

        private static async Task ListenForCommandsAsync(CancellationToken ct)
        {
            while (!ct.IsCancellationRequested)
            {
                var input = await Console.In.ReadLineAsync();
                if (string.IsNullOrWhiteSpace(input)) continue;

                if (input.Trim().Equals("/stop", StringComparison.OrdinalIgnoreCase))
                {
                    Console.WriteLine("Остановка...");
                    _server?.Shutdown();
                    _cts.Cancel();
                    break;
                }
            }
        }
    }
}