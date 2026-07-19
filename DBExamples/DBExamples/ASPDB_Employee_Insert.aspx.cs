using System;
using System.Data.SqlClient;

namespace DBExamples
{
    public partial class ASPDB_Employee_Insert : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader dr;

        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=Pravin\\SQLEXPRESS;Database=ASPDB;Integrated Security=SSPI");
            cmd = new SqlCommand();
            cmd.Connection = con;
            if (!IsPostBack)
            {
                LoadDept();
                txtName.Focus();
            }

        }
        private void LoadDept()
        {
            cmd.CommandText = "Select Did,Dname from Department Order By Did";
            con.Open();
            dr = cmd.ExecuteReader();
            ddlDept.DataSource = dr;
            ddlDept.DataTextField = "Dname";
            ddlDept.DataValueField = "Did";
            ddlDept.DataBind();
            ddlDept.Items.Insert(0, "-Selct Department-");
            con.Close();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            if (ddlDept.SelectedIndex > 0) {
                cmd.CommandText = $"Insert into Employee(Ename,Job,Salary,Did) Values ('{txtName.Text}','{txtJob.Text}',{txtSalary.Text},{ddlDept.SelectedValue})";
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    cmd.CommandText = "Select Max(Eid) from Employee";
                    txtId.Text = cmd.ExecuteScalar().ToString();
                }
                else
                {
                    Response.Write("<script>alert('Failed inserting record into the table)</script>");
                }
                con.Close();
            }
            else
            {
                Response.Write("<script>alert('Please Choose a Department to Insert')</script>");
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtId.Text = txtName.Text = txtJob.Text = txtSalary.Text = "";
            ddlDept.SelectedIndex = 0;
            txtName.Focus();

        }
    }
}