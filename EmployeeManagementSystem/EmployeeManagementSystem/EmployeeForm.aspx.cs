using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace EmployeeManagementSystem
{
    public partial class EmployeeForm : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader dr;

        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=PRAVIN\\SQLEXPRESS;Database=NewDB;Integrated Security=SSPI");
            cmd = new SqlCommand();
            cmd.Connection = con;
            if (!IsPostBack)
            {
                LoadEmp();
                txtName.Focus();
            }
        }

        private void LoadEmp()
        {
            cmd.CommandText = "Select * from Employee1 Where IsActive='1' Order By EmployeeID";
            if(con.State == System.Data.ConnectionState.Closed)
            {
                con.Open();
            }
          
            dr = cmd.ExecuteReader();
            gvEmployee.DataSource = dr;
            gvEmployee.DataBind();
            con.Close();
        }

        private void Clear()
        {
            ddlDept.SelectedIndex = 0;
            rblStatus.ClearSelection();
            rblGender.ClearSelection();
            txtName.Text = txtEmail.Text = txtPhone.Text = txtSalary.Text = txtDate.Text = "";
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            string statusValue = rblStatus.SelectedValue;

            cmd.CommandText = ($"Insert into Employee1 (EmpName,Email,Phone,Gender,Department,Salary,JoiningDate,IsActive) " +
                $"Values('{txtName.Text}','{txtEmail.Text}',{txtPhone.Text},'{rblGender.SelectedValue}','{ddlDept.SelectedItem.Text}',{txtSalary.Text},'{txtDate.Text}',{statusValue})");
            con.Open();
            if(cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Record Inserted Successfully.')</script>");
                LoadEmp();
                Clear();
            }
            else
            {
                Response.Write("<script>alert('Failed to inserting Record.')</script>");

            }
            con.Close();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Clear();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (ddlDept.SelectedIndex > 0)
            {
                cmd.CommandText = $"Update Employee1 Set EmpName='{txtName.Text}'," +
                    $"Email='{txtEmail.Text}',Phone='{txtPhone.Text}'," +
                    $"Gender='{rblGender.SelectedValue}',Department='{ddlDept.SelectedItem.Text}'," +
                    $"Salary={txtSalary.Text},JoiningDate='{txtDate.Text}'," +
                    $"IsActive={rblStatus.SelectedValue} Where EmployeeID={ViewState["SelectedEmpID"]}";
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    Response.Write("<script>alert('Record Updated Successfully.')</script>");
                    LoadEmp();
                    Clear();
                    ViewState["SelectedEmpID"] = null;
                }
                else
                {
                    Response.Write("<script>alert('Failed to updating Record.')</script>");
                }
                con.Close();
            }
            else
            {
                Response.Write("<script>alert('Please select a department.')</script>");
            }
            }
        

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedEmpID"] == null)
            {
                Response.Write("<script>alert('Please Select Employee First.')</script>");
                return;
            }

            cmd.CommandText = $"Update Employee1 Set IsActive='0' " +
                              $"Where EmployeeID={ViewState["SelectedEmpID"]}";

            con.Open();

            if (cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Record Deleted Successfully.')</script>");

                LoadEmp();
                Clear();

                ViewState["SelectedEmpID"] = null;
            }
            else
            {
                Response.Write("<script>alert('Failed to deleting Record.')</script>");
            }

            con.Close();
        }

        protected void gvEmployee_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SelectRow")
            {
                string empID = e.CommandArgument.ToString();

                cmd.CommandText = $"SELECT * FROM Employee1 WHERE EmployeeID={empID}";
                con.Open();
                dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["EmpName"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtPhone.Text = dr["Phone"].ToString();
                    rblGender.SelectedValue = dr["Gender"].ToString();
                    ddlDept.SelectedValue = dr["Department"].ToString();
                    txtSalary.Text = dr["Salary"].ToString();
                    txtDate.Text = Convert.ToDateTime(dr["JoiningDate"]).ToString("yyyy-MM-dd");

                    rblStatus.ClearSelection();
                    int statusValue = Convert.ToInt32(dr["IsActive"]); 
                    rblStatus.SelectedValue = statusValue.ToString();  
                }

                con.Close();

                ViewState["SelectedEmpID"] = empID;
            }


        }
    }
}