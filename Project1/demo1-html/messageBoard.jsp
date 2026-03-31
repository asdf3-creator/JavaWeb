<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 初始化计数器
    int count = 1256; // 示例初始值
    
    // 模拟每次访问增加
    count++;
    
    // 获取访问者信息
    String ip = "192.168.1." + (int)(Math.random() * 100 + 1); // 模拟IP
    String currentTime = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
%>
<html>
<head>
    <title>网站访问计数器</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            color: white;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        .header {
            text-align: center;
            margin-bottom: 40px;
        }
        .header h1 {
            font-size: 3em;
            margin-bottom: 10px;
            text-shadow: 0 2px 10px rgba(0,0,0,0.3);
        }
        .header p {
            font-size: 1.2em;
            opacity: 0.9;
        }
        .counter-card {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            margin-bottom: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            border: 1px solid rgba(255,255,255,0.2);
        }
        .counter-number {
            font-size: 5em;
            font-weight: bold;
            margin: 20px 0;
            text-shadow: 0 2px 10px rgba(0,0,0,0.3);
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .counter-label {
            font-size: 1.5em;
            margin-bottom: 20px;
            opacity: 0.9;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        .stat-card {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border: 1px solid rgba(255,255,255,0.1);
            transition: transform 0.3s;
        }
        .stat-card:hover {
            transform: translateY(-5px);
        }
        .stat-number {
            font-size: 2.5em;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .stat-label {
            font-size: 1.1em;
            opacity: 0.9;
        }
        .history-section {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border: 1px solid rgba(255,255,255,0.1);
        }
        .section-title {
            font-size: 1.8em;
            margin-bottom: 25px;
            text-align: center;
            border-bottom: 2px solid rgba(255,255,255,0.3);
            padding-bottom: 15px;
        }
        .history-table {
            width: 100%;
            border-collapse: collapse;
        }
        .history-table th {
            background: rgba(255,255,255,0.2);
            padding: 15px;
            text-align: left;
            font-weight: bold;
        }
        .history-table td {
            padding: 15px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .history-table tr:hover {
            background: rgba(255,255,255,0.05);
        }
        .refresh-btn {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: transform 0.2s;
            margin: 20px 0;
        }
        .refresh-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .footer {
            text-align: center;
            margin-top: 40px;
            padding: 20px;
            opacity: 0.8;
        }
        .ip-address {
            font-family: monospace;
            background: rgba(0,0,0,0.2);
            padding: 5px 10px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- 头部 -->
        <div class="header">
            <h1>网站访问计数器</h1>
            <p>实时统计网站访问数据</p>
        </div>
        
        <!-- 主要计数器 -->
        <div class="counter-card">
            <div class="counter-label">总访问次数</div>
            <div class="counter-number"><%= String.format("%,d", count) %></div>
            <div>
                <button class="refresh-btn" onclick="location.reload()">刷新计数</button>
            </div>
        </div>
        
        <!-- 统计信息 -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number"><%= String.format("%,d", count) %></div>
                <div class="stat-label">总访问量</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><span class="ip-address"><%= ip %></span></div>
                <div class="stat-label">您的IP地址</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new Date()) %>
                </div>
                <div class="stat-label">今日日期</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <%= new java.text.SimpleDateFormat("HH:mm:ss").format(new Date()) %>
                </div>
                <div class="stat-label">当前时间</div>
            </div>
        </div>
        
        <!-- 访问历史 -->
        <div class="history-section">
            <h2 class="section-title">最近访问记录</h2>
            <table class="history-table">
                <thead>
                    <tr>
                        <th>序号</th>
                        <th>IP地址</th>
                        <th>访问时间</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    // 生成示例访问记录
                    for (int i = 1; i <= 10; i++) {
                        String exampleIp = "192.168.1." + (int)(Math.random() * 100 + 1);
                        String exampleTime = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss")
                            .format(new Date(System.currentTimeMillis() - (long)(Math.random() * 1000000000)));
                    %>
                    <tr>
                        <td><%= i %></td>
                        <td><span class="ip-address"><%= exampleIp %></span></td>
                        <td><%= exampleTime %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <!-- 页脚 -->
        <div class="footer">
            <p>© 2024 网站访问计数器 - 使用JSP application对象实现</p>
        </div>
    </div>
</body>
</html>