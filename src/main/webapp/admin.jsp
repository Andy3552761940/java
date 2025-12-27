<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("userRole");
    if (role == null) {
        role = "guest";
    }
    boolean isAdmin = "admin".equals(role) || "super_admin".equals(role);
%>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>后台管理系统</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="admin-container">

        <div class="admin-sidebar">
            <h3>管理菜单</h3>
            <p class="role-badge">当前角色：<%= role %></p>
            <a href="news_management.html" target="contentFrame">新闻管理</a>
            <a href="announcement_management.html" target="contentFrame">公告管理</a>
            <a href="#" class="<%= isAdmin ? "" : "is-disabled" %>" <%= isAdmin ? "" : "aria-disabled=\"true\"" %>>学生活动管理</a>
            <a href="permission_center.jsp" target="contentFrame" class="<%= isAdmin ? "" : "is-disabled" %>" <%= isAdmin ? "" : "aria-disabled=\"true\"" %>>权限中心</a>
            <a href="analytics_dashboard.jsp" target="contentFrame">数据分析</a>
            <a href="api_center.jsp" target="contentFrame" class="<%= isAdmin ? "" : "is-disabled" %>" <%= isAdmin ? "" : "aria-disabled=\"true\"" %>>开放 API</a>
            <a href="support_center.jsp" target="contentFrame">客服工单</a>
        </div>
        
   
        <div class="admin-content">
            <iframe name="contentFrame" src="news_management.html" frameborder="0" width="100%" height="100%"></iframe>
        </div>
    </div>

</body>
</html>
