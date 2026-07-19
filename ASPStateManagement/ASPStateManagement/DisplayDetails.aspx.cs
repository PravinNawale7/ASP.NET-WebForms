using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPStateManagement
{
    public partial class DisplayDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Data"] != null)
            {


                Dictionary<string, Object> userData = (Dictionary<string, Object>)Session["Data"];
                foreach (string Key in userData.Keys)
                {
                    Response.Write(Key + ": " + userData[Key] + "<br/>");
                }
            }
            else
            {
                Response.Redirect("PersonalDetails.aspx");
            }
        }
    }
}