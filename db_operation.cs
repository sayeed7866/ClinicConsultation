using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace two_tire
{
    public class db_operation
    {
        public SqlConnection con;
        public SqlCommand cmd;

        public db_operation()
        {
            con = new SqlConnection("Data source = DESKTOP-80RA59D\\SQLEXPRESS; Initial catalog=Hospital_db; Integrated security=True");
            cmd = new SqlCommand();
            cmd.Connection = con;
        }
        public SqlConnection getcon()
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            return con;
        }
        public void db_close()
        {
            con.Close();
        }
        public int executenonquery(string sql)
        {
            getcon();
            cmd.CommandType = System.Data.CommandType.Text;
            cmd.CommandText = sql;
            int i = cmd.ExecuteNonQuery();
            return i;
        }

        public DataTable exetable(string sql)
        {
            cmd.CommandType = CommandType.Text;
            cmd.CommandText = sql;
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }



    }
}