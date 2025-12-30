using System;
using System.Collections.Generic;
using System.Net;

namespace HttpServer.Http
{
    public class HttpRequest
    {
        public Uri Url { get; }
        public string Method { get; }
        public IReadOnlyDictionary<string, string> Query { get; }

        public HttpRequest(HttpListenerRequest request)
        {
            Url = request.Url!;
            Method = request.HttpMethod;
            Query = ParseQuery(request);
        }

        private static Dictionary<string, string> ParseQuery(HttpListenerRequest request)
        {
            var result = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);

            foreach (var key in request.QueryString.AllKeys)
            {
                if (!string.IsNullOrEmpty(key))
                {
                    result[key] = request.QueryString[key]!;
                }
            }

            return result;
        }
    }
}
