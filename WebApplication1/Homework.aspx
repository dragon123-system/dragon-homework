<%@ Page Title="今日作业" Language="vb" AutoEventWireup="false" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="UTF-8" />
    <title>今日作业 - Dragon作业平台</title>
    <style type="text/css">
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", "Arial", sans-serif;
        }
        body {
            background-color: #f5f7fa;
            padding: 50px 0;
        }
        .container {
            width: 80%;
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 2px 15px rgba(0,0,0,0.08);
            padding: 40px;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }
        .header h1 {
            color: #2d3748;
            font-size: 28px;
            margin-bottom: 10px;
        }
        .date-tag {
            display: inline-block;
            background-color: #e8f4f8; /* 浅蓝色背景 */
            color: #165DFF; /* 深蓝色文字 */
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 14px;
            border: 1px solid #d1e7fe; /* 浅蓝色边框 */
        }
        .homework-list {
            list-style: none;
        }
        .homework-item {
            padding: 18px 20px;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            align-items: flex-start;
        }
        .homework-item:last-child {
            border-bottom: none;
        }
        .item-icon {
            width: 24px;
            height: 24px;
            background-color: #f8f9fa;
            color: #2d3748;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 12px;
            margin-right: 15px;
            flex-shrink: 0;
            border: 1px solid #dee2e6;
        }
        .item-content h3 {
            color: #2d3748;
            font-size: 18px;
            margin-bottom: 8px;
        }
        .item-content p {
            color: #718096;
            font-size: 14px;
            line-height: 1.6;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h1>今日作业清单</h1>
                <%-- 蓝色日期标签（自动获取服务器当前日期） --%>
                <span class="date-tag"><%= DateTime.Now.ToString("yyyy年MM月dd日") %> · <%= DateTime.Now.DayOfWeek.ToString() %></span>
            </div>

            <%-- 作业列表（删除科学作业，保留3门学科） --%>
            <ul class="homework-list">
                <li class="homework-item">
                    <div class="item-icon">1</div>
                    <div class="item-content">
                        <h3>数学作业</h3>
                        <p>课堂作业后两面
</p>
                    </div>
                </li>
                <li class="homework-item">
                    <div class="item-icon">2</div>
                    <div class="item-content">
                        <h3>语文作业</h3>
                        <p>课堂作业文言文二则加试卷订正</p>
                    </div>
                </li>
                <li class="homework-item">
                    <div class="item-icon">3</div>
                    <div class="item-content">
                        <h3>英语作业</h3>
                        <p>抄写黑犀牛加翻译订正听写</p>
                    </div>
                </li>
            </ul>
        </div>
    </form>
</body>
</html>