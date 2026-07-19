using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace DBExamples
{
    public partial class Northwind_Employees_GridView_Sorting : System.Web.UI.Page
    {
        DataSet ds;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["EmployeesDS"] == null)
            {
                SqlDataAdapter da = new SqlDataAdapter("Select EmployeeId,LastName,FirstName,BirthDate,City,PostalCode,HomePhone From Employees Order By EmployeeId Asc", ReadCS.Northwind);
                ds = new DataSet();
                da.Fill(ds, "Employees");
                Session["EmployeesDS"] = ds;
                ViewState["SortOrder"] = "EmployeeId Asc";
                gvEmployees.DataSource = ds;
                gvEmployees.DataBind();
            }
            else
            {
                ds = (DataSet)Session["EmployeesDS"];
            }
        }

        protected void gvEmployees_Sorting(object sender, GridViewSortEventArgs e)
        {
            string[] sarr = ViewState["SortOrder"].ToString().Split(' ');

            if (sarr[0] == e.SortExpression)
            {
                if (sarr[1] == "Asc")
                {
                    ViewState["SortOrder"] = e.SortExpression + " Desc";
                }
                else
                {
                    ViewState["SortOrder"] = e.SortExpression + " Asc";
                }
            }
            else
            {
                ViewState["SortOrder"] = e.SortExpression + " Asc";

            }
            DataView dv = ds.Tables["Employees"].DefaultView;
            dv.Sort = ViewState["SortOrder"].ToString();
            gvEmployees.DataSource = dv;
            gvEmployees.DataBind();
        }
    }
}