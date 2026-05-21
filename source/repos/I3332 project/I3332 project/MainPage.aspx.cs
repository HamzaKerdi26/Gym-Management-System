using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace I3332_project
{
    public partial class Main_Page : Page
    {
        private string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;
AttachDbFilename=C:\Users\OHK20250617\Documents\GymDB.mdf;
Integrated Security=True;
Connect Timeout=30;
Encrypt=False";
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        //  MEMBER LOGIN 
        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            string username = TextBoxM1.Text.Trim();
            string password = TextBoxM2.Text.Trim();

            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
            {
                Response.Write("<script>alert('Please enter username and password');</script>");
                return;
            }


            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                SqlCommand cmd = new SqlCommand(
                    "SELECT MemberID FROM Member WHERE Username=@Username AND Password=@Password",
                    conn);

                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    int memberId = Convert.ToInt32(result);

                    // STORE ID IN SESSION
                    Session["MemberID"] = memberId;
                    Session["Username"] = username;

                    Response.Redirect("SummaryPage.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Invalid member username or password!');</script>");
                }
            }
        }

        //  ADMIN LOGIN 
        protected void BtnAdmin_Click(object sender, EventArgs e)
        {
            string username = tbxUN.Text.Trim();
            string password = tbxPass.Text.Trim();

            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
            {
                Response.Write("<script>alert('Please enter admin username and password');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                string query = @"
            SELECT COUNT(*) 
            FROM Admin 
            WHERE Username = @Username 
            AND Password = @Password
        ";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                int count = (int)cmd.ExecuteScalar();

                if (count == 1)
                {
                    Response.Redirect("AdminPage.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Invalid username or password!');</script>");
                }
            }
        }
    }
}