using System;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;

namespace StudentManagementSystemMASTER
{
    public partial class Student : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader dr;
      
        protected void Page_Load(object sender, EventArgs e)
        {

            con = new SqlConnection(ReadCS.Student);
            cmd = new SqlCommand();
            cmd.Connection = con;

            if (!IsPostBack)
            {
                LoadStudent();
                txtName.Focus();
            }
        }

        private void LoadStudent()
        {
            
            cmd.CommandText = "Select StudentID,StudentName,Gender,Department,Course,Skills from Students Order By StudentID";
            if(con.State == System.Data.ConnectionState.Closed)
            {
                con.Open();
            }
          
            dr = cmd.ExecuteReader();
            gvStudent.DataSource = dr;
            gvStudent.DataBind();
            con.Close();
        
        }

        private void Clear()
        {
            ddlDept.SelectedIndex = 0;
            ddlCourse.SelectedIndex = 0;
            rblGender.ClearSelection();
            foreach (ListItem item in cblSkills.Items)
            {
                item.Selected = false;
            }
            txtId.Text = txtName.Text = "";
        }


        protected void btnSave_Click(object sender, EventArgs e)
        {
            string skill = "";

            foreach (ListItem item in cblSkills.Items)
            {
                if (item.Selected)
                {
                    skill += item.Text + ",";
                }
            }
            cmd.CommandText = $"Insert into Students(StudentName,Gender,Department,Course,Skills) Values ('{txtName.Text}','{rblGender.SelectedItem.Text}','{ddlDept.SelectedItem.Text}','{ddlCourse.SelectedItem.Text}','{skill}')";
            con.Open();
            if(cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Record successfully inserted into the table');</script>");
                LoadStudent();
                Clear();
            }
            else
            {
                Response.Write("<script>alert('Failed inserting record into the table');</script>");

            }
            con.Close();
        }

        protected void ddlDept_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlCourse.Items.Clear();
            ddlCourse.Items.Add("-- Select Course --");

            cmd.CommandText = $"Select CourseName From Courses Where Department = '{ddlDept.SelectedValue}'";
            con.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                ddlCourse.Items.Add(dr["CourseName"].ToString());
            }
            con.Close();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Clear();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            cmd.CommandText = $"Select * From Students Where StudentID = {txtId.Text}";
            con.Open();
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                txtId.Text = dr["StudentID"].ToString();
                txtName.Text = dr["StudentName"].ToString();
                rblGender.SelectedValue = dr["Gender"].ToString();
                ddlDept.SelectedValue = dr["Department"].ToString();

                ddlCourse.Items.Clear();
                ddlCourse.Items.Add("-- Select Course --");
                ddlCourse.Items.Add(dr["Course"].ToString());
                ddlCourse.SelectedValue = dr["Course"].ToString();

                string[] skills = dr["Skills"].ToString().Split(',');

                foreach (ListItem item in cblSkills.Items)
                {
                    item.Selected = skills.Contains(item.Text);
                }

            }
            else
            {
                Response.Write("<script>alert('No record found with this ID');</script>");
            }
            con.Close();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string skills = "";
            foreach(ListItem item in cblSkills.Items)
            {
                if (item.Selected)
                {
                    skills += item.Text + ",";
                }
            }

            cmd.CommandText = $"Update Students Set StudentName='{txtName.Text}',Gender='{rblGender.SelectedValue}',Department='{ddlDept.SelectedItem.Text}',Course='{ddlCourse.SelectedItem.Text}',Skills='{skills}' Where StudentID='{txtId.Text}'";
            con.Open();
            if(cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Record updated successfully');</script>");
                LoadStudent();
                Clear();
            }
            else
            {
                Response.Write("<script>alert('Update failed');</script>");
            }
            con.Close();

        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            cmd.CommandText = $"Delete From Students Where StudentID={txtId.Text}";
            con.Open();
            if(cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Record deleted successfully');</script>");
                LoadStudent();
                Clear();
            }
            else
            {
                Response.Write("<script>alert('Delete failed');</script>");
            }
            con.Close();
        }
    }
}