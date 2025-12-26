<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.Cookie" %>
<%@ page import="java.net.URLDecoder" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>公告管理</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <%
        String action = request.getParameter("action");
        if ("logout".equals(action)) {
            session.invalidate(); 
            Cookie logoutCookie = new Cookie("adminUsername", "");
            logoutCookie.setMaxAge(0);
            logoutCookie.setPath(request.getContextPath() + "/");
            response.addCookie(logoutCookie);
            response.sendRedirect(request.getContextPath() + "/not_login.html"); // 跳登录页
            return;
        }
        String loginAdmin = (String) session.getAttribute("loginAdmin");
        if (loginAdmin == null) {
            Cookie[] cookies = request.getCookies();
            String adminUsername = null;
            if (cookies != null && cookies.length > 0) {
                for (Cookie cookie : cookies) {
                    if ("adminUsername".equals(cookie.getName())) {
                        adminUsername = URLDecoder.decode(cookie.getValue(), "UTF-8"); 
                        break;
                    }
                }
            }
            String correctUsername = "administrator";
            if (adminUsername != null && correctUsername.equals(adminUsername.trim())) {
                session.setAttribute("loginAdmin", adminUsername);
            } else {
                response.sendRedirect(request.getContextPath() + "/not_login.html");
                return;
            }
        }
    %>

    <!-- 退出登录按钮（样式与页面协调） -->
    <div style="text-align: right; margin: 15px 30px 0; padding: 5px 0;">
        <a href="<%= request.getContextPath() + "/announcement_mmanagement.jsp?action=logout" %>" 
           style="color: #2175d9; text-decoration: none; padding: 6px 12px; border: 1px solid #2175d9; border-radius: 3px; font-size: 14px;">
            退出登录
        </a>
    </div>

    <h2>>>公告管理列表</h2>
    
    <table>
        <tr>
            <th>编号</th>
            <th>公告标题</th>
            <th>发布时间</th>
            <th>发布者</th>
            <th>操作</th>
        </tr>
        <tr>
            <td>1</td>
            <td>公告标题1</td>
            <td>2023年10月15日</td>
            <td>administrator</td>
            <td class="action">
                <a href="#" class="delete">删除</a>
                <a href="#" class="modify">修改</a>
            </td>
        </tr>
        <tr>
            <td>2</td>
            <td>公告标题2</td>
            <td>2023年10月10日</td>
            <td>administrator</td>
            <td class="action">
                <a href="#" class="delete">删除</a>
                <a href="#" class="modify">修改</a>
            </td>
        </tr>
        <tr>
            <td>3</td>
            <td>公告标题3</td>
            <td>2023年10月5日</td>
            <td>administrator</td>
            <td class="action">
                <a href="#" class="delete">删除</a>
                <a href="#" class="modify">修改</a>
            </td>
        </tr>
    </table>
    
    <div class="pagination">
        <a href="#">首页</a>
        <a href="#">上一页</a>
        <a href="#">下一页</a>
        <a href="#">尾页</a>
    </div>
</body>
</html>