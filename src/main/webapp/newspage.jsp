<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.DataSource" %>
<!DOCTYPE html>
<html>
<head>
<title>新闻详情页</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/js/bootstrap.bundle.min.js"></script>
<style>
    /* 复用首页导航栏样式 */
    .btn-group{
    	width:100%;
    }
    /* 详情页标题样式（匹配示例图） */
    .detail-title {
        text-align: center;
        font-size: 20px;
        font-weight: bold;
        margin: 20px 0;
        padding-bottom: 10px;
        border-bottom: 1px solid #ccc;
    }
    /* 发布时间样式 */
    .publish-time {
        text-align: center;
        color: #666;
        font-size: 14px;
        margin-bottom: 20px;
    }
    /* 详情内容样式 */
    .detail-content {
        line-height: 1.8;
        font-size: 16px;
        margin: 0 auto;
        width: 80%;
        margin-bottom: 20px;
    }
    /* 详情图片样式 */
    .detail-img {
        display: block;
        max-width: 80%;
        margin: 0 auto;
    }
    /* 页脚样式（复用首页） */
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

<!-- 复用首页的header -->
<jsp:include page="header.html" flush="true"></jsp:include>

<!-- 复用首页的导航栏 -->
<div class="btn-group">
    <button type="button" class="btn btn-primary">首页</button>
    <button type="button" class="btn btn-primary">专业介绍</button>
    <button type="button" class="btn btn-primary">师资队伍</button>
    <button type="button" class="btn btn-primary">教学科研</button>
    <button type="button" class="btn btn-primary">学生工作</button>
</div>

<!-- 详情页主体内容（匹配示例图布局） -->
<div class="container">
    <%
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        // 获取首页传递的新闻ID
        String newsId = request.getParameter("id");
        
        try {
            // 复用JNDI数据源连接
            Context ctx = new InitialContext();
            DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
            conn = ds.getConnection();

            // 查询对应ID的新闻详情（假设表包含title/publish_time/content/img_url字段）
            String sql = "SELECT title, publish_time, content FROM news WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, Integer.parseInt(newsId));
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String title = rs.getString("title");
                String publishTime = rs.getString("publish_time");
                String content = rs.getString("content");
                 // 假设表中存储了图片路径（如source/news_img1.jpg）
    %>
                <!-- 新闻标题 -->
                <div class="detail-title">
                    <%= title %>
                </div>
                <!-- 发布时间 -->
                <div class="publish-time">
                    发布时间：<%= publishTime %>
                </div>
                <!-- 新闻内容 -->
                <div class="detail-content">
                    <%= content %>
                </div>
                <!-- 新闻图片（如果有） -->
                
    <%
            } else {
                out.print("<div style='text-align:center; margin-top:30px;'>未找到该新闻</div>");
            }
        } catch (Exception e) {
            out.print("新闻详情加载失败，请稍后重试");
            e.printStackTrace();
        } finally {
            // 关闭资源
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
    %>
</div>

<!-- 复用首页的foot -->
<jsp:include page="foot.html" flush="true"></jsp:include>
</body>
</html>