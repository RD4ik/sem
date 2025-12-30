using System;
using System.Collections;
using System.IO;
using System.Reflection;
using System.Text;
using System.Text.RegularExpressions;
using System.Globalization;

namespace HttpServer.Templating
{
    public class TemplateEngine
    {
        private static readonly Regex VarRegex =
            new(@"@\{([\w\.]+)\}", RegexOptions.Compiled);

        private static readonly Regex ForeachRegex =
            new(@"@foreach\s+(\w+)\s+in\s+([\w\.]+)\s*(.*?)@endforeach",
                RegexOptions.Compiled | RegexOptions.Singleline);

        private static readonly Regex IfBlockRegex =
            new(@"@if\s+(.+?)\s*(.*?)\s*(?:@else\s*(.*?))?@endif",
                RegexOptions.Compiled | RegexOptions.Singleline);

        public string Render(string viewPath, object model)
        {
            var fullPath = Path.Combine(AppContext.BaseDirectory, viewPath);
            if (!File.Exists(fullPath))
                throw new FileNotFoundException("View not found", fullPath);

            var template = File.ReadAllText(fullPath);

            template = RenderForeach(template, model);
            template = RenderIf(template, model);
            template = RenderVars(template, model);

            return template;
        }

        private string RenderForeach(string template, object model)
        {
            return ForeachRegex.Replace(template, match =>
            {
                var itemName = match.Groups[1].Value;
                var collectionExpr = match.Groups[2].Value;
                var body = match.Groups[3].Value;

                var collection = GetValue(model, collectionExpr) as IEnumerable;
                if (collection == null) return "";

                var sb = new StringBuilder();

                foreach (var item in collection)
                {
                    var block = body;
                    block = RenderIf(block, model, itemName, item);
                    block = RenderVars(block, model, itemName, item);
                    sb.Append(block);
                }

                return sb.ToString();
            });
        }

        private string RenderIf(
            string template,
            object model,
            string itemName = null,
            object item = null)
        {
            return IfBlockRegex.Replace(template, match =>
            {
                var condition = match.Groups[1].Value.Trim();
                var ifBody = match.Groups[2].Value;
                var elseBody = match.Groups[3].Success ? match.Groups[3].Value : "";

                var result = EvaluateCondition(condition, model, itemName, item);
                return result ? ifBody : elseBody;
            });
        }

        private string RenderVars(
            string template,
            object model,
            string itemName = null,
            object item = null)
        {
            return VarRegex.Replace(template, match =>
            {
                var expr = match.Groups[1].Value;
                var value = Resolve(expr, model, itemName, item);
                return value?.ToString() ?? "";
            });
        }

        private bool EvaluateCondition(
            string expr,
            object model,
            string itemName,
            object item)
        {
            string[] ops = { "==", "!=", ">=", "<=", ">", "<" };

            foreach (var op in ops)
            {
                var parts = expr.Split(op, 2, StringSplitOptions.TrimEntries);
                if (parts.Length != 2) continue;

                var left = Resolve(parts[0], model, itemName, item);
                var right = ParseLiteral(parts[1]);

                return Compare(left, right, op);
            }

            var value = Resolve(expr, model, itemName, item);
            return value is bool b && b;
        }

        private static bool Compare(object left, object right, string op)
        {
            if (left == null) return false;

            var l = Convert.ToDouble(left, CultureInfo.InvariantCulture);
            var r = Convert.ToDouble(right, CultureInfo.InvariantCulture);

            return op switch
            {
                "==" => Equals(left, right),
                "!=" => !Equals(left, right),
                ">" => l > r,
                "<" => l < r,
                ">=" => l >= r,
                "<=" => l <= r,
                _ => false
            };
        }

        private static object ParseLiteral(string value)
        {
            value = value.Trim();

            if (bool.TryParse(value, out var b)) return b;
            if (int.TryParse(value, out var i)) return i;
            if (double.TryParse(value, NumberStyles.Any, CultureInfo.InvariantCulture, out var d)) return d;

            return value.Trim('"');
        }

        private object Resolve(
            string expr,
            object model,
            string itemName,
            object item)
        {
            if (!string.IsNullOrEmpty(itemName) &&
                expr.StartsWith(itemName + ".", StringComparison.OrdinalIgnoreCase))
            {
                return GetValue(item, expr[(itemName.Length + 1)..]);
            }

            return GetValue(model, expr);
        }

        private object GetValue(object obj, string path)
        {
            if (obj == null || string.IsNullOrWhiteSpace(path))
                return null;

            var current = obj;

            foreach (var part in path.Split('.'))
            {
                if (current == null) return null;

                var prop = current.GetType().GetProperty(
                    part,
                    BindingFlags.Instance |
                    BindingFlags.Public |
                    BindingFlags.IgnoreCase);

                if (prop == null) return null;

                current = prop.GetValue(current);
            }

            return current;
        }
    }
}
