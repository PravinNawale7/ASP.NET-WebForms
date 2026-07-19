using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
namespace DBExamples
{
    public partial class ASPDB_Customer_Select : System.Web.UI.Page
    {
        DataSet ds;
        int RowIndex;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CustomerDS"] == null)
            {
                //SqlDataAdapter da =
                //    new SqlDataAdapter("Select Custid,Name,Balance,City,Status from Customer Order By Custid",
                //    "Data Source=PRAVIN\\SQLEXPRESS;Database=ASPDB;Integrated Security=SSPI");

                //string ConStr = ConfigurationManager.ConnectionStrings["ASPDBCS"].ConnectionString;


                //SqlDataAdapter da =
                //   new SqlDataAdapter("Select Custid,Name,Balance,City,Status from Customer Order By Custid",
                //   ConStr);

                SqlDataAdapter da =
                   new SqlDataAdapter("Select Custid,Name,Balance,City,Status from Customer Order By Custid",
                   ReadCS.ASPDB);

                ds = new DataSet();
                da.Fill(ds,"Customer");
                Session["CustomerDS"] = ds;
                ViewState["RowIndex"] = RowIndex;
                ShowData();
            }
            else
            {
                ds = (DataSet)Session["CustomerDS"];
                RowIndex = (int)ViewState["RowIndex"];
            }
        }

        private void ShowData()
        {
            txtId.Text = ds.Tables[0].Rows[RowIndex]["CustId"].ToString();
            txtName.Text = ds.Tables[0].Rows [RowIndex]["Name"].ToString();
            txtBalance.Text = ds.Tables[0].Rows[RowIndex]["Balance"].ToString();
            txtCity.Text = ds.Tables[0].Rows[RowIndex]["City"].ToString();
            cbStatus.Checked = (bool)ds.Tables[0].Rows[RowIndex]["Status"];
            ViewState["RowIndex"] = RowIndex;
        }

        protected void btnFirst_Click(object sender, EventArgs e)
        {
            RowIndex = 0;
            ShowData();
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            if(RowIndex > 0)
            {
                RowIndex -= 1;
                ShowData();

            }
            else
            {
                Response.Write("<script>alert('You are at first record of the table.')</script>");

            }

        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            if(RowIndex < ds.Tables[0].Rows.Count - 1)
            {
                RowIndex += 1;
                ShowData();
                ViewState["RowIndex"] = RowIndex;
            }
            else
            {
                Response.Write("<script>alert('You are at last record of the table.')</script>");
            }
        }

        protected void btnLast_Click(object sender, EventArgs e)
        {
            RowIndex = ds.Tables[0].Rows.Count - 1;
            ShowData();
        }
    }
}