using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;
using System.Data;

namespace DAL.HoTro
{
    public class HoTroCsdl : IHoTroCsdl
    {
        private readonly string _connStr;

        public HoTroCsdl(IConfiguration config)
        {
            _connStr = config.GetConnectionString("DefaultConnection") ?? "";
        }

        public bool KiemTraKetNoi(out string tenCsdl, out int soBang, out string loi)
        {
            tenCsdl = ""; soBang = 0; loi = "";
            try
            {
                using var conn = new SqlConnection(_connStr);
                conn.Open();
                tenCsdl = conn.Database;
                using var cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE'", conn);
                soBang = Convert.ToInt32(cmd.ExecuteScalar());
                return true;
            }
            catch (Exception ex) { loi = ex.Message; return false; }
        }

        public DataTable ExecuteSProcedureReturnDataTable(out string msgError, string tenSp, params object[] thamSo)
        {
            msgError = "";
            var dt = new DataTable();
            try
            {
                using var conn = new SqlConnection(_connStr);
                using var cmd = TaoLenhSp(conn, tenSp, thamSo);
                using var da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }
            catch (Exception ex) { msgError = ex.Message; }
            return dt;
        }

        public string ExecuteSProcedure(string tenSp, params object[] thamSo)
        {
            try
            {
                using var conn = new SqlConnection(_connStr);
                using var cmd = TaoLenhSp(conn, tenSp, thamSo);
                conn.Open();
                cmd.ExecuteNonQuery();
                return "";
            }
            catch (Exception ex) { return ex.Message; }
        }

        public object ExecuteScalarSProcedureWithTransaction(out string msgError, string tenSp, params object[] thamSo)
        {
            msgError = "";
            using var conn = new SqlConnection(_connStr);
            conn.Open();
            using var tran = conn.BeginTransaction();
            try
            {
                using var cmd = TaoLenhSp(conn, tenSp, thamSo);
                cmd.Transaction = tran;
                var result = cmd.ExecuteScalar();
                tran.Commit();
                return result;
            }
            catch (Exception ex)
            {
                tran.Rollback();
                msgError = ex.Message;
                return null;
            }
        }

        public DataTable ExecuteQuery(string sql, out string msgError, params object[] thamSo)
        {
            msgError = "";
            var dt = new DataTable();
            try
            {
                using var conn = new SqlConnection(_connStr);
                using var cmd = new SqlCommand(sql, conn);
                ThemThamSo(cmd, thamSo);
                using var da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }
            catch (Exception ex) { msgError = ex.Message; }
            return dt;
        }

        private static SqlCommand TaoLenhSp(SqlConnection conn, string tenSp, object[] thamSo)
        {
            var cmd = new SqlCommand(tenSp, conn) { CommandType = CommandType.StoredProcedure };
            ThemThamSo(cmd, thamSo);
            return cmd;
        }

        private static void ThemThamSo(SqlCommand cmd, object[] thamSo)
        {
            for (int i = 0; i + 1 < thamSo.Length; i += 2)
                cmd.Parameters.AddWithValue(Convert.ToString(thamSo[i])!, thamSo[i + 1] ?? DBNull.Value);
        }
    }
}
