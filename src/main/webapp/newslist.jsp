<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.DataSource" %>
<!DOCTYPE html>
<html>
<head>
<title>新闻列表页</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/js/bootstrap.bundle.min.js"></script>
<style>
    .btn-group{
    	width:100%;
    }
    .list-title {
        text-align: center;
        font-size: 20px;
        font-weight: bold;
        margin: 20px 0;
        padding-bottom: 10px;
        border-bottom: 1px solid #ccc;
    }
    .news-list {
        width: 80%;
        margin: 0 auto;
        list-style: none;
        padding: 0;
    }
    .news-list li {
        padding: 10px 0;
        border-bottom: 1px dashed #eee;
        display: flex;
        justify-content: space-between;
    }
    .news-list a {
        color: #333;
        text-decoration: none;
    }
    .news-list a:hover {
        color: #4bb3d1;
        text-decoration: underline;
    }
    .page-nav {
        text-align: center;
        margin: 20px 0;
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

<div class="list-title">新闻列表</div>
<ul class="news-list">
    <%
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        // 分页逻辑（每页显示10条）
        int pageNum = 1;
        if (request.getParameter("page") != null) {
            pageNum = Integer.parseInt(request.getParameter("page"));
        }
        int pageSize = 10;
        int startIndex = (pageNum - 1) * pageSize;

        try {
            Context ctx = new InitialContext();
            DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
            conn = ds.getConnection();

            // 查询分页数据
            String sql = "SELECT id, title, publish_time FROM news ORDER BY publish_time DESC LIMIT ?, ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, startIndex);
            pstmt.setInt(2, pageSize);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String time = rs.getString("publish_time");
    %>
                <li>
                    <a href="newspage.jsp?id=<%=id%>"><%=title%></a>
                    <span style="color:#666; font-size:14px;"><%=time%></span>
                </li>
    <%
            }
        } catch (Exception e) {
            out.print("列表加载失败");
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
    %>
</ul>

<!-- 分页导航 -->
<div class="page-nav">
    <% if (pageNum > 1) { %>
        <a href="newslist.jsp?page=<%=pageNum-1%>" class="btn btn-sm btn-primary">上一页</a>
    <% } %>
    <span style="margin:0 10px;">第<%=pageNum%>页</span>
    <a href="newslist.jsp?page=<%=pageNum+1%>" class="btn btn-sm btn-primary">下一页</a>
</div>

<jsp:include page="foot.html" flush="true"></jsp:include>
</body>
</html>