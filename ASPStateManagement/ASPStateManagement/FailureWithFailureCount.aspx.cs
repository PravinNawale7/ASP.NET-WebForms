using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPStateManagement
{
    public partial class FailureWithFailureCount : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string Name = Request.QueryString["Name"];
            string Count = Request.QueryString["Count"];

            Response.Write($"Hello {Name},you have failed all {Count} attempts to login.");

        }
    }
}