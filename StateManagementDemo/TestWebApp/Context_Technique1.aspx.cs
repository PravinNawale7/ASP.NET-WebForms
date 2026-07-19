using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TestWebApp
{
    public partial class Sample : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if(txtLogin.Text == "login" && txtPwd.Text == "login")
            {
                Context.Items["LoginName"] = "Pravin";
                Server.Transfer("Welcome.aspx");
            }
            else
            {
                lblStatus.Text = "Invalid Password";
            }
        }
    }
}