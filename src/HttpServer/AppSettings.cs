namespace HttpServer.Config
{
    public class AppSettings
    {
        public string StaticDirectory_path { get; set; } = "static";
        public string Domain { get; set; } = "http://localhost";
        public string Port { get; set; } = "1111";
        public string ConnectionString { get; set; } = "";
    }
}