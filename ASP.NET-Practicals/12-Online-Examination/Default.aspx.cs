using System;
using System.Collections.Generic;
using System.Web.UI;

namespace OnlineExamApp
{
    public partial class _Default : Page
    {
        public class Question
        {
            public string Text { get; set; }
            public List<string> Options { get; set; }
            public int CorrectAnswerIndex { get; set; }
        }

        private List<Question> Questions = new List<Question>()
        {
            new Question
            {
                Text = "What is the capital of France?",

                Options = new List<string>
                {
                    "Berlin", "Madrid", "Paris", "Rome"
                },

                CorrectAnswerIndex = 2
            },

            new Question
            {
                Text = "What does CPU stand for?",

                Options = new List<string>
                {
                    "Central Process Unit",
                    "Central Processing Unit",
                    "Computer Personal Unit",
                    "Cental Processor Unit"
                },

                CorrectAnswerIndex = 1
            },

            new Question
            {
                Text = "Which language is used for web apps?",

                Options = new List<string>
                {
                    "Python", "C#", "JavaScript",
                    "All of the above"
                },

                CorrectAnswerIndex = 3
            }
        };

        private int CurrentQuestionIndex
        {
            get => ViewState["CurrentQuestionIndex"] != null ?
                (int)ViewState["CurrentQuestionIndex"] : 0;

            set => ViewState["CurrentQuestionIndex"] = value;
        }

        private int Score
        {
            get => ViewState["Score"] != null ?
                (int)ViewState["Score"] : 0;

            set => ViewState["Score"] = value;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CurrentQuestionIndex = 0;
                Score = 0;

                DisplayQuestion();
            }
        }

        private void DisplayQuestion()
        {
            if (CurrentQuestionIndex < Questions.Count)
            {
                var question = Questions[CurrentQuestionIndex];

                lblQuestion.Text =
                    $"Q{CurrentQuestionIndex + 1}: {question.Text}";

                rblOptions.DataSource = question.Options;
                rblOptions.DataBind();
                rblOptions.ClearSelection();

                lblResult.Visible = false;
            }
            else
            {
                lblQuestion.Visible = false;
                rblOptions.Visible = false;
                btnNext.Visible = false;

                lblResult.Visible = true;
                lblResult.ForeColor = System.Drawing.Color.Green;

                lblResult.Text =
                    $"Examination completed! Your score is " +
                    $"{Score} out of {Questions.Count}.";
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            if (rblOptions.SelectedIndex == -1)
            {
                lblResult.ForeColor = System.Drawing.Color.Red;
                lblResult.Text = "Please select an answer.";
                lblResult.Visible = true;

                return;
            }

            var question = Questions[CurrentQuestionIndex];

            if (rblOptions.SelectedIndex ==
                question.CorrectAnswerIndex)
            {
                Score++;
            }

            CurrentQuestionIndex++;

            DisplayQuestion();
        }
    }
}
