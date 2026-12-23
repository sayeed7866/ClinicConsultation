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
    public partial class DoctorHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                bindgrid();
                bindgrid2();
            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Session["Consultation_id"]);

            string query = "update Consultation_tb set "
                       + "Symptoms = '" + Txt_Symptoms.Text + "', "
                       + "Diagnosis = '" + TxtDiagnosis.Text + "', "
                       + "Prescription = '" + TxtPrescription.Text + "', "
                       + "Status = 'Completed' "
                       + "where Consultation_id = " + id;
            db_operation db = new db_operation();
            db.executenonquery(query);
            Txt_Symptoms.Text = "";
            TxtDiagnosis.Text = "";
            TxtPrescription.Text = "";
            lblSelected.Text = "";
            Session.Remove("Consultation_id");
            bindgrid();
            bindgrid2();

        }

        public void bindgrid()
        {
            string query = "select * from Consultation_tb inner join Patient_tb on Consultation_tb.Patient_id = Patient_tb.Patient_id where Consultation_tb.Status = 'Waiting'";
            db_operation db = new db_operation();
            DataTable dt = db.exetable(query);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        public void bindgrid2()
        {
            string query1 = "select * from Consultation_tb inner join Patient_tb on Consultation_tb.Patient_id = Patient_tb.Patient_id where Consultation_tb.Status = 'Completed'";
            db_operation db = new db_operation();
            DataTable dt = db.exetable(query1);
            GridView2.DataSource = dt;
            GridView2.DataBind();

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(GridView1.SelectedDataKey.Value);
            Session["Consultation_id"] = id;
            string name = GridView1.SelectedRow.Cells[2].Text;
            lblSelected.Text = "Selected: Token " + id + " - " + name;
        }

        protected void GridView2_SelectedIndexChanged(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(GridView2.SelectedDataKey.Value);
            Session["Consultation_id"] = id;
            string name = GridView2.SelectedRow.Cells[2].Text;
            lblSelected.Text = "Selected: Token " + id + " - " + name;
        }


        protected void Unnamed_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32((sender as LinkButton).CommandArgument);
            Session["Consultation_id"] = id;

            string query = "select * from Consultation_tb inner join Patient_tb on Consultation_tb.Patient_id = Patient_tb.Patient_id where Consultation_tb.Consultation_id = " + id;
            db_operation db = new db_operation();
            DataTable dt = db.exetable(query);

            if (dt.Rows.Count > 0)
            {
                Txt_Symptoms.Text = dt.Rows[0]["Symptoms"].ToString();
                TxtDiagnosis.Text = dt.Rows[0]["Diagnosis"].ToString();
                TxtPrescription.Text = dt.Rows[0]["Prescription"].ToString();
                lblSelected.Text = "Editing: Token " + id + " - " + dt.Rows[0]["Patient_name"].ToString();
            }

        }

        protected void GridView2_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "PrintRx")
            {
                Session["Consultation_id"] = e.CommandArgument.ToString();
                Response.Redirect("PrescriptionPrint.aspx");
            }
        }
    }
}