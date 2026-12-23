using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using two_tire;

namespace ClinicConsultation
{
    public partial class AdminHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                bindgrid();

            }

        }

        protected void Btndrsmt_Click(object sender, EventArgs e)
        {
            string isActive = Txt_isAct.Text == "" ? "1" : Txt_isAct.Text;
            string query = "insert into Doctors_tb values ('"+ Txt_drName.Text +"','"+ Txt_DrSpec.Text+ "',"+Txt_Dr_cf.Text+","+ isActive+")";
            db_operation db = new db_operation();
            db.executenonquery(query);
            Txt_drName.Text = "";
            Txt_DrSpec.Text = "";
            Txt_Dr_cf.Text = "";
            Txt_isAct.Text = "";
            bindgrid();



        }

        public void bindgrid()
        {
            string query = "select * from Doctors_tb";
            db_operation db = new db_operation();
            DataTable dt = db.exetable(query);
            GridView1.DataSource = dt;
            GridView1.DataBind();

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}