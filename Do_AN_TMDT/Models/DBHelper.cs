using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Do_AN_TMDT.Models
{
    public class DBHelper
    {
        // Lấy Connection String từ Web.config, thêm timeout ngắn để không chờ lâu
        private static string GetConnectionString()
        {
            try
            {
                var cs = ConfigurationManager.ConnectionStrings["DefaultConnection"];
                if (cs == null) return null;
                // Thêm Connection Timeout ngắn để nhanh fallback sang Mock Data
                var csb = new SqlConnectionStringBuilder(cs.ConnectionString);
                csb.ConnectTimeout = 5; // 5 giây thay vì mặc định 30 giây
                return csb.ConnectionString;
            }
            catch { return null; }
        }

        // Kiểm tra có kết nối được DB không
        public static bool CanConnect()
        {
            try
            {
                string cs = GetConnectionString();
                if (string.IsNullOrEmpty(cs)) return false;
                using (SqlConnection conn = new SqlConnection(cs))
                {
                    conn.Open();
                    return true;
                }
            }
            catch { return false; }
        }

        // Phương thức chạy câu lệnh SELECT và trả về DataTable
        public static DataTable GetData(string query, SqlParameter[] parameters = null)
        {
            string cs = GetConnectionString();
            if (string.IsNullOrEmpty(cs))
                throw new Exception("Chuỗi kết nối không được cấu hình.");

            using (SqlConnection conn = new SqlConnection(cs))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.CommandTimeout = 10;
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    conn.Open();
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        // Phương thức chạy câu lệnh INSERT, UPDATE, DELETE
        public static int ExecuteQuery(string query, SqlParameter[] parameters = null)
        {
            string cs = GetConnectionString();
            if (string.IsNullOrEmpty(cs))
                throw new Exception("Chuỗi kết nối không được cấu hình.");

            using (SqlConnection conn = new SqlConnection(cs))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.CommandTimeout = 10;
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }
    }
}
