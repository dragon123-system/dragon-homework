<%@ Page Language="VB" AutoEventWireup="true" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Text" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>今日作业答案</title>
    <style type="text/css">
        /* 全局样式 */
        body { font-family: "Microsoft YaHei", Arial, sans-serif; max-width: 900px; margin: 0 auto; padding: 30px 20px; line-height: 1.6; color: #333; }
        h1 { text-align: center; color: #2c3e50; border-bottom: 2px solid #3498db; padding-bottom: 15px; margin-bottom: 30px; }
        hr { border: none; border-top: 1px solid #eee; margin: 25px 0; }
        /* 按钮样式 */
        .btn { display: inline-block; padding: 8px 20px; margin: 0 8px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; transition: background-color 0.3s; }
        .btn-math { background-color: #3498db; color: white; }
        .btn-math:hover { background-color: #2980b9; }
        .btn-english { background-color: #2ecc71; color: white; }
        .btn-english:hover { background-color: #27ae60; }
        .btn-chinese { background-color: #e74c3c; color: white; }
        .btn-chinese:hover { background-color: #c0392b; }
        /* 答案区域样式 */
        .answer-title { color: #2c3e50; margin-bottom: 15px; }
        .answer-content { background-color: #f8f9fa; padding: 20px; border-radius: 6px; border-left: 4px solid #3498db; white-space: pre-wrap; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>今日作业答案（2025年12月2日）</h1>
        
        <!-- 美化后的科目按钮 -->
        <div style="text-align: center; margin-bottom: 20px;">
            <asp:Button ID="btnMath" runat="server" Text="数学" OnClick="BtnSubject_Click" CommandArgument="Math" CssClass="btn btn-math" />
            <asp:Button ID="btnEnglish" runat="server" Text="英语" OnClick="BtnSubject_Click" CommandArgument="English" CssClass="btn btn-english" />
            <asp:Button ID="btnChinese" runat="server" Text="语文" OnClick="BtnSubject_Click" CommandArgument="Chinese" CssClass="btn btn-chinese" />
        </div>
        
        <hr />
        
        <!-- 美化后的答案显示区域 -->
        <h3 class="answer-title"><asp:Label ID="lblSubjectTitle" runat="server" Text="请选择科目查看答案" /></h3>
        <div class="answer-content">
            <asp:Literal ID="litAnswerContent" runat="server" />
        </div>
    </form>

    <script runat="server">
        ' 页面加载事件
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
            If Not IsPostBack Then
                ShowAnswer("Math") ' 首次加载默认显示数学答案
            End If
        End Sub

        ' 科目按钮点击事件
        Protected Sub BtnSubject_Click(ByVal sender As Object, ByVal e As EventArgs)
            Dim subject As String = CType(sender, System.Web.UI.WebControls.Button).CommandArgument
            ShowAnswer(subject)
        End Sub

        ' 显示对应科目答案（已修复引号转义）
        Private Sub ShowAnswer(ByVal subject As String)
            Dim subjectName As String = ""
            Dim answerContent As New StringBuilder()

            Select Case subject
                Case "Math"
                    subjectName = "数学作业答案"
                    answerContent.AppendLine("0.58 0.464 1.2 0.3 0.008 1.02 0.0761 0.09 0.1    50%。40%。37.5%。115%。56%   0.3十分之三30% 0.65分之3 60% 0.48 25分之12 48% 0.531 53%，53%   276人  87分")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine()
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")

                Case "English"
                    subjectName = "英语作业答案"
                    answerContent.AppendLine("略")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine()
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")

                Case "Chinese"
                    subjectName = "语文作业答案"
                    answerContent.AppendLine("C 1423")
                    answerContent.AppendLine("略")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
                    answerContent.AppendLine()
                    answerContent.AppendLine("")
                    answerContent.AppendLine("")
            End Select

            lblSubjectTitle.Text = subjectName
            litAnswerContent.Text = answerContent.ToString()
        End Sub
    </script>
</body>
</html>