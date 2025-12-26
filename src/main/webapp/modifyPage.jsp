<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*,java.time.*"%>
    <%@page import="java.util.*"%>
<%@page import="javax.sql.*"%>
<%@page import="javax.naming.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	try {
		
		javax.naming.Context ctx=new InitialContext();//获取上下文对象		 		
		//在JNDI中查找指定名字的数据源
		DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
		Connection conn = ds.getConnection();  //通过数据源获取一个池连接
		// 找到要修改的那条记录并显示出来
		int id=Integer.parseInt(request.getParameter("id"));
		LocalDateTime now = LocalDateTime.now();
		String sql="select * from news where id= ? "; 
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setInt(1,id);
		ResultSet rs=ps.executeQuery(); 
		rs.next();
		
%>

<form action="modifyItem.jsp"  method="post" >
	标题：<textarea name="username" ></textarea>
	<br/><br/>
	内容：&nbsp;&nbsp;&nbsp;<textarea name="password" ></textarea>
	<br/><br/>
	发布者：<input type="text" name="telephone" /><br/><br/>
	<input type="hidden" name="id" value="<%= id%>"/>
	<input type="hidden" name="publish_time" value="<%= now%>"/>
	<input type="submit" value="修改"/> <input type="reset" value="重置"/>
</form>

<%
		ps.close();
		conn.close();
	} catch (Exception e) {
		e.printStackTrace();
		out.print("加载信息失败！");
	}
%>


</body>
</html>