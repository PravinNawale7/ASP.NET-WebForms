using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPStateManagement
{
    public partial class LoginWithFailureCount : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtUser.Focus();
                ViewState["FailureCount"] = 0;
            }

        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtUser.Text = txtPassword.Text = lblMsg.Text = "";
            txtUser.Focus();
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if(txtUser.Text == "admin" && txtPassword.Text == "admin")
            {
                Response.Redirect("SuccessWithFailureCount.aspx?Name=" + txtUser.Text);
            }
            else
            {
                int Count = (int)ViewState["FailureCount"] + 1;
                if(Count == 3)
                {
                    Response.Redirect("FailureWithFailureCount.aspx?Name=" + txtUser.Text + "&Count=" + Count);
                }
                ViewState["FailureCount"] = Count;
                lblMsg.Text = Count + " attempts failed and maximum is 3 only.";
            }
          }
    }
}