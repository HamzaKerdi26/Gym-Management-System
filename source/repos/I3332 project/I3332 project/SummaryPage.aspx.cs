using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace I3332_project
{
    public partial class SummaryPage : Page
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
                LoadSummary();
            }
        }

        private void LoadSummary()
        {
            int memberId = Convert.ToInt32(Session["MemberID"]);

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                string query = @"

SELECT 
    M.MemberID,
    M.Name,
    M.Username,

    (
        SELECT STRING_AGG(C.Name, ', ')
        FROM MemberClass MC
        INNER JOIN Classes C
            ON MC.ClassID = C.ClassID
        WHERE MC.MemberID = M.MemberID
    ) AS Classes,

    (
        SELECT STRING_AGG(T.Name, ', ')
        FROM MemberTrainer MT
        INNER JOIN Trainer T
            ON MT.TrainerID = T.TrainerID
        WHERE MT.MemberID = M.MemberID
    ) AS Trainers

FROM Member M
WHERE M.MemberID = @id
";

                SqlCommand cmd = new SqlCommand(query, conn);

                cmd.Parameters.AddWithValue("@id", memberId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvSummary.DataSource = dt;
                gvSummary.DataBind();
            }
        }

        protected void btnClasses_Click(object sender, EventArgs e)
        {
            Response.Redirect("ClassesPage.aspx");
        }

        protected void btnTrainer_Click(object sender, EventArgs e)
        {
            Response.Redirect("TrainerPage.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("MainPage.aspx");
        }
    }
}