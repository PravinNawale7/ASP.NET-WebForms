using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPStateManagement
{
    public partial class FailureWithStaySignedIn : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string User = Request.Cookies["User"].Value;
            string Count = Request.Cookies["Count"].Value;
            Response.Write($"Hello {User},You Failed all the {Count} Options to login.");
        }
    }
}