using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace I3332_project
{
    public partial class AssignTrainer : Page
    {
        private string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;
AttachDbFilename=C:\Users\OHK20250617\Documents\GymDB.mdf;
Integrated Security=True;
Connect Timeout=30;
Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["TrainerID"] == null)
            {
                Response.Write("<script>alert('Trainer ID Missing');window.location='Admin_Page.aspx';</script>");
                return;
            }

            if (!IsPostBack)
                LoadClasses();
        }

        private int TrainerId =>
            Convert.ToInt32(Request.QueryString["TrainerID"]);

        private void LoadClasses()
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                string query = @"
SELECT 
c.ClassID,
c.Name,
c.Date,
c.StartTime,
c.EndTime,
CASE WHEN tc.ClassID IS NULL THEN 0 ELSE 1 END AS IsSelected
FROM Classes c
LEFT JOIN TrainerClass tc 
ON c.ClassID = tc.ClassID AND tc.TrainerID = @TrainerID";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                da.SelectCommand.Parameters.AddWithValue("@TrainerID", TrainerId);

                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnAssign_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                foreach (GridViewRow row in GridView1.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("chkSelect");
                    int classId = Convert.ToInt32(GridView1.DataKeys[row.RowIndex].Value);

                    if (chk.Checked)
                    {
                        SqlCommand cmd = new SqlCommand(@"
IF NOT EXISTS (SELECT 1 FROM TrainerClass WHERE TrainerID=@t AND ClassID=@c)
INSERT INTO TrainerClass (TrainerID, ClassID) VALUES (@t,@c)", conn);

                        cmd.Parameters.AddWithValue("@t", TrainerId);
                        cmd.Parameters.AddWithValue("@c", classId);
                        cmd.ExecuteNonQuery();
                    }
                    else
                    {
                        SqlCommand cmd = new SqlCommand(@"
DELETE FROM TrainerClass WHERE TrainerID=@t AND ClassID=@c", conn);

                        cmd.Parameters.AddWithValue("@t", TrainerId);
                        cmd.Parameters.AddWithValue("@c", classId);
                        cmd.ExecuteNonQuery();
                    }
                }
            }

            Response.Write("<script>alert('Updated Successfully');</script>");
            LoadClasses();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminPage.aspx");
        }
    }
}