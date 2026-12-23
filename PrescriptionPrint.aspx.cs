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
    public partial class PrescriptionPrint : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = Convert.ToInt32(Session["Consultation_id"]);
                string query = "select * from Consultation_tb inner join Patient_tb on Consultation_tb.Patient_id = Patient_tb.Patient_id left join Doctors_tb on Doctors_tb.Doctor_id = Consultation_tb.Doctor_id where Consultation_tb.Consultation_id = " + id +"";
                db_operation db = new db_operation();
                DataTable dt = db.exetable(query);
                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    lblConsultId.Text = "Consultation ID: " + row["Consultation_id"].ToString();
                    lblPatientName.Text = "Patient Name: " + row["Patient_name"].ToString();
                    lblAge.Text = "Age: " + row["Age"].ToString();
                    lblGender.Text = "Gender: " + row["Gender"].ToString();
                    lblPhone.Text = "Phone: " + row["Phone"].ToString();
                    lblDoctor.Text = "Doctor: " + row["Doctor_name"].ToString();
                    lblDate.Text = "Date: " + (row["Visit_date"] != DBNull.Value
                        ? Convert.ToDateTime(row["Visit_date"]).ToString("dd-MM-yyyy")
                        : "");
                    lblSymptoms.Text = "Symptoms: " + row["Symptoms"].ToString();
                    lblDiagnosis.Text = "Diagnosis: " + row["Diagnosis"].ToString();
                    lblPrescription.Text = "Prescription (Rx): " + row["Prescription"].ToString();

                }

            }

        }
    }
}