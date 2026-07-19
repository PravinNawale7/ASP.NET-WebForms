using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TestWebApp
{
    public partial class QueryString_Technique2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if(txtLogin.Text == "login" && txtPwd.Text == "login")
            {
                Response.Redirect("Welcome.aspx?LoginName="+txtLogin.Text+"&Password="+txtPwd.Text);
            }
            else
            {
                lblStatus.Text = "Invalid Password";
            }
        }
    }
}