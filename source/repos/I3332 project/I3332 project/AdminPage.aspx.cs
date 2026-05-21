using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace I3332_project
{
    public partial class Admin_Page : Page
    {
        private string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;
AttachDbFilename=C:\Users\OHK20250617\Documents\GymDB.mdf;
Integrated Security=True;
Connect Timeout=30;
Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {

        }

     
        // CHANGE PANELS
    
        protected void ddlTables_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlMember.Visible = false;
            pnlTrainer.Visible = false;
            pnlClass.Visible = false;

            if (ddlTables.SelectedValue == "Member")
            {
                pnlMember.Visible = true;
            }
            else if (ddlTables.SelectedValue == "Trainer")
            {
                pnlTrainer.Visible = true;
            }
            else
            {
                pnlClass.Visible = true;
            }
        }

        // LOAD DATA

        protected void btnLoad_Click(object sender, EventArgs e)
        {
            string table = ddlTables.SelectedValue;

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM " + table, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // VALIDATION
        private bool IsMemberEmpty()
        {
            return txtMemberName.Text.Trim() == "" ||
                   txtMemberUsername.Text.Trim() == "" ||
                   txtMemberPassword.Text.Trim() == "" ||
                   txtMemberAge.Text.Trim() == "" ||
                   txtMemberEmail.Text.Trim() == "" ||
                   txtMemberPhone.Text.Trim() == "" ||
                   txtMemberGender.Text.Trim() == "";
        }

        private bool IsTrainerEmpty()
        {
            return txtTrainerName.Text.Trim() == "" ||
                   txtTrainerGender.Text.Trim() == "" ||
                   txtTrainerPhone.Text.Trim() == "" ||
                   txtTrainerAge.Text.Trim() == "" ||
                   txtTrainerSubscription.Text.Trim() == "" ||
                   txtTrainerTrainingTime.Text.Trim() == "";
        }

        private bool IsClassEmpty()
        {
            return txtClassName.Text.Trim() == "" ||
                   txtClassDate.Text.Trim() == "" ||
                   txtStartTime.Text.Trim() == "" ||
                   txtEndTime.Text.Trim() == "";
        }

        // INSERT
        protected void btnInsert_Click(object sender, EventArgs e)
        {
            string table = ddlTables.SelectedValue;

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();
                SqlCommand cmd;

                // MEMBER
                if (table == "Member")
                {
                    if (IsMemberEmpty())
                    {
                        Response.Write("<script>alert('Fill all member fields');</script>");
                        return;
                    }

                    SqlCommand checkCmd = new SqlCommand(
                        "SELECT COUNT(*) FROM Member WHERE Username=@Username", conn);

                    checkCmd.Parameters.AddWithValue("@Username", txtMemberUsername.Text);

                    int exists = (int)checkCmd.ExecuteScalar();

                    if (exists > 0)
                    {
                        Response.Write("<script>alert('Username already exists!');</script>");
                        return;
                    }

                    cmd = new SqlCommand(@"
INSERT INTO Member (Username, Password, Name, Age, Email, PhoneNB, Gender)
VALUES (@Username, @Password, @Name, @Age, @Email, @Phone, @Gender)", conn);

                    cmd.Parameters.AddWithValue("@Username", txtMemberUsername.Text);
                    cmd.Parameters.AddWithValue("@Password", txtMemberPassword.Text);
                    cmd.Parameters.AddWithValue("@Name", txtMemberName.Text);
                    cmd.Parameters.AddWithValue("@Age", txtMemberAge.Text);
                    cmd.Parameters.AddWithValue("@Email", txtMemberEmail.Text);
                    cmd.Parameters.AddWithValue("@Phone", txtMemberPhone.Text);
                    cmd.Parameters.AddWithValue("@Gender", txtMemberGender.Text);
                }

                // TRAINER
                else if (table == "Trainer")
                {
                    if (IsTrainerEmpty())
                    {
                        Response.Write("<script>alert('Fill all trainer fields');</script>");
                        return;
                    }

                    cmd = new SqlCommand(@"
INSERT INTO Trainer (Name, Gender, PhoneNB, Age, Subscription, TrainingTime)
VALUES (@Name, @Gender, @Phone, @Age, @Subscription, @TrainingTime)", conn);

                    cmd.Parameters.AddWithValue("@Name", txtTrainerName.Text);
                    cmd.Parameters.AddWithValue("@Gender", txtTrainerGender.Text);
                    cmd.Parameters.AddWithValue("@Phone", txtTrainerPhone.Text);
                    cmd.Parameters.AddWithValue("@Age", txtTrainerAge.Text);
                    cmd.Parameters.AddWithValue("@Subscription", txtTrainerSubscription.Text);
                    cmd.Parameters.AddWithValue("@TrainingTime", txtTrainerTrainingTime.Text);
                }

                // CLASS
                else
                {
                    if (IsClassEmpty())
                    {
                        Response.Write("<script>alert('Fill all class fields');</script>");
                        return;
                    }

                    if (!TimeSpan.TryParse(txtStartTime.Text, out TimeSpan start) ||
                        !TimeSpan.TryParse(txtEndTime.Text, out TimeSpan end))
                    {
                        Response.Write("<script>alert('Invalid time format');</script>");
                        return;
                    }

                    if (start >= end)
                    {
                        Response.Write("<script>alert('Start time must be earlier than end time');</script>");
                        return;
                    }

                    cmd = new SqlCommand(@"
INSERT INTO Classes (Name, Date, StartTime, EndTime)
VALUES (@Name, @Date, @StartTime, @EndTime)", conn);

                    cmd.Parameters.AddWithValue("@Name", txtClassName.Text);
                    cmd.Parameters.AddWithValue("@Date", txtClassDate.Text);
                    cmd.Parameters.AddWithValue("@StartTime", txtStartTime.Text);
                    cmd.Parameters.AddWithValue("@EndTime", txtEndTime.Text);
                }

                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Inserted Successfully');</script>");
            }

            btnLoad_Click(null, null);
        }
        // UPDATE
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string table = ddlTables.SelectedValue;

            if (txtID.Text.Trim() == "")
            {
                Response.Write("<script>alert('Enter ID');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();
                SqlCommand cmd;

                // MEMBER
                if (table == "Member")
                {
                    if (IsMemberEmpty())
                    {
                        Response.Write("<script>alert('Fill all member fields');</script>");
                        return;
                    }

                    SqlCommand checkCmd = new SqlCommand(
                        "SELECT COUNT(*) FROM Member WHERE Username=@Username AND MemberID <> @ID", conn);

                    checkCmd.Parameters.AddWithValue("@Username", txtMemberUsername.Text);
                    checkCmd.Parameters.AddWithValue("@ID", txtID.Text);

                    int exists = (int)checkCmd.ExecuteScalar();

                    if (exists > 0)
                    {
                        Response.Write("<script>alert('Username already taken by another user!');</script>");
                        return;
                    }

                    cmd = new SqlCommand(@"
UPDATE Member
SET Username=@Username, Password=@Password, Name=@Name, Age=@Age,
    Email=@Email, PhoneNB=@Phone, Gender=@Gender
WHERE MemberID=@ID", conn);

                    cmd.Parameters.AddWithValue("@Username", txtMemberUsername.Text);
                    cmd.Parameters.AddWithValue("@Password", txtMemberPassword.Text);
                    cmd.Parameters.AddWithValue("@Name", txtMemberName.Text);
                    cmd.Parameters.AddWithValue("@Age", txtMemberAge.Text);
                    cmd.Parameters.AddWithValue("@Email", txtMemberEmail.Text);
                    cmd.Parameters.AddWithValue("@Phone", txtMemberPhone.Text);
                    cmd.Parameters.AddWithValue("@Gender", txtMemberGender.Text);
                    cmd.Parameters.AddWithValue("@ID", txtID.Text);
                }

                // TRAINER
                else if (table == "Trainer")
                {
                    if (IsTrainerEmpty())
                    {
                        Response.Write("<script>alert('Fill all trainer fields');</script>");
                        return;
                    }

                    cmd = new SqlCommand(@"
UPDATE Trainer
SET Name=@Name, Gender=@Gender, PhoneNB=@Phone, Age=@Age,
    Subscription=@Subscription, TrainingTime=@TrainingTime
WHERE TrainerID=@ID", conn);

                    cmd.Parameters.AddWithValue("@Name", txtTrainerName.Text);
                    cmd.Parameters.AddWithValue("@Gender", txtTrainerGender.Text);
                    cmd.Parameters.AddWithValue("@Phone", txtTrainerPhone.Text);
                    cmd.Parameters.AddWithValue("@Age", txtTrainerAge.Text);
                    cmd.Parameters.AddWithValue("@Subscription", txtTrainerSubscription.Text);
                    cmd.Parameters.AddWithValue("@TrainingTime", txtTrainerTrainingTime.Text);
                    cmd.Parameters.AddWithValue("@ID", txtID.Text);
                }

                // CLASS
                else
                {
                    if (IsClassEmpty())
                    {
                        Response.Write("<script>alert('Fill all class fields');</script>");
                        return;
                    }

                    if (!TimeSpan.TryParse(txtStartTime.Text, out TimeSpan start) ||
                        !TimeSpan.TryParse(txtEndTime.Text, out TimeSpan end))
                    {
                        Response.Write("<script>alert('Invalid time format');</script>");
                        return;
                    }

                    if (start >= end)
                    {
                        Response.Write("<script>alert('Start time must be earlier than end time');</script>");
                        return;
                    }

                    cmd = new SqlCommand(@"
UPDATE Classes
SET Name=@Name, Date=@Date, StartTime=@StartTime, EndTime=@EndTime
WHERE ClassID=@ID", conn);

                    cmd.Parameters.AddWithValue("@Name", txtClassName.Text);
                    cmd.Parameters.AddWithValue("@Date", txtClassDate.Text);
                    cmd.Parameters.AddWithValue("@StartTime", txtStartTime.Text);
                    cmd.Parameters.AddWithValue("@EndTime", txtEndTime.Text);
                    cmd.Parameters.AddWithValue("@ID", txtID.Text);
                }

                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected == 0)
                {
                    Response.Write("<script>alert('ID not found. No record updated.');</script>");
                }
                else
                {
                    Response.Write("<script>alert('Updated Successfully');</script>");
                }
            }

            btnLoad_Click(null, null);
        }

        // GRID SELECT
        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            int index = GridView1.SelectedIndex;
            if (index < 0) return;

            string table = ddlTables.SelectedValue;
            GridViewRow row = GridView1.SelectedRow;

            txtID.Text = row.Cells[1].Text;

            if (table == "Member")
            {
                txtMemberUsername.Text = row.Cells[2].Text;
                txtMemberPassword.Text = row.Cells[3].Text;
                txtMemberName.Text = row.Cells[4].Text;
                txtMemberAge.Text = row.Cells[5].Text;
                txtMemberEmail.Text = row.Cells[6].Text;
                txtMemberPhone.Text = row.Cells[7].Text;
                txtMemberGender.Text = row.Cells[8].Text;
            }
            else if (table == "Trainer")
            {
                txtTrainerName.Text = row.Cells[2].Text;
                txtTrainerGender.Text = row.Cells[3].Text;
                txtTrainerPhone.Text = row.Cells[4].Text;
                txtTrainerAge.Text = row.Cells[5].Text;
                txtTrainerSubscription.Text = row.Cells[6].Text;
                txtTrainerTrainingTime.Text = row.Cells[7].Text;
            }
            else if (table == "Classes")
            {
                txtClassName.Text = row.Cells[2].Text;
                txtClassDate.Text = row.Cells[3].Text;
                txtStartTime.Text = row.Cells[4].Text;
                txtEndTime.Text = row.Cells[5].Text;
            }
        }

        // DELETE
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string table = ddlTables.SelectedValue;

            if (txtID.Text.Trim() == "")
            {
                Response.Write("<script>alert('Enter ID');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();
                SqlCommand cmd;

                // MEMBER
                if (table == "Member")
                {
                    cmd = new SqlCommand(@"
DELETE FROM MemberClass WHERE MemberID = @ID;
DELETE FROM MemberTrainer WHERE MemberID = @ID;
DELETE FROM Member WHERE MemberID = @ID;", conn);

                    cmd.Parameters.AddWithValue("@ID", txtID.Text);
                }

                // TRAINER
                else if (table == "Trainer")
                {
                    cmd = new SqlCommand(@"
DELETE FROM MemberTrainer WHERE TrainerID = @ID;
DELETE FROM TrainerClass WHERE TrainerID = @ID;
DELETE FROM Trainer WHERE TrainerID = @ID;", conn);

                    cmd.Parameters.AddWithValue("@ID", txtID.Text);
                }

                // CLASS
                else
                {
                    cmd = new SqlCommand(@"
DELETE FROM MemberClass WHERE ClassID = @ID;
DELETE FROM TrainerClass WHERE ClassID = @ID;
DELETE FROM Classes WHERE ClassID = @ID;", conn);

                    cmd.Parameters.AddWithValue("@ID", txtID.Text);
                }

                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Deleted Successfully');</script>");
            }

            btnLoad_Click(null, null);
        }


        protected void btnBackMain_Click(object sender, EventArgs e)
        {
            Response.Redirect("MainPage.aspx");
        }
        protected void btnAssignTrainer_Click(object sender, EventArgs e)
        {
            if (txtID.Text.Trim() == "")
            {
                Response.Write("<script>alert('Enter Trainer ID');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                SqlCommand cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM Trainer WHERE TrainerID=@ID", conn);

                cmd.Parameters.AddWithValue("@ID", txtID.Text);

                int exists = (int)cmd.ExecuteScalar();

                if (exists == 0)
                {
                    Response.Write("<script>alert('Trainer ID does not exist');</script>");
                    return;
                }
            }

            Response.Redirect("AssignTrainer.aspx?TrainerID=" + txtID.Text);
        }
    }
}