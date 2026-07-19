using System;
using System.Data.SqlClient;

namespace DBExamples
{
    public partial class ASPDB_Employee_SelectUpdateDelete : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=PRAVIN\\SQLEXPRESS;Database=ASPDB;Integrated Security=SSPI");
            cmd = new SqlCommand();
            cmd.Connection = con;
            if (!IsPostBack)
            {
                LoadEmp();
                LoadDepartment();
                ddlEmpId.Focus();
            }
        }
        private void LoadEmp()
        {
            cmd.CommandText = "Select Eid from Employee Order By Eid";
            if (con.State == System.Data.ConnectionState.Closed)
            {
                con.Open();
            }               
            dr = cmd.ExecuteReader();
            ddlEmpId.DataSource = dr;
            ddlEmpId.DataTextField = "Eid";
            ddlEmpId.DataValueField = "Eid";
            ddlEmpId.DataBind();
            ddlEmpId.Items.Insert(0, "-- Select Employee --");
            con.Close();
        }
        private void LoadDepartment()
        {
            cmd.CommandText = "Select Did,Dname from Department Order By Did";
            con.Open();
            dr = cmd.ExecuteReader();
            ddlDept.DataSource = dr;
            ddlDept.DataTextField = "Dname";
            ddlDept.DataValueField = "Did";
            ddlDept.DataBind();
            ddlDept.Items.Insert(0, "--Select Department--");
            con.Close();

        }

        protected void ddlEmpId_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlEmpId.SelectedIndex > 0)
            {
                cmd.CommandText = "Select Ename,Job,Salary,Did from Employee Where Eid="+ddlEmpId.SelectedValue;
                con.Open();
                dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["Ename"].ToString();
                    txtJob.Text = dr["Job"].ToString();
                    txtSalary.Text = dr["Salary"].ToString();
                    ddlDept.SelectedValue = dr["Did"].ToString();
                }
                else
                {
                    dr.Close();
                    Response.Write("<script>alert('Selected Record Not Available in Database')</script>");
                    ddlDept.SelectedIndex = 0;
                    txtName.Text = txtJob.Text = txtSalary.Text = "";
                    LoadEmp();
                    ddlEmpId.Focus();

                }
                con.Close();

            }
            else
            {
                ddlDept.SelectedIndex = 0;
                txtName.Text = txtJob.Text = txtSalary.Text = "";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if(ddlEmpId.SelectedIndex > 0)
            {
                if(ddlDept.SelectedIndex > 0)
                {
                    cmd.CommandText = $"Update Employee Set Ename='{txtName.Text}',Job='{txtJob.Text}',Salary='{txtSalary.Text}',Did='{ddlDept.SelectedValue}' Where Eid='{ddlEmpId.SelectedValue}'";
                    con.Open();
                    if(cmd.ExecuteNonQuery() > 0)
                    {
                        Response.Write("<script>alert('Record Update in the Table')</script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('Failed Updating Record in the Table')</script>");
                    }
                    con.Close();
                }
                else
                {
                    Response.Write("<script>alert('Please Choose a Department to Update')</script>");
                }
            }
            else
            {
                Response.Write("<script>alert('Please Choose an Employee to Update')</script>");
            }

        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if(ddlEmpId.SelectedIndex > 0)
            {
                if(ddlDept.SelectedIndex > 0)
                {
                    cmd.CommandText = $"Delete From Employee Where Eid='{ddlEmpId.SelectedValue}'";
                    con.Open();
                    if(cmd.ExecuteNonQuery() > 0)
                    {
                        Response.Write("<script>alert('Record Deleted from Table')</script>");
                        txtName.Text = txtJob.Text = txtSalary.Text = "";
                        ddlDept.SelectedIndex = 0;
                        LoadEmp();
                        ddlEmpId.Focus();
                        
                    }
                    else
                    {
                        Response.Write("<script>alert('Failed Deleting Record from Table')</script>");
                        con.Close();
                    }
                    
                }
                else
                {
                    Response.Write("<script>alert('Please Choose a Department to Delete')</script>");
                }
            }
            else
            {
                Response.Write("<script>alert('Please Choose an Employee to Delete')</script>");
            }

        }

        
    }
}