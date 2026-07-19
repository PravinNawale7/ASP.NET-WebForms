using System;
using System.Data.Odbc;
using System.Data.OleDb;
using System.Data.SqlClient;
namespace DBExamples
{
    public partial class TestConnection : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            OdbcConnection con = new OdbcConnection("DSN=SqlDsn");
            con.Open();
            Response.Write($"<script>alert('Connection is {con.State} with SQL Server using Odbc Driver.')</script>");
            con.Close();
            Response.Write($"<script>alert('Connection is {con.State} with SQL Server using Odbc Driver.')</script>");

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            OleDbConnection con = new OleDbConnection();
            con.ConnectionString = "Provider=SQLOLEDB;Data Source=PRAVIN\\SQLEXPRESS;Database=Master;User Id=Sa;Password=Pravin@7";
            //con.ConnectionString = "Provider=SQLOLEDB ;Data Source=PRAVIN\\SQLEXPRESS;Database=Master;Integrated Security=SSPI";
            con.Open();
            Response.Write($"<script>alert('Connection is {con.State} with SQL Server using OleDb Provider.')</script>");
            con.Close();
            Response.Write($"<script>alert('Connection is {con.State} with SQL Server using OleDb Provider.')</script>");

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection();
            //con.ConnectionString="Data Source=PRAVIN\\SQLEXPRESS;Database=Master;User Id=Sa;Password=Pravin@7";
            con.ConnectionString = "Data Source=PRAVIN\\SQLEXPRESS;Database=Master;Integrated Security=SSPI";
            con.Open();
            Response.Write($"<script>alert('Connection is {con.State} with SQL Server using Framework Provider.')</script>");
            con.Close();
            Response.Write($"<script>alert('Connection is {con.State} with SQL Server using SQL Framework Provider.')</script>");


        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            OleDbConnection con = new OleDbConnection();
            con.ConnectionString = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\\ExcelDocs\\School.xlsx;Extended Properties=Excel 12.0 Xml";
            con.Open();
            Response.Write($"<script>alert('Connection is {con.State} with MS Excel using OleDb Provider.')</script>");
            con.Close();
            Response.Write($"<script>alert('Connection is {con.State} with MS Excel using OleDb Provider.')</script>");

        }
    }
}