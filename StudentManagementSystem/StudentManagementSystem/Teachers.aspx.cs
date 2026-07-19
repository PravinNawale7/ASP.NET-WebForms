using System;

namespace StudentManagementSystem
{
    public partial class Teachers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            lblResult.Text =
                "<b>Teacher ID:</b> " + txtTeacherID.Text +
                "<br/><b>Teacher Name:</b> " + txtTeacherName.Text +
                "<br/><b>Email:</b> " + txtEmail.Text +
                "<br/><b>Phone:</b> " + txtPhone.Text +
                "<br/><b>Department:</b> " + ddlDepartment.SelectedValue +
                "<br/><b>Experience:</b> " + txtExperience.Text + " Years";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtTeacherID.Text = "";
            txtTeacherName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtExperience.Text = "";

            ddlDepartment.SelectedIndex = 0;

            lblResult.Text = "";
        }
    }
}