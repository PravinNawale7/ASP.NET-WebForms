using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace DBExamples
{
    public partial class ASPDB_Customer_GridView_Customize : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(ReadCS.ASPDB);
            SqlCommand cmd = new SqlCommand("Select Custid,Name,Balance,City,Status From Customer Order By Custid", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            gvCustomer.DataSource = dr;
            gvCustomer.DataBind();
            con.Close();


        }
    }
}