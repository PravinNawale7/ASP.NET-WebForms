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
    public partial class ASPDB_Customer_GridView_Editing : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection(ReadCS.ASPDB);
            cmd = new SqlCommand();
            cmd.Connection = con;
            if (!IsPostBack)
            {
                LoadData();
            }
        }
        private void LoadData()
        {
            cmd.CommandText = "Select Custid,Name,Balance,City,Status From Customer Where Status=1 Order By Custid";
            if (con.State != System.Data.ConnectionState.Open)
            {
                con.Open();
            }
            SqlDataReader dr = cmd.ExecuteReader();
            gvCustomer.DataSource = dr;
            gvCustomer.DataBind();
            con.Close();
        }

        protected void gvCustomer_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvCustomer.EditIndex = e.NewEditIndex;
            LoadData();
        }

        protected void gvCustomer_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvCustomer.EditIndex = -1;
            LoadData();
        }

        protected void gvCustomer_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {


                int Custid = int.Parse(gvCustomer.Rows[e.RowIndex].Cells[0].Text);
                string Name = ((TextBox)gvCustomer.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
                decimal Balance = decimal.Parse(((TextBox)gvCustomer.Rows[e.RowIndex].Cells[2].Controls[0]).Text);
                string City = ((TextBox)gvCustomer.Rows[e.RowIndex].Cells[3].Controls[0]).Text;

                cmd.CommandText = $"Update Customer Set Name='{Name}',Balance='{Balance}',City='{City}' Where Custid={Custid}";
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    gvCustomer.EditIndex = -1;
                    LoadData();
                }
            }
            catch(Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message.Replace("'", "") + "'</script>");
            }
            finally
            {
                con.Close();
            }
        }

        protected void gvCustomer_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int Custid = int.Parse(gvCustomer.Rows[e.RowIndex].Cells[0].Text);
                cmd.CommandText = $"Update Customer Set Status=0 Where Custid={Custid}";
                con.Open();
                if(cmd.ExecuteNonQuery() > 0)
                {
                    LoadData();
                }
            }
            catch(Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message.Replace("'", "") + "'</script>");

            }
            finally
            {
                con.Close();
            }
        }

       
    }
}