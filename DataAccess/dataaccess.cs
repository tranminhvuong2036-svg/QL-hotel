using MySql.Data.MySqlClient;
using System;
using System.Data;

namespace QUẢN_LÝ_HOTEL.DataAccess
{
    public class CDataAccess
    {
        private string connectionString = "Server=localhost;Database=quan_ly_khach_san;User Id=root;Password=123456;Charset=utf8";

        public DataTable Doc(string query)
        {
            using (MySqlConnection con = new MySqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    MySqlDataAdapter da = new MySqlDataAdapter(query, con);
                    DataTable tb = new DataTable();
                    da.Fill(tb);
                    return tb;
                }
                catch (Exception) { return null; }
            }
        }

        public int Ghi(string query)
        {
            using (MySqlConnection con = new MySqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    MySqlCommand cmd = new MySqlCommand(query, con);
                    return cmd.ExecuteNonQuery();
                }
                catch (Exception) { return -2; }
            }
        }
    }
}