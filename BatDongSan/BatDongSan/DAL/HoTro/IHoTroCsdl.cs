using System.Data;

namespace DAL.HoTro
{
    public interface IHoTroCsdl
    {
        bool KiemTraKetNoi(out string tenCsdl, out int soBang, out string loi);
        DataTable ExecuteSProcedureReturnDataTable(out string msgError, string tenSp, params object[] thamSo);
        string ExecuteSProcedure(string tenSp, params object[] thamSo);
        object ExecuteScalarSProcedureWithTransaction(out string msgError, string tenSp, params object[] thamSo);
        DataTable ExecuteQuery(string sql, out string msgError, params object[] thamSo);
    }
}
