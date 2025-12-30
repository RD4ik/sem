using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using Npgsql;

namespace HttpServer.Orm
{
    public sealed class DbContext : IDisposable
    {
        private readonly NpgsqlConnection _connection;

        public DbContext(string connectionString)
        {
            _connection = new NpgsqlConnection(connectionString);
            _connection.Open();
        }

        public IEnumerable<T> GetAll<T>() where T : new()
        {
            var map = EntityMapper.GetMapping(typeof(T));
            var sql = $"SELECT * FROM {map.TableName}";
            using var cmd = new NpgsqlCommand(sql, _connection);
            using var reader = cmd.ExecuteReader();
            var result = new List<T>();
            while (reader.Read())
                result.Add(MapEntity<T>(reader, map));
            return result;
        }

        public T? GetById<T>(object id) where T : new()
        {
            var map = EntityMapper.GetMapping(typeof(T));
            var key = map.KeyColumn;
            var sql = $"SELECT * FROM {map.TableName} WHERE {key.ColumnName} = @id";
            using var cmd = new NpgsqlCommand(sql, _connection);
            cmd.Parameters.AddWithValue("id", id);
            using var reader = cmd.ExecuteReader();
            return reader.Read() ? MapEntity<T>(reader, map) : default;
        }

        public void Insert<T>(T entity)
        {
            var map = EntityMapper.GetMapping(typeof(T));
            var columns = map.Columns.Where(c => !c.IsKey).ToList();
            var colNames = string.Join(", ", columns.Select(c => c.ColumnName));
            var paramNames = string.Join(", ", columns.Select(c => "@" + c.ColumnName));
            var sql = $"INSERT INTO {map.TableName} ({colNames}) VALUES ({paramNames})";
            using var cmd = new NpgsqlCommand(sql, _connection);
            foreach (var col in columns)
                cmd.Parameters.AddWithValue(col.ColumnName, col.Property.GetValue(entity) ?? DBNull.Value);
            cmd.ExecuteNonQuery();
        }

        public void Update<T>(T entity)
        {
            var map = EntityMapper.GetMapping(typeof(T));
            var key = map.KeyColumn;
            var columns = map.Columns.Where(c => !c.IsKey).ToList();
            var setClause = string.Join(", ", columns.Select(c => $"{c.ColumnName}=@{c.ColumnName}"));
            var sql = $"UPDATE {map.TableName} SET {setClause} WHERE {key.ColumnName}=@id";
            using var cmd = new NpgsqlCommand(sql, _connection);
            foreach (var col in columns)
                cmd.Parameters.AddWithValue(col.ColumnName, col.Property.GetValue(entity) ?? DBNull.Value);
            cmd.Parameters.AddWithValue("id", key.Property.GetValue(entity)!);
            cmd.ExecuteNonQuery();
        }

        public void Delete<T>(object id)
        {
            var map = EntityMapper.GetMapping(typeof(T));
            var key = map.KeyColumn;
            var sql = $"DELETE FROM {map.TableName} WHERE {key.ColumnName}=@id";
            using var cmd = new NpgsqlCommand(sql, _connection);
            cmd.Parameters.AddWithValue("id", id);
            cmd.ExecuteNonQuery();
        }

        public void Dispose()
        {
            _connection.Dispose();
        }

        private static T MapEntity<T>(NpgsqlDataReader reader, EntityMapping map) where T : new()
        {
            var entity = new T();
            foreach (var col in map.Columns)
            {
                var raw = reader[col.ColumnName];
                var value = ConvertDbValue(raw, col.Property.PropertyType);
                col.Property.SetValue(entity, value);
            }
            return entity;
        }

        private static object? ConvertDbValue(object dbValue, Type targetType)
        {
            if (dbValue == DBNull.Value) return null;
            var actualType = Nullable.GetUnderlyingType(targetType) ?? targetType;
            if (actualType == typeof(DateOnly))
                return ConvertToDateOnly(dbValue);
            if (actualType == typeof(bool))
                return ConvertToBool(dbValue);
            return Convert.ChangeType(dbValue, actualType, CultureInfo.InvariantCulture);
        }

        private static DateOnly ConvertToDateOnly(object value)
        {
            return value switch
            {
                DateOnly d => d,
                DateTime dt => DateOnly.FromDateTime(dt),
                _ => throw new InvalidCastException($"Cannot convert {value.GetType()} to DateOnly")
            };
        }

        private static bool ConvertToBool(object value)
        {
            return value switch
            {
                bool b => b,
                int i => i != 0,
                long l => l != 0,
                string s => s.Trim().ToLowerInvariant() is "1" or "true" or "t" or "yes" or "y",
                _ => Convert.ToBoolean(value, CultureInfo.InvariantCulture)
            };
        }
    }
}
