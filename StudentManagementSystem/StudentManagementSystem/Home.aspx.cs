using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentManagementSystem
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboard();
                LoadNotices();
            }
        }

        private void LoadDashboard()
        {
            lblStudents.Text = "350";
            lblCourses.Text = "25";
            lblTeachers.Text = "40";
            lblAdmissions.Text = "15";
        }

        private void LoadNotices()
        {
            blNotices.Items.Add("Semester Exam starts from 20 July");
            blNotices.Items.Add("Fees last date: 15 July");
            blNotices.Items.Add("Holiday: Sunday");
        }
    }
}