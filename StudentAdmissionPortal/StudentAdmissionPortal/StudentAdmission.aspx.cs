using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI.WebControls;

namespace StudentAdmissionPortal
{
    public partial class StudentAdmission : System.Web.UI.Page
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
                LoadStudent();
                txtName.Focus();
            }
        }

        private void LoadStudent()
        {
            cmd.CommandText = "Select StudentId,StudentName,Course,City from Student1 Order By StudentId";
            if(con.State == System.Data.ConnectionState.Closed)
            {
                con.Open();
            }
            dr = cmd.ExecuteReader();
            gvStudents.DataSource = dr;
            gvStudents.DataBind();
            con.Close();

        }
        private void Clear()
        {
            txtName.Text = txtEmail.Text = txtMobile.Text = txtFee.Text = "";
            ddlCity.SelectedIndex = 0;
            ddlCourse.SelectedIndex = 0;
            rblGender.SelectedIndex = -1;
            cbSkills.ClearSelection();
            calDob.SelectedDates.Clear();
            calAdmissionDate.SelectedDates.Clear();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string skills = "";
            foreach (ListItem item in cbSkills.Items)
            {
                if(item.Selected)
                {
                    skills += item.Text + ",";
                }
            }
            skills = skills.TrimEnd(',');

            string photoFile = "";
            if (fuPhoto.HasFile)
            {
                string folderPath = Server.MapPath("~/Images/");
                if(!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string fileName = Path.GetFileName(fuPhoto.FileName);

                string filePath = folderPath + fileName;
                fuPhoto.SaveAs(filePath);

                photoFile = "~/Images/" + fileName; 

            }
            cmd.CommandText = $"INSERT INTO Student1 (StudentName, Email, Mobile, DOB, Gender, City, Course, Skills, Photo, Fees, AdmissionDate) " +
                              $"VALUES ('{txtName.Text}', '{txtEmail.Text}', '{txtMobile.Text}', '{calDob.SelectedDate:yyyy-MM-dd}', '{rblGender.SelectedValue}', '{ddlCity.SelectedValue}', '{ddlCourse.SelectedValue}', '{skills}', '{photoFile}', {txtFee.Text}, '{calAdmissionDate.SelectedDate:yyyy-MM-dd}')";
            con.Open();
            if(cmd.ExecuteNonQuery() > 0) {
                Response.Write("<script>alert('Record inserted successfully');</script>");
                LoadStudent();
                Clear();


            }
            else
            {
                Response.Write("<script>alert('Record not inserted');</script>");
            }
            con.Close();

        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedStudentId"] != null)
            {
                int studentId = Convert.ToInt32(ViewState["SelectedStudentId"]);

                string skills = "";
                foreach (ListItem item in cbSkills.Items)
                {
                    if (item.Selected)
                    {
                        skills += item.Text + ",";
                    }
                }
                skills = skills.TrimEnd(',');

                string photoFile = "";

                if (ViewState["OldPhoto"] != null)
                {
                    photoFile = ViewState["OldPhoto"].ToString();
                }


                if (fuPhoto.HasFile)
                {
                    string folderPath = Server.MapPath("~/Images/");

                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }


                    string fileName = Path.GetFileName(fuPhoto.FileName);

                    string filePath = folderPath + fileName;

                    fuPhoto.SaveAs(filePath);


                    photoFile = "~/Images/" + fileName;
                }

                cmd.CommandText = $"Update Student1 Set StudentName='{txtName.Text}'," +
                    $"Email='{txtEmail.Text}'," +
                    $"Mobile='{txtMobile.Text}'," +
                    $"DOB='{calDob.SelectedDate:yyyy-MM-dd}'," +
                    $"Gender='{rblGender.SelectedValue}'," +
                    $"City='{ddlCity.SelectedValue}'," +
                    $"Course='{ddlCourse.SelectedValue}'," +
                    $"Skills='{skills}'," +
                  $"Photo='{photoFile}'," +
                    $"Fees={txtFee.Text}," +
                    $"AdmissionDate='{calAdmissionDate.SelectedDate:yyyy-MM-dd}' " +
                    $"Where StudentId={studentId}";
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    Response.Write("<script>alert('Record updated successfully');</script>");
                    LoadStudent();
                    Clear();
                }
                else
                {
                    Response.Write("<script>alert('Record not updated');</script>");
                }
                con.Close();
            }
            else
            {
                Response.Write("<script>alert('Please select a student to update');</script>");

            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if(ViewState["SelectedStudentId"] != null)
            {
                int studentId = Convert.ToInt32(ViewState["SelectedStudentId"]);
                cmd.CommandText = $"Delete from Student1 where StudentId={studentId}";
                con.Open();
                if (cmd.ExecuteNonQuery() > 0)
                {
                    Response.Write("<script>alert('Record deleted successfully');</script>");
                    LoadStudent();
                    Clear();
                }
                else
                {
                    Response.Write("<script>alert('Record not deleted');</script>");
                }
                con.Close();
            }
            else 
            {                 
                Response.Write("<script>alert('Please select a student to delete');</script>"); 
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Clear();
        }
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            cmd.CommandText =
            $"SELECT StudentId,StudentName,Course,City FROM Student1 WHERE StudentName LIKE '%{txtSearch.Text}%'";


          con.Open();
            dr = cmd.ExecuteReader();

            gvStudents.DataSource = dr;
            gvStudents.DataBind();

            con.Close();
        }

        protected void gvStudents_SelectedIndexChanged(object sender, EventArgs e)
        {
            int StudentId = Convert.ToInt32(gvStudents.SelectedDataKey.Value);
            cmd.CommandText = $"Select * from Student1 where StudentId={StudentId}";
            con.Open();
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                txtName.Text = dr["StudentName"].ToString();
                txtEmail.Text = dr["Email"].ToString();
                txtMobile.Text = dr["Mobile"].ToString();
                calDob.SelectedDate = Convert.ToDateTime(dr["DOB"]);
                rblGender.SelectedValue = dr["Gender"].ToString();
                ddlCity.SelectedValue = dr["City"].ToString();
                ddlCourse.SelectedValue = dr["Course"].ToString();
                ViewState["OldPhoto"] = dr["Photo"].ToString();
                txtFee.Text = dr["Fees"].ToString();
                calAdmissionDate.SelectedDate = Convert.ToDateTime(dr["AdmissionDate"]);
                cbSkills.ClearSelection();
                string[] selectedSkills = dr["Skills"].ToString().Split(',');
                foreach (string skill in selectedSkills)
                {
                    ListItem item = cbSkills.Items.FindByText(skill);
                    if (item != null)
                    {
                        item.Selected = true;
                    }
                }
            }
            con.Close();
            ViewState["SelectedStudentId"] = StudentId;
        }
    }
}