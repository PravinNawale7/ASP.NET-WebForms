using System;

namespace StudentManagementSystem
{
    public partial class Courses : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            lblResult.Text =
                "<b>Course ID:</b> " + txtCourseID.Text +
                "<br/><b>Course Name:</b> " + txtCourseName.Text +
                "<br/><b>Duration:</b> " + ddlDuration.SelectedValue +
                "<br/><b>Fees:</b> ₹" + txtFees.Text +
                "<br/><b>Trainer:</b> " + txtTrainer.Text;
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtCourseID.Text = "";
            txtCourseName.Text = "";
            txtFees.Text = "";
            txtTrainer.Text = "";

            ddlDuration.SelectedIndex = 0;

            lblResult.Text = "";
        }
    }
}