using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;

namespace HttpServer.Orm
{
    [AttributeUsage(AttributeTargets.Class)]
    public class TableAttribute : Attribute
    {
        public string Name { get; }
        public TableAttribute(string name) => Name = name;
    }

    [AttributeUsage(AttributeTargets.Property)]
    public class ColumnAttribute : Attribute
    {
        public string Name { get; }
        public ColumnAttribute(string name) => Name = name;
    }

    [AttributeUsage(AttributeTargets.Property)]
    public class KeyAttribute : Attribute
    {
    }

    public static class EntityMapper
    {
        private static readonly Dictionary<Type, EntityMapping> Cache = new();

        public static EntityMapping GetMapping(Type t)
        {
            if (Cache.TryGetValue(t, out var mapping))
                return mapping;

            var tableAttr = t.GetCustomAttribute<TableAttribute>();
            if (tableAttr == null)
                throw new Exception($"Type {t.Name} has no [Table] attribute.");

            var columns = t.GetProperties()
                .Where(p => Attribute.IsDefined(p, typeof(ColumnAttribute)) ||
                            Attribute.IsDefined(p, typeof(KeyAttribute)))
                .Select(p => new ColumnMapping
                {
                    Property = p,
                    ColumnName = p.GetCustomAttribute<ColumnAttribute>()?.Name ?? p.Name.ToLower(),
                    IsKey = Attribute.IsDefined(p, typeof(KeyAttribute))
                })
                .ToList();

            var key = columns.FirstOrDefault(c => c.IsKey)
                      ?? throw new Exception($"Type {t.Name} has no [Key] column.");

            mapping = new EntityMapping
            {
                TableName = tableAttr.Name,
                Columns = columns,
                KeyColumn = key
            };

            Cache[t] = mapping;
            return mapping;
        }
    }

    public class EntityMapping
    {
        public string TableName { get; set; }
        public List<ColumnMapping> Columns { get; set; }
        public ColumnMapping KeyColumn { get; set; }
    }

    public class ColumnMapping
    {
        public PropertyInfo Property { get; set; }
        public string ColumnName { get; set; }
        public bool IsKey { get; set; }
    }
}
