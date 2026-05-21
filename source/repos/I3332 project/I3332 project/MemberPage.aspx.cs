using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace I3332_project
{
    public partial class Member_Form : Page
    {
        private string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;
AttachDbFilename=C:\Users\OHK20250617\Documents\GymDB.mdf;
Integrated Security=True;
Connect Timeout=30;
Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {

           
            // VALIDATION
         

            if (string.IsNullOrWhiteSpace(txtUsername.Text) ||
                string.IsNullOrWhiteSpace(txtPassword.Text) ||
                string.IsNullOrWhiteSpace(txtName.Text) ||
                string.IsNullOrWhiteSpace(txtAge.Text) ||
                string.IsNullOrWhiteSpace(txtEmail.Text) ||
                string.IsNullOrWhiteSpace(txtPhone.Text))
            {
                Response.Write("<script>alert('Please fill all fields');</script>");
                return;
            }



            if (!int.TryParse(txtAge.Text, out int age) || age <= 0)
            {
                Response.Write("<script>alert('Age must be greater than 0');</script>");
                return;
            }

            // EMAIL VALIDATION
           

            string email = txtEmail.Text;

            int atIndex = email.IndexOf('@');
            int dotIndex = email.LastIndexOf('.');

            if (atIndex <= 0 || dotIndex < atIndex + 2 || dotIndex == email.Length - 1)
            {
                Response.Write("<script>alert('Invalid email format');</script>");
                return;
            }

            // PHONE VALIDATION
          

            string phone = txtPhone.Text;

            // must contain only numbers
            if (!long.TryParse(phone, out _))
            {
                Response.Write("<script>alert('Phone number must contain only numbers');</script>");
                return;
            }

            // Lebanese numbers 8 digits
            if (phone.Length < 8)
            {
                Response.Write("<script>alert('Phone number must be at least 8 digits');</script>");
                return;
            }

            // GENDER VALIDATION
           

            if (string.IsNullOrEmpty(rblGender.SelectedValue))
            {
                Response.Write("<script>alert('Please select gender');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                SqlCommand check = new SqlCommand(
                    "SELECT COUNT(*) FROM Member WHERE Username=@u", conn);
                check.Parameters.AddWithValue("@u", txtUsername.Text);

                int exists = (int)check.ExecuteScalar();

                if (exists > 0)
                {
                    Response.Write("<script>alert('Username already exists');</script>");
                    return;
                }

                SqlCommand cmd = new SqlCommand(@"
INSERT INTO Member (Username, Password, Name, Age, Email, PhoneNB, Gender)
VALUES (@Username, @Password, @Name, @Age, @Email, @PhoneNB, @Gender)", conn);

                cmd.Parameters.AddWithValue("@Username", txtUsername.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Age", age);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@PhoneNB", txtPhone.Text);
                cmd.Parameters.AddWithValue("@Gender", rblGender.SelectedValue);

                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('Member registered successfully!');</script>");

                SqlCommand getId = new SqlCommand(
                    "SELECT MemberID FROM Member WHERE Username=@u", conn);

                getId.Parameters.AddWithValue("@u", txtUsername.Text);

                int memberId = Convert.ToInt32(getId.ExecuteScalar());

                // save session
                Session["MemberID"] = memberId;
                Session["Username"] = txtUsername.Text;

                // go to classes page
                Response.Redirect("ClassesPage.aspx");
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("MainPage.aspx");
        }
    }
}