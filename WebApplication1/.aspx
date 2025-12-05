<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Text" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>今日作业答案</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/css/bootstrap.min.css" />
    <style>
        .container { margin: 30px auto; max-width: 800px; }
        .subject-btn { margin-bottom: 20px; text-align: center; }
        .answer-card { padding: 20px; border: 1px solid #eee; border-radius: 8px; }
        .date-title { color: #888; font-size: 14px; text-align: center; margin-bottom: 15px; }
        .btn { margin: 0 6px; }
        .answer-content p { line-height: 1.6; margin: 8px 0; }
        .text-center { text-align: center; }
        .d-block { display: block; }
        .mb-3 { margin-bottom: 12px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2 class="text-center text-primary">今日作业答案</h2>
            <p class="date-title">日期：2025年12月2日（星期二）</p>

            <!-- 科目切换按钮 -->
            <div class="subject-btn">
                <asp:Button ID="btnMath" runat="server" Text="数学" CssClass="btn btn-primary" OnClick="BtnSubject_Click" CommandArgument="Math" />
                <asp:Button ID="btnEnglish" runat="server" Text="英语" CssClass="btn btn-success" OnClick="BtnSubject_Click" CommandArgument="English" />
                <asp:Button ID="btnChinese" runat="server" Text="语文" CssClass="btn btn-info" OnClick="BtnSubject_Click" CommandArgument="Chinese" />
            </div>

            <!-- 答案展示区域 -->
            <div class="answer-card">
                <asp:Label ID="lblSubjectTitle" runat="server" Text="请选择科目查看答案" Font-Size="18px" Font-Bold="true" CssClass="text-center d-block mb-3" />
                <div class="answer-content">
                    <asp:Literal ID="litAnswerContent" runat="server" />
                </div>
            </div>
        </div>
    </form>

    <script runat="server">
        // 页面加载事件
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ShowAnswer("Math"); // 首次加载默认显示数学
            }
        }

        // 科目按钮点击事件
        protected void BtnSubject_Click(object sender, EventArgs e)
        {
            string subject = ((System.Web.UI.WebControls.Button)sender).CommandArgument;
            ShowAnswer(subject);
        }

        // 显示对应科目答案
        private void ShowAnswer(string subject)
        {
            string subjectName = "";
            StringBuilder answerContent = new StringBuilder();

            switch (subject)
            {
                case "Math":
                    subjectName = "数学作业答案";
                    answerContent.AppendLine("<p><strong>一、选择题（节选5题）</strong></p>");
                    answerContent.AppendLine("1. A（移项变号：3x - 2x = 5 + 1 → x=6）<br />");
                    answerContent.AppendLine("2. C（去括号：2x - 6 = 3x - 3 → x=-3）<br />");
                    answerContent.AppendLine("3. B（比例方程：3(x+1)=10 → x=7/3）<br />");
                    answerContent.AppendLine("4. D（列方程：2x + 5 = 15 → x=5）<br />");
                    answerContent.AppendLine("5. A（合并同类项：-2x = 4 → x=-2）<br />");
                    answerContent.AppendLine("<p><strong>二、填空题（节选3题）</strong></p>");
                    answerContent.AppendLine("11. x=3（2x - 5 = 1 → 2x=6）<br />");
                    answerContent.AppendLine("12. m=2（代入x=2：4 - m = 2）<br />");
                    answerContent.AppendLine("13. 30°（三角形内角和：x + 2x + 3x=180°）<br />");
                    break;

                case "English":
                    subjectName = "英语作业答案（八年级上册 Unit 6）";
                    answerContent.AppendLine("<p><strong>一、单项选择（节选5题）</strong></p>");
                    answerContent.AppendLine("1. B（want to do sth. 固定搭配）<br />");
                    answerContent.AppendLine("2. A（be different from 与……不同）<br />");
                    answerContent.AppendLine("3. C（in the future 用一般将来时）<br />");
                    answerContent.AppendLine("4. D（ask sb. not to do sth.）<br />");
                    answerContent.AppendLine("5. B（形容词比较级 taller than）<br />");
                    answerContent.AppendLine("<p><strong>二、阅读理解（节选2题）</strong></p>");
                    answerContent.AppendLine("21. B（根据原文第一段第二句）<br />");
                    answerContent.AppendLine("22. D（第三段提到“practice speaking English daily”）<br />");
                    break;

                case "Chinese":
                    subjectName = "语文作业答案（九年级上册 古诗文+阅读）";
                    answerContent.AppendLine("<p><strong>一、古诗文默写（节选4空）</strong></p>");
                    answerContent.AppendLine("1. 露从今夜白，___月是故乡明___（杜甫《月夜忆舍弟》）<br />");
                    answerContent.AppendLine("2. ___怀旧空吟闻笛赋___，到乡翻似烂柯人（刘禹锡）<br />");
                    answerContent.AppendLine("3. 但愿人长久，___千里共婵娟___（苏轼）<br />");
                    answerContent.AppendLine("4. ___居庙堂之高则忧其民___，处江湖之远则忧其君（范仲淹）<br />");
                    answerContent.AppendLine("<p><strong>二、文言文翻译（1句）</strong></p>");
                    answerContent.AppendLine("不以物喜，不以己悲 → 不因外物好坏和自己得失而或喜或悲<br />");
                    break;
            }

            lblSubjectTitle.Text = subjectName;
            litAnswerContent.Text = answerContent.ToString();
        }
    </script>
</body>
</html>