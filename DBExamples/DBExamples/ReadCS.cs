using System.Configuration;
namespace DBExamples
{
    public class ReadCS
    {
        public static string ASPDB
        {
            get { return ConfigurationManager.ConnectionStrings["ASPDBCS"].ConnectionString; }
        }

        public static string Northwind
        {
            get { return ConfigurationManager.ConnectionStrings["NorthwindCS"].ConnectionString;}
        }
    }
}