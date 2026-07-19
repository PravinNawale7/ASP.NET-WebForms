using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace TestWebApp
{
    public partial class Login : System.Web.UI.Page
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
               
                LoadData();
                txtID.Focus();
            }

        }
        private void LoadData()
        {
   
            cmd.CommandText = "Select StudentID,StudentName,Department,Email,MobileNumber from Student Order By StudentID";
            if(con.State == System.Data.ConnectionState.Closed)
            {
                con.Open();
            }
         
            dr = cmd.ExecuteReader();
            gvStudent.DataSource = dr;
            gvStudent.DataBind();
            con.Close();
        }
        private void ClearData()
        {
            ddlDept.SelectedIndex = 0;
            txtID.Text = txtName.Text = txtEmail.Text = txtMobileNo.Text = "";
            txtID.Focus();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (ddlDept.SelectedIndex > 0)
            {


                cmd.CommandText = $"Insert into Student(StudentID,StudentName,Department,Email,MobileNumber) Values ('{txtID.Text}','{txtName.Text}','{ddlDept.SelectedValue}','{txtEmail.Text}','{txtMobileNo.Text}')";
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    Response.Write("<script>alert('Record Inserted into the table)</script>");
                    LoadData();
                    ClearData();

                }
                else
                {
                    Response.Write("<script>alert('Failed inserting record into the table)</script>");
                }
                con.Close();
            }
            else
            {
                Response.Write("<script>alert('Please Select Department')</script>");
            }

        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearData();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            cmd.CommandText = $"Select StudentID,StudentName,Department,Email,MobileNumber from Student Where StudentID = '{txtID.Text}'";
            con.Open();
            dr = cmd.ExecuteReader();
            gvStudent.DataSource = dr;
            gvStudent.DataBind();
            con.Close();
        }
    }
}