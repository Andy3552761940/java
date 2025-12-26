<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*" %>
<html>
<head>
    <title>发布结果</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="content">
        <%
            
            request.setCharacterEncoding("UTF-8");
            String title = request.getParameter("title");
            String content = request.getParameter("content");
            String publisher = request.getParameter("publisher");
            String url = "jdbc:mysql://localhost:3306/bio_news?useUnicode=true&characterEncoding=utf8";
            String username = "root"; 
            String password = "xyz20050113";  
            
            Connection conn = null;
            Statement stmt = null;
            String result = "";
            
            try {
              
                Class.forName("com.mysql.jdbc.Driver");
                conn = DriverManager.getConnection(url, username, password);
                stmt = conn.createStatement();
                String sql = "INSERT INTO news (title, content, publisher) " +
                             "VALUES ('" + title + "', '" + content + "', '" + publisher + "')";
           
                int rows = stmt.executeUpdate(sql);
                
                if (rows > 0) {
                    result = "新闻发布成功！";
                } else {
                    result = "新闻发布失败！";
                }
            } catch (ClassNotFoundException e) {
                result = "数据库驱动未找到：" + e.getMessage();
                e.printStackTrace();
            } catch (SQLException e) {
                result = "数据库操作错误：" + e.getMessage();
                e.printStackTrace();
            } finally {
                try {
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
        
        <h3><%= result %></h3>
        <p><a href="news_management.html">返回新闻管理列表</a></p>
        <p><a href="news_publish.jsp">继续发布新闻</a></p>
    </div>
</body>
</html>