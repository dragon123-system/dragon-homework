<%@ Page Title="Dragon作业" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="false"
    CodeBehind="Default.aspx.vb" Inherits="WebApplication1._Default" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
        /* 姓名验证面板样式 */
        .name-auth-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100vw;
            height: 100vh;
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 10000;
            margin: 0;
            padding: 0;
            font-family: "Microsoft YaHei", Arial, sans-serif;
        }
        .name-auth-box {
            background: white;
            padding: 50px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 25px rgba(0,0,0,0.2);
            width: 380px;
            text-align: center;
        }
        .name-input {
            width: 100%;
            padding: 14px;
            margin: 20px 0;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            font-size: 16px;
            box-sizing: border-box;
        }
        .name-login-btn {
            width: 100%;
            padding: 14px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .name-login-btn:hover {
            background-color: #388E3C;
        }
        .name-error-tip {
            color: #F44336;
            margin-top: 15px;
            font-size: 14px;
            height: 18px;
        }

        /* 密码验证面板样式 */
        .auth-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100vw;
            height: 100vh;
            background-color: #f8f9fa;
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            margin: 0;
            padding: 0;
            font-family: "Microsoft YaHei", Arial, sans-serif;
        }
        .auth-box {
            background: white;
            padding: 50px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
            width: 380px;
            text-align: center;
        }
        .pwd-input {
            width: 100%;
            padding: 14px;
            margin: 20px 0;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            font-size: 16px;
            box-sizing: border-box;
        }
        .login-btn {
            width: 100%;
            padding: 14px;
            background-color: #2196F3;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .login-btn:hover {
            background-color: #1976D2;
        }
        .error-tip {
            color: #F44336;
            margin-top: 15px;
            font-size: 14px;
            height: 18px;
        }
    </style>

    <script type="text/javascript">
        // 授权姓名列表
        const authorizedNames = [
            "贺智彬", "彭睿博", "吕翌晨", "周翊天", "许康宥", "谈芯铭", "孙谢天", "谢艾禾", "夏宇轩", "彭章钊",
            "胡胤轩", "王皓轩", "柳卓宸", "韩宁致", "张嘉宸", "程樱冲", "杨子煦", "徐楚飞", "朱子墨", "胡鸿艺",
            "黄俊喆", "黄俊翔", "李奕东", "刘芷霖", "左梓妍", "张馨瑶", "李雨桐", "鲁梓妍", "吴乔羽", "汪静姝",
            "孙莫涵", "娄芊翊", "杨安然", "江雨婷", "余芷诺", "汤思颖", "陈卓玥", "刘思琦", "汪萌萌", "李玥亭",
            "陈虹颖", "杨文玥", "梁资玄", "张学森", "陈乐杉", "何禹龙", "胡筱珺", "吕春雪", "刘芷琪", "邵熙媛",
            "李睿熙", "张晟"
        ];

        // 1. 姓名验证函数（已删除下载相关代码）
        function checkName() {
            var inputName = document.getElementById('<%= txtName.ClientID %>').value.trim();
            var nameErrorMsg = document.getElementById('<%= lblNameError.ClientID %>');
            var nameAuthPanel = document.getElementById('<%= pnlNameAuth.ClientID %>');
            var pwdAuthPanel = document.getElementById('<%= pnlAuth.ClientID %>');

            if (!inputName) {
                nameErrorMsg.innerText = '请输入你的姓名';
                return;
            }

            if (authorizedNames.includes(inputName)) {
                nameAuthPanel.style.display = 'none';
                pwdAuthPanel.style.display = 'flex';
                nameErrorMsg.innerText = '';

                // 已删除：downloadLoginLog(inputName); （自动下载TXT功能）
            } else {
                nameErrorMsg.innerText = '姓名未授权，无法访问';
                document.getElementById('<%= txtName.ClientID %>').value = '';
            }
        }

        // 2. 密码验证函数（保持不变）
        function checkPassword() {
            var inputPwd = document.getElementById('<%= txtPassword.ClientID %>').value.trim();
            var errorMsg = document.getElementById('<%= lblError.ClientID %>');
            var authPanel = document.getElementById('<%= pnlAuth.ClientID %>');
            var contentPanel = document.getElementById('<%= pnlContent.ClientID %>');

            if (inputPwd === '618618') {
                authPanel.style.display = 'none';
                contentPanel.style.display = 'block';
                errorMsg.innerText = '';
            } else {
                errorMsg.innerText = '密码错误！请输入正确密码';
                document.getElementById('<%= txtPassword.ClientID %>').value = '';
            }
        }

        // 3. 回车键触发验证（保持不变）
        function handleNameEnterKey(event) {
            if (event.keyCode === 13) checkName();
        }
        function handleEnterKey(event) {
            if (event.keyCode === 13) checkPassword();
        }
    </script>
</asp:Content>

<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <%-- 1. 姓名验证面板 --%>
    <asp:Panel ID="pnlNameAuth" runat="server" CssClass="name-auth-overlay">
        <div class="name-auth-box">
            <h2 style="margin: 0 0 30px 0; color: #333;">请输入你的姓名</h2>
            <asp:TextBox ID="txtName" runat="server" CssClass="name-input" 
                Placeholder="请输入姓名"
                onkeydown="handleNameEnterKey(event)"></asp:TextBox>
            <br />
            <asp:Button ID="btnNameLogin" runat="server" Text="验证姓名" CssClass="name-login-btn" 
                OnClientClick="checkName(); return false;" />
            <br />
            <asp:Label ID="lblNameError" runat="server" CssClass="name-error-tip"></asp:Label>
        </div>
    </asp:Panel>

    <%-- 2. 密码验证面板 --%>
    <asp:Panel ID="pnlAuth" runat="server" CssClass="auth-overlay" Style="display: none;">
        <div class="auth-box">
            <h2 style="margin: 0 0 30px 0; color: #333;">请输入访问密码</h2>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="pwd-input" 
                TextMode="Password" Placeholder="请输入密码"
                onkeydown="handleEnterKey(event)"></asp:TextBox>
            <br />
            <asp:Button ID="btnLogin" runat="server" Text="登录访问" CssClass="login-btn" 
                OnClientClick="checkPassword(); return false;" />
            <br />
            <asp:Label ID="lblError" runat="server" CssClass="error-tip"></asp:Label>
        </div>
    </asp:Panel>

    <%-- 3. 网站内容 --%>
    <asp:Panel ID="pnlContent" runat="server" Style="display: none;">
        <h2>欢迎进入Dragon作业！</h2>
        <p>Welcome to Dragon's website！</p>
        <p>何禹dragon祝618的家人们天天开心！</p>
    </asp:Panel>
</asp:Content>