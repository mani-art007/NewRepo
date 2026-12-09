using System;
using System.Web.UI;
using System.Collections.Generic;
using System.IO;
using System.Xml.Serialization;

namespace Lab11
{
    public partial class _Default : Page
    {
        private string xmlPath;
        private static readonly object FileLock = new object();

        protected void Page_Load(object sender, EventArgs e)
        {
            xmlPath = Server.MapPath("~/App_Data/students.xml");

            if (!IsPostBack)
            {
                lock (FileLock)
                {
                    Directory.CreateDirectory(Path.GetDirectoryName(xmlPath));
                    if (!File.Exists(xmlPath))
                        SaveStudents(new List<Student>());

                    LoadData();
                }
            }
        }

        public class Student
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public int Age { get; set; }
        }

        private void SaveStudents(List<Student> students)
        {
            XmlSerializer xs = new XmlSerializer(typeof(List<Student>));

            using (StreamWriter sw = new StreamWriter(xmlPath))
                xs.Serialize(sw, students);
        }

        private List<Student> LoadStudents()
        {
            XmlSerializer xs = new XmlSerializer(typeof(List<Student>));

            using (StreamReader sr = new StreamReader(xmlPath))
                return (List<Student>)xs.Deserialize(sr);
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string name = TextBox1.Text.Trim();
            string ageText = TextBox2.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(ageText))
            {
                Label1.Text = "Please fill in all fields.";
                return;
            }

            int age;
            if (!int.TryParse(ageText, out age))
            {
                Label1.Text = "Age must be a number.";
                return;
            }

            lock (FileLock)
            {
                List<Student> students = LoadStudents();
                int nextId = students.Count > 0
                    ? students[students.Count - 1].Id + 1 : 1;

                students.Add(new Student { Id = nextId, Name = name, Age = age });
                SaveStudents(students);

                Label1.Text = "Student added successfully!";
                TextBox1.Text = TextBox2.Text = "";

                LoadData();
            }
        }

        private void LoadData()
        {
            GridView1.DataSource = LoadStudents();
            GridView1.DataBind();
        }
    }
}
