using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using two_tire;

namespace ClinicConsultation
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                lblMessage.Visible = false;
                Txt_Doctor_id.Visible = false;
                lbl_doc_id.Visible = false;
            }

        }

        protected void ddlRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlRole.SelectedValue == "Doctor")
            {
                Txt_Doctor_id.Visible = true;
                lbl_doc_id.Visible = true;
            }
            else
            {
                Txt_Doctor_id.Visible = false;
                lbl_doc_id.Visible = false;
                Txt_Doctor_id.Text = "";
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            lblMessage.Visible = true;
            string docId = Txt_Doctor_id.Text == "" ? "null" : Txt_Doctor_id.Text;
            string query = "insert into users_tb values ('" + txtUsername.Text+"','"+txtPassword.Text+"','"+ddlRole.SelectedValue+"'," + docId + ")";
            db_operation db = new db_operation();
            db.executenonquery(query);
            lblMessage.Text = "Registered Successfully";
            txtUsername.Text = "";
            txtPassword.Text = "";
            Txt_Doctor_id.Text = "";


        }
    }
}