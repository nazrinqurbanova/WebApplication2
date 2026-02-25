using System;
using System.Web.UI;

namespace WebApplication2
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            if (username == "Nazrin" && password == "1234")
            {
                Session["User"] = username;
                Response.Redirect("~/Calculator.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid username or password";
                lblMessage.Visible = true;
            }
        }
    }
}