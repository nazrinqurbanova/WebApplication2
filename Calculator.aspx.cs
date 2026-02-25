using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class Calculator : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Login.aspx");
            }
        }

        protected void Operation_Click(object sender, EventArgs e)
        {
            lblCalcMessage.Visible = false;
            lblResult.Text = "";

            double num1, num2;

            if (!double.TryParse(txtNumber1.Text.Trim(), out num1) ||
                !double.TryParse(txtNumber2.Text.Trim(), out num2))
            {
                lblCalcMessage.Text = "Please enter valid numbers.";
                lblCalcMessage.Visible = true;
                return;
            }

            Button btn = (Button)sender;
            string op = btn.CommandArgument;

            double result = 0;

            switch (op)
            {
                case "Add":
                    result = num1 + num2;
                    break;

                case "Subtract":
                    result = num1 - num2;
                    break;

                case "Multiply":
                    result = num1 * num2;
                    break;

                case "Divide":
                    if (num2 == 0)
                    {
                        lblCalcMessage.Text = "Cannot divide by zero.";
                        lblCalcMessage.Visible = true;
                        return;
                    }
                    result = num1 / num2;
                    break;
            }

            lblResult.Text = "Result: " + result.ToString();
        }
    }
}