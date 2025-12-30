using System.Collections.Generic;

namespace HttpServer.Models
{
    public class ViewIndexModel
    {
        public List<Tour> Tours { get; set; } = new();
        public TourFilter Filter { get; set; } = new();
        public bool HasTours => Tours.Count > 0;
        public int Total => Tours.Count;

        public string MinPrice => Filter.MinPrice?.ToString() ?? "";
        public string MaxPrice => Filter.MaxPrice?.ToString() ?? "";

        public string Checked(bool value) => value ? "checked" : "";
    }
}
