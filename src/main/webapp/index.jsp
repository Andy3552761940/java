<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %> 
 <%@page import="java.util.*"%>
<%@page import="javax.sql.*"%>
<%@page import="javax.naming.*"%><!-- 新增：导入数据库相关包 -->
<!DOCTYPE html>
<html>
<head>
<title>Insert title here</title>
<meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="manifest" href="manifest.json">
  <meta name="theme-color" content="#4bb3d1">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.1.1/js/bootstrap.bundle.min.js"></script>
  <link rel="stylesheet" href="style.css">
<style>
    .carousel-item img {
      height: 350px; 
      object-fit: cover; 
      object-position: center; 
    }
    .btn-group{
    	width:100%;
    }
    .three-columns {
    display: flex;
    gap: 20px;
    margin-top: 20px;
}

.column {
    flex: 1;
    background-color: #e8f4f8;
    padding: 15px;
    border-radius: 5px;
}

.column h3 {
    background-color: #4bb3d1;
    color: white;
    padding: 8px;
    margin-bottom: 10px;
    display: flex; /* 新增：让标题和更多按钮同行 */
    justify-content: space-between; /* 新增：标题左，更多右 */
    align-items: center; /* 新增：垂直居中 */
}

/* 新增：标题超出省略样式（适配column宽度） */
.item-title {
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
    width: 90%; /* 适配column的宽度，避免超出 */
    display: inline-block;
}

/* 新增：更多按钮样式（适配原有h3背景） */
.more-link {
    color: white;
    font-size: 14px;
    text-decoration: none;
    font-weight: normal;
}
.more-link:hover {
    color: #f0f8ff;
    text-decoration: underline;
}

.column ul {
    list-style-position: inside;
    padding-left: 10px;
}

.column li {
    margin: 5px 0;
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
    <a href="index.jsp" class="btn btn-primary">首页</a>
    <a href="smart_platform.jsp" class="btn btn-primary">智能平台</a>
    <a href="#" class="btn btn-primary">专业介绍</a>
    <a href="#" class="btn btn-primary">师资队伍</a>
    <a href="#" class="btn btn-primary">教学科研</a>
    <a href="#" class="btn btn-primary">学生工作</a>
  </div>


<div id="demo" class="carousel slide" data-bs-ride="carousel" data-bs-interval="1000"  data-bs-pause="false"
     data-bs-wrap="true">

   <!-- 指示符 -->
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#demo" data-bs-slide-to="0" class="active"></button>
    <button type="button" data-bs-target="#demo" data-bs-slide-to="1"></button>
    <button type="button" data-bs-target="#demo" data-bs-slide-to="2"></button>
    
  </div>
  
  <!-- 轮播图片 -->
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="source/img1.jpg" class="d-block" style="width:100%">
    </div>
    <div class="carousel-item">
      <img src="source/img2.jpg" class="d-block" style="width:100%">
    </div>
    <div class="carousel-item">
      <img src="source/img3.jpg" class="d-block" style="width:100%">
    </div>
  </div>
  
  <!-- 左右切换按钮 -->
  <button class="carousel-control-prev" type="button" data-bs-target="#demo" data-bs-slide="prev">
    <span class="carousel-control-prev-icon"></span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#demo" data-bs-slide="next">
    <span class="carousel-control-next-icon"></span>
  </button>
</div>

<div class="three-columns">
    <!-- 新闻列表模块（动态读取数据库） -->
    <div class="column">
        <h3>新闻列表 
            <a href="newslist.jsp" class="more-link">>>更多</a> <!-- 新增：更多按钮 -->
        </h3>
        <ul>
            <%
                // 数据库连接公共变量
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                try {
                	javax.naming.Context ctx=new InitialContext();//获取上下文对象		 		
            		//在JNDI中查找指定名字的数据源
            		DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
            		conn = ds.getConnection();  //通过数据源获取一个池连接

                    // 3. 查询新闻表，取最新8条（按发布时间倒序）
                    String sql = "SELECT id, title FROM news ORDER BY publish_time DESC LIMIT 8";
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();

                    // 4. 遍历生成动态列表
                    while(rs.next()) {
                        int newsId = rs.getInt("id");
                        String newsTitle = rs.getString("title");
            %>
                <li>
                    <a href="newspage.jsp?id=<%=newsId%>" class="item-title" data-track-category="news">
                        <%=newsTitle%>
                    </a>
                </li>
            <%
                    }
                } catch (Exception e) {
                    out.print("新闻加载失败，请检查数据库连接");
                    e.printStackTrace();
                } finally {
                    // 关闭数据库资源
                    if(rs != null) rs.close();
                    if(pstmt != null) pstmt.close();
                    if(conn != null) conn.close();
                }
            %>
        </ul>
    </div>
    
    <!-- 公告列表模块（动态读取数据库） -->
    <div class="column">
        <h3>公告列表 
            <a href="noticelist.jsp" class="more-link">>>更多</a> <!-- 新增：更多按钮 -->
        </h3>
        <ul>
            <%
                try {
                    // 重新连接数据库（复用变量）
                   javax.naming.Context ctx=new InitialContext();//获取上下文对象		 		
            		//在JNDI中查找指定名字的数据源
            		DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
            		conn = ds.getConnection();  //通过数据源获取一个池连接

                    // 查询公告表，取最新8条
                    String sql = "SELECT id, title FROM notice ORDER BY create_time DESC LIMIT 8";
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();

                    while(rs.next()) {
                        int noticeId = rs.getInt("id");
                        String noticeTitle = rs.getString("title");
            %>
                <li>
                    <a href="noticepage.jsp?id=<%=noticeId%>" class="item-title" data-track-category="notice">
                        <%=noticeTitle%>
                    </a>
                </li>
            <%
                    }
                } catch (Exception e) {
                    out.print("公告加载失败，请检查数据库连接");
                    e.printStackTrace();
                } finally {
                    if(rs != null) rs.close();
                    if(pstmt != null) pstmt.close();
                    if(conn != null) conn.close();
                }
            %>
        </ul>
    </div>
    
    <!-- 学生活动模块（动态读取数据库） -->
    <div class="column">
        <h3>学生活动 
            <a href="activitylist.jsp" class="more-link">>>更多</a> <!-- 新增：更多按钮 -->
        </h3>
        <ul>
            <%
                try {
                    // 重新连接数据库（复用变量）
                   javax.naming.Context ctx=new InitialContext();//获取上下文对象		 		
            		//在JNDI中查找指定名字的数据源
            		DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
            		conn = ds.getConnection();  //通过数据源获取一个池连接

                    // 查询学生活动表，取最新8条
                    String sql = "SELECT id, title FROM activity ORDER BY create_time DESC LIMIT 8";
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();

                    while(rs.next()) {
                        int activityId = rs.getInt("id");
                        String activityTitle = rs.getString("title");
            %>
                <li>
                    <a href="activitypage.jsp?id=<%=activityId%>" class="item-title" data-track-category="activity">
                        <%=activityTitle%>
                    </a>
                </li>
            <%
                    }
                } catch (Exception e) {
                    out.print("学生活动加载失败，请检查数据库连接");
                    e.printStackTrace();
                } finally {
                    if(rs != null) rs.close();
                    if(pstmt != null) pstmt.close();
                    if(conn != null) conn.close();
                }
            %>
        </ul>
    </div>
</div>

<jsp:include page="foot.html" flush="true"></jsp:include>
<script src="source/pwa.js"></script>
<script src="source/insights.js"></script>
</body>
</html>
