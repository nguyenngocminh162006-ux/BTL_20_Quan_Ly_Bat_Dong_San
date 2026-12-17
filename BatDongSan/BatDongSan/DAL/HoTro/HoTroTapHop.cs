using System.Data;
using System.Reflection;

namespace DAL.HoTro
{
    public static class HoTroTapHop
    {
        public static List<T> ConvertTo<T>(this DataTable table) where T : new()
        {
            var list = new List<T>();
            if (table == null) return list;

            var props = typeof(T).GetProperties(BindingFlags.Public | BindingFlags.Instance);
            foreach (DataRow row in table.Rows)
            {
                var item = new T();
                foreach (DataColumn col in table.Columns)
                {
                    var prop = props.FirstOrDefault(p =>
                        p.Name.Equals(col.ColumnName, StringComparison.OrdinalIgnoreCase));
                    if (prop == null || !prop.CanWrite || row[col] == DBNull.Value) continue;

                    var type = Nullable.GetUnderlyingType(prop.PropertyType) ?? prop.PropertyType;
                    prop.SetValue(item, Convert.ChangeType(row[col], type));
                }
                list.Add(item);
            }
            return list;
        }
    }
}
