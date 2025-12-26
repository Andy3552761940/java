<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import = "java.sql.*"%>
    <%@page import="java.util.*"%>
<%@page import="javax.sql.*"%>
<%@page import="javax.naming.*"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>新闻管理</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div id="header"></div>
    <h2>>>新闻管理列表</h2>
    <button class="add-news-btn" onclick="window.location.href='news_publish.jsp'">增加一条新闻</button>
    <table>
        <tr>
            <th>编号</th>
            <th>新闻标题</th>
            <th>内容</th>
            <th>时间</th>
            <th>发布者</th>
            <th>
            操作
            </th>
        </tr>
        <%
	try {
		javax.naming.Context ctx=new InitialContext();//获取上下文对象		 		
		//在JNDI中查找指定名字的数据源
		DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/DBPool");
		Connection conn = ds.getConnection();  //通过数据源获取一个池连接
		int pagesize=5;         //定义每一页显示的记录条数
		int pageid=1;           //定义当前的页码
		int recordcount=0;      //定义记录总数
 		int pagecount=0;
		// 从users数据表中读取用户数据
		String sql="select * from news";
		Statement st=conn.createStatement();
		ResultSet rs=st.executeQuery(sql);
		if(rs!=null)
		{
			while(rs.next())
			{
				recordcount++;
			}				
		}
		rs.close();
		st.close();
		
		//根据总记录数和每页记录数计算总页数
		if(recordcount%pagesize==0)
			pagecount=recordcount/pagesize;
		else
			pagecount=recordcount/pagesize+1;

		//读取当前页号，如果是首次打开用户管理页而不是从其他页号跳转来，则页号为1
		if(request.getParameter("pagenum")==null)
			pageid=1;
		else
			pageid=Integer.parseInt(request.getParameter("pagenum")); 
		sql="select * from news limit ?,?";
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setInt(1,(pageid-1)*pagesize);
		ps.setInt(2,pagesize);
		rs=ps.executeQuery();
		int i=0;
		while(rs.next()){			
			i++;

		
		
%>
<tr>
		<td><%= (pageid-1)*pagesize+i%></td>
		<td><%= rs.getString("title")%></td>
		<td><%= rs.getString("content")%></td>
		<td><%=rs.getString("publish_time") %></td>
		<td><%= rs.getString("publisher") %></td>
		
		<td>
			<a href="deleteItem.jsp?id=<%= rs.getInt("id")%>">删除</a>
			<a href="modifyPage.jsp?id=<%= rs.getInt("id")%>">修改</a>
		</td>
<tr>
<% } %></table>
第<%=pageid %>页/共<%=pagecount %>页 &nbsp;

<%
if(pageid>1){
	out.print("<a href='news_management.jsp?pagenum=1'>第一页</a>&nbsp;");
	out.print("<a href='news_management.jsp?pagenum="+(pageid-1)+"'>上一页</a>&nbsp;");
}
if(pageid<pagecount){
	out.print("<a href='news_management.jsp?pagenum="+(pageid+1)+"'>下一页</a>&nbsp;");
	out.print("<a href='news_management.jsp?pagenum="+pagecount+"'>最后一页</a>&nbsp;");	
}
		rs.close();
		st.close();
		conn.close();
	} catch (Exception e) {
		e.printStackTrace();
		out.print("获取数据失败！");
	}
%>
        
    
    
  

    
    <div id="footer"></div>

    <script>
   
        fetch('header.html')
            .then(response => response.text())
            .then(data => document.getElementById('header').innerHTML = data);
        
        fetch('foot.html')
            .then(response => response.text())
            .then(data => document.getElementById('footer').innerHTML = data);
    </script>
</body>
</html>