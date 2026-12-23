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
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                lblMessage.Visible = false;
            }

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string query = "select * from Users_tb where User_name ='" + txtUsername.Text + "' and Password ='" + txtPassword.Text + "'";
            db_operation db = new db_operation();
            DataTable dt = db.exetable(query);
            lblMessage.Visible = true;
            if (dt.Rows.Count > 0)
            {
                string role = dt.Rows[0][3].ToString();
                Session["User_id"] = dt.Rows[0][0].ToString();
                if (role == "-1" || role == "Admin")
                {
                    Response.Redirect("AdminHome.aspx");
                }

                else if (role == "Doctor")
                {
                    Session["Doctor_id"] = dt.Rows[0][4].ToString();
                    Response.Redirect("DoctorHome.aspx");
                }
                else
                {
                    Response.Redirect("FrontDeskHome.aspx");
                }
            }
            else
            {
                lblMessage.Text = "Invalid username or password";
            }

        }
           
        }
    }
