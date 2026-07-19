using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPStateManagement
{
    public partial class PersonalDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
          
            Dictionary<string, Object> userData = new Dictionary<string, object>();
            userData.Add("First Name", txtFirstName.Text);
            userData.Add("Last Name", txtLastName.Text);
            userData.Add("Email ID", txtEmail.Text);
            userData.Add("Phone", txtPhone.Text);
            Session["Data"] = userData;
            Response.Redirect("FamilyDetails.aspx");
            
            
        }
    }
}