<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8" import = "java.sql.*"%>
    <%@page import="java.util.*"%>
<%@page import="javax.sql.*"%>
<%@page import="javax.naming.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>登录验证</title>
</head>
<body>
<%
	try {
		javax.naming.Context ctx=new InitialContext();//获取上下文对象		 		
		//在JNDI中查找指定名字的数据源
		DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
		Connection conn = ds.getConnection();  //通过数据源获取一个池连接

		// 检查数据库表中是否有该用户的注册信息
		String sql="select * from users where username= ? and password= ?";  //注意这条语句的写法，等号后有空格，？外面没有单引号
		PreparedStatement ps=conn.prepareStatement(sql);
		String name=request.getParameter("username");
		String psw=request.getParameter("password");
		ps.setString(1,name);
		ps.setString(2,psw);
		ResultSet rs=ps.executeQuery();     //这里不需要参数
		if(rs.next()){
			String role = "editor";
			if (name != null) {
				String lowerName = name.toLowerCase();
				if ("administrator".equalsIgnoreCase(name) || lowerName.startsWith("admin")) {
					role = "admin";
				}
			}
			session.setAttribute("loginUser", name);
			session.setAttribute("userRole", role);
			response.sendRedirect("news_management.jsp");
		}else{
			out.print("<script> alert('您没有注册！');window.location='loginForm.html';</script>");
			//response.sendRedirect("loginForm.html");
		}
		ps.close();
		conn.close();
	} catch (Exception e) {
		e.printStackTrace();
		out.print("登录检测失败！");
	}
%>

</body>
</html>
