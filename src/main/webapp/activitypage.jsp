<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.DataSource" %>
<!DOCTYPE html>
<html>
<head>
<title>学生活动详情页</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/js/bootstrap.bundle.min.js"></script>
<style>
    .btn-group{
    	width:100%;
    }
    .detail-title {
        text-align: center;
        font-size: 20px;
        font-weight: bold;
        margin: 20px 0;
        padding-bottom: 10px;
        border-bottom: 1px solid #ccc;
    }
    .publish-time {
        text-align: center;
        color: #666;
        font-size: 14px;
        margin-bottom: 20px;
    }
    .detail-content {
        line-height: 1.8;
        font-size: 16px;
        margin: 0 auto;
        width: 80%;
        margin-bottom: 20px;
    }
    .detail-img {
        display: block;
        max-width: 80%;
        margin: 0 auto;
    }
    .footer {
        background-color: #4bb3d1;
        color: white;
        text-align: center;
        padding: 10px;
        margin-top: 20px;
    }
</style>
</head>
<body>

<jsp:include page="header.html" flush="true"></jsp:include>
<div class="btn-group">
    <button type="button" class="btn btn-primary">首页</button>
    <button type="button" class="btn btn-primary">专业介绍</button>
    <button type="button" class="btn btn-primary">师资队伍</button>
    <button type="button" class="btn btn-primary">教学科研</button>
    <button type="button" class="btn btn-primary">学生工作</button>
</div>

<div class="container">
    <%
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String activityId = request.getParameter("id");
        
        try {
            Context ctx = new InitialContext();
            DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
            conn = ds.getConnection();

            // 适配学生活动表字段（create_time为活动发布时间）
            String sql = "SELECT title, create_time, content FROM activity WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, Integer.parseInt(activityId));
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String title = rs.getString("title");
                String publishTime = rs.getString("create_time");
                String content = rs.getString("content");
                
    %>
                <div class="detail-title">
                    <%= title %>
                </div>
                <div class="publish-time">
                    发布时间：<%= publishTime %>
                </div>
                <div class="detail-content">
                    <%= content %>
                </div>
                
    <%
            } else {
                out.print("<div style='text-align:center; margin-top:30px;'>未找到该学生活动</div>");
            }
        } catch (Exception e) {
            out.print("学生活动详情加载失败，请稍后重试");
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
    %>
</div>

<jsp:include page="foot.html" flush="true"></jsp:include>
</body>
</html>