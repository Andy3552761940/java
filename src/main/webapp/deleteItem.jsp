<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import = "java.sql.*"%>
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
		int id=Integer.parseInt(request.getParameter("id"));
		String sql="delete from news where id= ? ";  //注意这条语句的写法，等号后有空格，？外面没有单引号
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setInt(1,id);
		int row=ps.executeUpdate();   //这里不需要参数
		if(row>0){
			out.print("<script>alert('该用户已删除！');window.location='news_management.jsp';</script>");
			//response.sendRedirect("userManagement.jsp");
		}
		ps.close();
		conn.close();
	} catch (Exception e) {
		e.printStackTrace();
		out.print("删除记录失败！");
	}

		
	%>
</body>
</html>