<%@ Page Title="作业点赞" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>
<%@ Import Namespace="System" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
        /* 点赞页面整体样式 */
        .like-container {
            max-width: 800px;
            margin: 50px auto;
            padding: 0 20px;
            text-align: center;
        }
        .like-title {
            color: #333;
            font-size: 28px;
            margin-bottom: 40px;
        }
        /* 点赞按钮样式 */
        .like-btn {
            background-color: #FF5252;
            color: white;
            border: none;
            border-radius: 50%;
            width: 120px;
            height: 120px;
            font-size: 24px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(255,82,82,0.3);
            margin-bottom: 30px;
        }
        .like-btn:hover {
            transform: scale(1.1);
            box-shadow: 0 6px 20px rgba(255,82,82,0.4);
        }
        .like-btn:active {
            transform: scale(0.95);
        }
        /* 点赞统计样式 */
        .like-stats {
            font-size: 20px;
            color: #666;
            line-height: 1.8;
        }
        .total-likes {
            color: #FF5252;
            font-weight: bold;
            font-size: 24px;
        }
        /* 移除未登录提示样式（无需使用） */
    </style>

    <script type="text/javascript">
        // 页面加载时初始化点赞数据
        window.onload = function() {
            initLikeData();
            updateLikeDisplay();
        };

        // 1. 初始化点赞数据（localStorage持久化，键名：dragonLikeData）
        function initLikeData() {
            const existingData = localStorage.getItem('dragonLikeData');
            if (!existingData) {
                // 初始数据结构：总点赞数 + 各用户点赞记录（兼容原有数据格式）
                const initData = {
                    total: 0,
                    userRecords: {} // 格式：{ "浏览器标识/姓名": 点赞次数 }
                };
                localStorage.setItem('dragonLikeData', JSON.stringify(initData));
            }
        }

        // 2. 点赞核心逻辑（无需登录，直接累积计数）
        function handleLike() {
            // 读取现有点赞数据
            const likeData = JSON.parse(localStorage.getItem('dragonLikeData'));
            
            // 生成浏览器唯一标识（用于区分不同用户，避免同一浏览器重复计数混乱）
            let userKey = localStorage.getItem('dragonLikeUserKey');
            if (!userKey) {
                // 生成随机唯一标识（8位字符串）
                userKey = Math.random().toString(36).substring(2, 10);
                localStorage.setItem('dragonLikeUserKey', userKey);
            }
            
            // 更新当前用户（浏览器）点赞次数
            if (!likeData.userRecords[userKey]) {
                likeData.userRecords[userKey] = 1;
            } else {
                likeData.userRecords[userKey]++;
            }
            
            // 更新总点赞数
            likeData.total++;
            
            // 保存回localStorage
            localStorage.setItem('dragonLikeData', JSON.stringify(likeData));
            
            // 更新页面显示
            updateLikeDisplay();
            
            // 点赞动画反馈
            const likeBtn = document.getElementById('likeBtn');
            likeBtn.innerHTML = '<i>❤️</i> 已点赞';
            setTimeout(() => {
                likeBtn.innerHTML = '<i>❤️</i> 点赞';
            }, 800);
        }

        // 3. 更新点赞统计显示（仅显示总点赞数，无需个人次数）
        function updateLikeDisplay() {
            const likeData = JSON.parse(localStorage.getItem('dragonLikeData'));
            // 显示总点赞数
            document.getElementById('totalLikes').innerText = likeData.total;
        }
    </script>
</asp:Content>

<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent"> 
    <div class="like-container">
        <h2 class="like-title">作业点赞墙</h2>
        
        <!-- 点赞按钮（默认启用，无需登录） -->
        <button id="likeBtn" class="like-btn" onclick="handleLike()">
            <i>❤️</i> 点赞
        </button>
        
        <!-- 点赞统计（仅保留总点赞数） -->
        <div class="like-stats">
            <p>总点赞数：<span id="totalLikes" class="total-likes">0</span></p>
        </div>
        
        <!-- 移除未登录提示模块 -->
    </div>
</asp:Content>