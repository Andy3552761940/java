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

		// 找到要更新的那条记录并进行更新
		String sql="update news set title= ?,content= ?,publish_time= ?,publisher=? where id= ? ";  //注意这条语句的写法，等号后有空格，？外面没有单引号
		PreparedStatement ps=conn.prepareStatement(sql);
		String name=request.getParameter("username");
		String psw=request.getParameter("password");
		String tele=request.getParameter("telephone");
		int id=Integer.parseInt(request.getParameter("id"));
		String tm=request.getParameter("publish_time");
		ps.setString(1,name);
		ps.setString(2,psw);
		ps.setString(4,tele);
		ps.setInt(5,id);
		ps.setString(3,tm);
		int row=ps.executeUpdate();   //这里不需要参数
		if(row>0){
			out.print("<script>alert('用户资料已更新！');window.location='news_management.jsp';</script>");
			//response.sendRedirect("userManagement.jsp");
		}
		ps.close();
		conn.close();
	} catch (Exception e) {
		e.printStackTrace();
		out.print("用户资料更新失败！");
	}
%>
</body>
</html>