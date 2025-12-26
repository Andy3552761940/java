<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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
            <a href="news_management.html" target="contentFrame">新闻管理</a>
            <a href="announcement_management.html" target="contentFrame">公告管理</a>
            <a href="#">学生活动管理</a>
        </div>
        
   
        <div class="admin-content">
            <iframe name="contentFrame" src="news_management.html" frameborder="0" width="100%" height="100%"></iframe>
        </div>
    </div>

</body>
</html>