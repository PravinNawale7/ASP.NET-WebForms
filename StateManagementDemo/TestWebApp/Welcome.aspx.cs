using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TestWebApp
{
    public partial class Welcome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //lblTitle.Text = "Welcome" + Context.Items["LoginName"].ToString(); //Context State Management Technique
            lblTitle.Text = "Hello " + Request.QueryString["LoginName"] + "<br/>" + "Your Password: " + Request.QueryString["Password"];
        }
    }
}