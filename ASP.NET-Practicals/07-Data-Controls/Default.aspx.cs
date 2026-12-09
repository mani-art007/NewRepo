using System;
using System.Web.UI;
using System.Collections.Generic;

namespace Lab07
{
    public partial class _Default : Page
    {
        public class Student
        {
            public int ID { get; set; }
            public string Name { get; set; }
            public int Age { get; set; }
            public string Email { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                List<Student> students = new List<Student>()
                {
                    new Student { ID = 1, Name = "Alice", Age = 20,
                        Email = "alice@example.com" },
                    new Student { ID = 2, Name = "Bob", Age = 22,
                        Email = "bob@example.com" },
                    new Student { ID = 3, Name = "Charlie", Age = 19,
                        Email = "charlie@example.com" },
                    new Student { ID = 4, Name = "David", Age = 21,
                        Email = "david@example.com" }
                };

                gvStudents.DataSource = students;
                gvStudents.DataBind();

                dvStudent.DataSource = new List<Student> { students[0] };
                dvStudent.DataBind();
            }
        }
    }
}
