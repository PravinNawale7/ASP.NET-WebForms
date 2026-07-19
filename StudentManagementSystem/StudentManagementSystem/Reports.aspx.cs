using System;
using System.Web.UI.WebControls;

namespace StudentManagementSystem
{
    public partial class Reports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            string reports = "";

            foreach (ListItem item in lstReports.Items)
            {
                if (item.Selected)
                {
                    reports += item.Text + ", ";
                }
            }

            string exportType = chkExport.Checked
                ? "PDF Export Enabled"
                : "No Export";

            lblResult.Text =
                "<b>Selected Reports:</b> " + reports +
                "<br/><b>Email:</b> " + txtEmail.Text +
                "<br/><b>Export:</b> " + exportType;
        }
    }
}