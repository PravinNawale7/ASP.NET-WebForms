using System;
using System.Data;
using System.Data.SqlClient;
namespace DBExamples
{
    public partial class Northwind_Customers_GridView_Paging : System.Web.UI.Page
    {
        DataSet ds;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CustomerDS"] == null)
            {
                SqlDataAdapter da = new SqlDataAdapter("Select CustomerID,ContactName,City,PostalCode,Country,Phone From Customers",ReadCS.Northwind);
                ds = new DataSet();
                da.Fill(ds, "Customers");
                Session["CustomerDS"] = ds;
                ShowData();
            }
            else
            {
                ds = (DataSet)Session["CustomerDS"];
            }
        }
        private void ShowData()
        {
            gvCustomers.DataSource = ds;
            gvCustomers.DataBind();

        }

        protected void gvCustomers_PageIndexChanging(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e)
        {
            gvCustomers.PageIndex = e.NewPageIndex;
            ShowData();
        }
    }
}