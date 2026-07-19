using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPStateManagement
{
    public partial class LoginWithStaySignedIn : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtUser.Focus();
                ViewState["FailureCount"] = 0;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (txtUser.Text == "admin" && txtPassword.Text == "admin")
            {
                HttpCookie cookie = new HttpCookie("LoginCookie");
                cookie["User"] = txtUser.Text;
                cookie["Password"] = txtPassword.Text;
                if (cbStay.Checked)
                {
                    cookie.Expires = DateTime.Now.AddDays(30);
                }
                Response.Cookies.Add(cookie);
                Response.Redirect("SuccessWithStaySignedIn.aspx");


            }
            else
            {
                int Count = (int)ViewState["FailureCount"] + 1;
                if(Count == 3)
                {
                    Response.Cookies["User"].Value = txtUser.Text;
                    Response.Cookies["Count"].Value = Count.ToString();
                    Response.Redirect("FailureWithStaySignedIn.aspx");

                }
                ViewState["FailureCount"] = Count;
                lblMsg.Text = Count + " attempt(s) failed and maximum is 3 only.";
            }
        }

                protected void btnReset_Click(object sender, EventArgs e)
                {
                    cbStay.Checked = false;
                    txtUser.Text = txtPassword.Text = lblMsg.Text = "";
                    txtUser.Focus();

                }
        
    }
}