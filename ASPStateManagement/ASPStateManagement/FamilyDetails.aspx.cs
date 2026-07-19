using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPStateManagement
{
    public partial class FamilyDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Data"] == null)
            {
                Response.Redirect("PersonalDetails.aspx");
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            if (Session["Data"] != null)
            {
                Dictionary<string, Object> userData = (Dictionary<string, Object>)Session["Data"];
                userData.Add("Spouse Name", txtSpouseName.Text);
                userData.Add("Father Name", txtFatherName.Text);
                userData.Add("Mother Name", txtMotherName.Text);
                userData.Add("Children", txtChildren.Text);
                Response.Redirect("DisplayDetails.aspx");
            }
            else
            {
                Response.Redirect("PersonalDetails.aspx");
            }
        }
    }
}