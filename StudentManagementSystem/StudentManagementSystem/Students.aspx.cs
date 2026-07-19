using System;
using System.Web.UI.WebControls;

namespace StudentManagementSystem
{
    public partial class Students : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string skills = "";

            foreach (ListItem item in cblSkills.Items)
            {
                if (item.Selected)
                {
                    skills += item.Text + ", ";
                }
            }

            lblResult.Text =
                "<b>Student ID:</b> " + txtID.Text +
                "<br/><b>Name:</b> " + txtName.Text +
                "<br/><b>Gender:</b> " + rblGender.SelectedValue +
                "<br/><b>Department:</b> " + ddlDept.SelectedValue +
                "<br/><b>Course:</b> " + ddlCourse.SelectedValue +
                "<br/><b>Skills:</b> " + skills;
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtID.Text = "";
            txtName.Text = "";

            rblGender.ClearSelection();

            ddlDept.SelectedIndex = 0;
            ddlCourse.SelectedIndex = 0;

            foreach (ListItem item in cblSkills.Items)
            {
                item.Selected = false;
            }

            lblResult.Text = "";
        }
    }
}