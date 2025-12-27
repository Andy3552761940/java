<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.Cookie" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>管理员登录</title>
<style>
.container {
    width: 320px;
    margin: 100px auto;
    border: 1px solid #6699cc;
    padding: 20px;
    border-radius: 5px;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}
.form-group {
    margin-bottom: 15px;
}
label {
    display: block;
    margin-bottom: 5px;
    font-weight: 500;
}
input[type="text"], input[type="password"] {
    width: 100%;
    padding: 8px;
    box-sizing: border-box;
    border: 1px solid #ccc;
    border-radius: 3px;
    font-size: 14px;
}
input[type="text"]:focus, input[type="password"]:focus {
    outline: none;
    border-color: #2175d9;
    box-shadow: 0 0 3px rgba(33, 117, 217, 0.3);
}
input[type="checkbox"] {
    margin-right: 5px;
    margin-bottom: 15px;
}
input[type="submit"] {
    background-color: #2175d9;
    color: white;
    border: none;
    padding: 10px 20px;
    cursor: pointer;
    border-radius: 3px;
    width: 100%;
    font-size: 14px;
}
input[type="submit"]:hover {
    background-color: #1a62c9;
}
#errorMsg {
    color: red;
    margin-top: 10px;
    height: 20px;
    text-align: center;
    font-size: 14px;
}
h3 {
    text-align: center;
    color: #333;
    margin-bottom: 20px;
}
</style>
<script>
function checkForm() {
    var username = document.getElementById("username").value.trim();
    var password = document.getElementById("password").value.trim();
    var errorMsg = document.getElementById("errorMsg");
    
    if (username === "") {
        errorMsg.innerHTML = "用户名不能为空！";
        document.getElementById("username").focus();
        return false;
    } else if (password === "") {
        errorMsg.innerHTML = "密码不能为空！";
        document.getElementById("password").focus();
        return false;
    }
    
    return true;
}

window.onload = function() {
    var cookies = document.cookie.split("; ");
    for (var i = 0; i < cookies.length; i++) {
        var cookie = cookies[i].split("=");
        if (cookie[0] === "adminUsername") {
            document.getElementById("username").value = decodeURIComponent(cookie[1]);
            document.getElementById("remember").checked = true;
            break;
        }
    }
    document.getElementById("username").focus();
};
</script>
</head>
<body>
    <%
        String errorMsg = "";
        request.setCharacterEncoding("UTF-8");
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");
        
        if (username != null && password != null) {
            if (username.trim().isEmpty() || password.trim().isEmpty()) {
                errorMsg = "用户名或密码不能为空！";
            } else {
                String correctUsername = "administrator";
                String correctPassword = "12345";
                
                if (correctUsername.equals(username.trim()) && correctPassword.equals(password.trim())) {
                    // 1. 设置session标识登录状态（核心：用于管理员页面验证）
                    session.setAttribute("loginAdmin", username.trim());
                    session.setAttribute("userRole", "super_admin");
                    
                    // 2. 处理免登录cookie（3天有效期）
                    if ("on".equals(remember)) {
                        Cookie cookie = new Cookie("adminUsername", URLEncoder.encode(username.trim(), "UTF-8"));
                        cookie.setMaxAge(3 * 24 * 60 * 60); // 3天 = 3*24*60*60秒
                        cookie.setPath(request.getContextPath() + "/"); // 整个应用可见
                        response.addCookie(cookie);
                    } else {
                        // 取消免登录：清除cookie
                        Cookie cookie = new Cookie("adminUsername", "");
                        cookie.setMaxAge(0); // 立即失效
                        cookie.setPath(request.getContextPath() + "/");
                        response.addCookie(cookie);
                    }
                    
                    // 3. 重定向到管理员页面（修正为jsp文件）
                    response.sendRedirect(request.getContextPath() + "/announcement_management.jsp");
                    return;
                } else {
                    errorMsg = "用户名或密码不正确！";
                }
            }
        }
    %>

    <div class="container">
        <h3>管理员登录</h3>
        <form action="login_address.jsp" method="post" >
            <div class="form-group">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" placeholder="请输入用户名" 
                       value="<%= username != null ? username.trim() : "" %>">
            </div>
            <div class="form-group">
                <label for="password">密码：</label>
                <input type="password" id="password" name="password" placeholder="请输入密码">
            </div>
            <input type="checkbox" name="remember" id="remember" 
                   <%= "on".equals(remember) ? "checked" : "" %>>
            <label for="remember" style="display: inline;">三天内免登录</label><br>
            <input type="submit" value="登录">
            <div id="errorMsg"><%= errorMsg %></div>
        </form>
    </div>
</body>
</html>
