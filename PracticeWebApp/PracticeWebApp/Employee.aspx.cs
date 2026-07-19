using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PracticeWebApp
{
    public partial class Test : System.Web.UI.Page
    {
         static List<EmployeeModal> employees = new List<EmployeeModal>();
        EmployeeModal employee;

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                txtName.Focus();
            }
            

        }
        private void ShowData()
        {
            gvEmployee.DataSource = employees;
            gvEmployee.DataBind();

        }
        private void ClearForm()
        {
            txtEmpId.Text = "";
            txtName.Text = "";
            txtSalary.Text = "";

            ddlDept.SelectedIndex = 0;
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
             employee = new EmployeeModal
            {
                ID = Convert.ToInt32(txtEmpId.Text),
                Name = txtName.Text,
                Department = ddlDept.SelectedItem.Text,
                Salary = Convert.ToDouble(txtSalary.Text)
            };

            var existingEmployee = employees.Find(emp => emp.ID == employee.ID);

            if (existingEmployee != null)
            {
                Response.Write("Employee Already Exits");
            }
            else
            {
                employees.Add(employee);
                ClearForm();
            }

            ShowData();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            
            if(employees.Count > 0)
            {
                int id = Convert.ToInt32(txtEmpId.Text);

                var findEmp = employees.Find(emp => emp.ID == id);

         
                
                    if (findEmp != null)
                    {
                        txtName.Text = findEmp.Name;
                        ddlDept.SelectedItem.Text = findEmp.Department;
                        txtSalary.Text = findEmp.Salary.ToString();
                    ShowData();
                    }
                
                else
                {
                    Response.Write("Employee Not Found");
                }
         
            }
        }

        protected void Update_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(txtEmpId.Text);

            var emp = employees.Find(E => E.ID == id);

            if (emp != null)
            {
                emp.Name = txtName.Text;
                emp.Department = ddlDept.SelectedItem.Text;
                emp.Salary = Convert.ToDouble(txtSalary.Text);
                ShowData();
            }
        }

        protected void Delete_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(txtEmpId.Text);

            var emp = employees.Find(E => E.ID == id);

            if (emp != null)
            {
                employees.Remove(emp);
                ShowData();
            }
        }
    }
}