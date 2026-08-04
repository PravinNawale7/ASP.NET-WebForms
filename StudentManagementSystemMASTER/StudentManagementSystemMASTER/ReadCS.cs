using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Configuration;

namespace StudentManagementSystemMASTER
{
    public class ReadCS
    {
        public static string Student
        {
            get { return ConfigurationManager.ConnectionStrings["StudentDBCS"].ConnectionString; }
        }
    }
}