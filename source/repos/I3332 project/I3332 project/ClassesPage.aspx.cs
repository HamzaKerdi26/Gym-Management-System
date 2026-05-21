using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace I3332_project
{
    public partial class ClassesPage : Page
    {
        private string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;
AttachDbFilename=C:\Users\OHK20250617\Documents\GymDB.mdf;
Integrated Security=True;
Connect Timeout=30;
Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["MemberID"] == null)
            {
                Response.Write("<script>alert('Please login first!');window.location='Main_Page.aspx';</script>");
                return;
            }

            if (!IsPostBack)
            {
                LoadClasses();
            }
        }

        private void LoadClasses()
        {
            int memberId = Convert.ToInt32(Session["MemberID"]);

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                string query = @"
                    SELECT c.ClassID, c.Name, c.Date, c.StartTime, c.EndTime,
                           CASE WHEN mc.ClassID IS NULL THEN 0 ELSE 1 END AS IsSelected
                    FROM Classes c
                    LEFT JOIN MemberClass mc
                    ON c.ClassID = mc.ClassID AND mc.MemberID = @MemberID";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@MemberID", memberId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnAssign_Click(object sender, EventArgs e)
        {
            int memberId = Convert.ToInt32(Session["MemberID"]);

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                foreach (GridViewRow row in GridView1.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("chkSelect");

                    if (chk != null)
                    {
                        int classId = Convert.ToInt32(GridView1.DataKeys[row.RowIndex].Value);

                        if (chk.Checked)
                        {
                            SqlCommand checkCmd = new SqlCommand(
                                "SELECT COUNT(*) FROM MemberClass WHERE MemberID=@m AND ClassID=@c",
                                conn);

                            checkCmd.Parameters.AddWithValue("@m", memberId);
                            checkCmd.Parameters.AddWithValue("@c", classId);

                            int exists = (int)checkCmd.ExecuteScalar();

                            if (exists == 0)
                            {
                                SqlCommand insertCmd = new SqlCommand(
                                    "INSERT INTO MemberClass (MemberID, ClassID) VALUES (@m, @c)",
                                    conn);

                                insertCmd.Parameters.AddWithValue("@m", memberId);
                                insertCmd.Parameters.AddWithValue("@c", classId);

                                insertCmd.ExecuteNonQuery();
                            }
                        }
                        else
                        {
                            SqlCommand deleteCmd = new SqlCommand(
                                "DELETE FROM MemberClass WHERE MemberID=@m AND ClassID=@c",
                                conn);

                            deleteCmd.Parameters.AddWithValue("@m", memberId);
                            deleteCmd.Parameters.AddWithValue("@c", classId);

                            deleteCmd.ExecuteNonQuery();
                        }
                    }
                }
            }

            Response.Redirect("TrainerPage.aspx");
        }
        //  BACK BUTTON
        protected void btnBackSummary_Click(object sender, EventArgs e)
        {
            Response.Redirect("SummaryPage.aspx");
        }
    }
}