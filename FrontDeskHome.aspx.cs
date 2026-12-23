using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using two_tire;
using System.Data;

namespace ClinicConsultation
{
    public partial class FrontDeskHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                string query = "select * from Doctors_tb where Is_active = 1";
                db_operation db = new db_operation();
                DataTable dt = db.exetable(query);
                ddlDoctor.DataSource = dt;
                ddlDoctor.DataTextField = "Doctor_name";
                ddlDoctor.DataValueField = "Doctor_id";
                ddlDoctor.DataBind();
                ddlDoctor.Items.Insert(0, new ListItem("-- Select --", "0"));

                bindgrid();
            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            db_operation db = new db_operation();
            string query = "insert into Patient_tb values ('"
                           + Txt_p_name.Text + "', "
                           + Txt_age.Text + ", '"
                           + (RadioButton1.Checked ? "Male" : "Female") + "', '"
                           + Txt_phone.Text + "', '"
                           + Txt_c_date.Text + "')";
            db.executenonquery(query);

            string idQuery = "select top 1 Patient_id from Patient_tb order by Patient_id desc";
            DataTable dt = db.exetable(idQuery);
            int patientId = Convert.ToInt32(dt.Rows[0][0]);

            string cQuery = "insert into Consultation_tb values ("
                            + patientId + ", '"
                            + Txt_c_date.Text + "', '', '', '', 'Waiting', "
                            + ddlDoctor.SelectedValue + ", NULL)";
            db.executenonquery(cQuery);

            bindgrid();
        }

        public void bindgrid()
        {
            string query = "select * from Patient_tb inner join Consultation_tb on Patient_tb.Patient_id = Consultation_tb.Patient_id " +
                "left join doctors_tb on doctors_tb.Doctor_id = Consultation_tb.Doctor_id";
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