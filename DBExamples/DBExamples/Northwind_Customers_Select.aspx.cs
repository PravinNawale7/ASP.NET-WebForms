using System;
using System.Data.SqlClient;
using System.Text;
namespace DBExamples
{
    public partial class Northwind_Customers_Select : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=PRAVIN\\SQLEXPRESS;Database=Northwind;Integrated Security=SSPI");
            //SqlCommand cmd = new SqlCommand("Select CustomerID,ContactName,City,PostalCode,Country,Phone From Customers", con);
            SqlCommand cmd = new SqlCommand(" Select* from Customers; Select* from Products;", con);


           
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            StringBuilder sb = new StringBuilder();
            sb.Append("<table border='1' align='center'>");
            sb.Append("<caption>Customer Details</caption>");
            sb.Append("<tr>");
            for(int i = 0; i < dr.FieldCount; i++)
            {
                sb.Append("<th>");
                sb.Append(dr.GetName(i));
                sb.Append("</th>");
            }
            sb.Append("</tr>");

            while (dr.Read())
            {


                sb.Append("<tr>");
                for (int i = 0; i < dr.FieldCount; i++)
                {
                    sb.Append("<td>");
                    sb.Append(dr.GetValue(i));
                    sb.Append("</td>");
                }
                sb.Append("</tr>");
            }


            sb.Append("</table>");
            Response.Write(sb.ToString());
            con.Close();

        
        }
    }
}