using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace I3332_project
{
    public partial class TrainerPage : Page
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
                Response.Redirect("Main_Page.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadTrainers();
            }
        }

        private void LoadTrainers()
        {
            int memberId = Convert.ToInt32(Session["MemberID"]);

            using (SqlConnection conn = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(@"

SELECT DISTINCT
    T.TrainerID,
    T.Name,
    T.Gender,
    T.PhoneNB,
    T.Age,
    T.Subscription,
    T.TrainingTime,

    CASE
        WHEN MT.TrainerID IS NOT NULL THEN 1
        ELSE 0
    END AS IsSelected

FROM Trainer T

INNER JOIN TrainerClass TC
    ON T.TrainerID = TC.TrainerID

INNER JOIN MemberClass MC
    ON TC.ClassID = MC.ClassID

LEFT JOIN MemberTrainer MT
    ON T.TrainerID = MT.TrainerID
    AND MT.MemberID = @MemberID

WHERE MC.MemberID = @MemberID

", conn);

                cmd.Parameters.AddWithValue("@MemberID", memberId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnAssignTrainer_Click(object sender, EventArgs e)
        {
            int memberId = Convert.ToInt32(Session["MemberID"]);

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                foreach (GridViewRow row in GridView1.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("chkSelect");
                    int trainerId = Convert.ToInt32(GridView1.DataKeys[row.RowIndex].Value);

                    if (chk != null)
                    {
                        if (chk.Checked)
                        {
                            SqlCommand insertCmd = new SqlCommand(
                                "IF NOT EXISTS (SELECT 1 FROM MemberTrainer WHERE MemberID=@m AND TrainerID=@t) " +
                                "INSERT INTO MemberTrainer (MemberID, TrainerID) VALUES (@m, @t)", conn);

                            insertCmd.Parameters.AddWithValue("@m", memberId);
                            insertCmd.Parameters.AddWithValue("@t", trainerId);

                            insertCmd.ExecuteNonQuery();
                        }
                        else
                        {
                            SqlCommand deleteCmd = new SqlCommand(
                                "DELETE FROM MemberTrainer WHERE MemberID=@m AND TrainerID=@t", conn);

                            deleteCmd.Parameters.AddWithValue("@m", memberId);
                            deleteCmd.Parameters.AddWithValue("@t", trainerId);

                            deleteCmd.ExecuteNonQuery();
                        }
                    }
                }
            }

            Response.Redirect("SummaryPage.aspx");
        }

        protected void btnBackSummary_Click(object sender, EventArgs e)
        {
            Response.Redirect("SummaryPage.aspx");
        }
    }
}