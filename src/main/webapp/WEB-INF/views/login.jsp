<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h2 class="card-title">用户登录</h2>

            <%-- 注册成功的提示 --%>
            <c:if test="${not empty success}">
                <div class="alert alert-success">
                    <span>${success}</span>
                </div>
            </c:if>

            <%-- 错误提示 --%>
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <span>${error}</span>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/user/login" method="post" id="loginForm">
                <div class="form-group">
                    <label for="username">用户名</label>
                    <input type="text" id="username" name="username"
                           placeholder="请输入用户名" required autocomplete="off">
                </div>

                <div class="form-group">
                    <label for="password">密码</label>
                    <input type="password" id="password" name="password"
                           placeholder="请输入密码" required>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary btn-block">登 录</button>
                </div>

                <div class="form-footer">
                    <span>还没有账号？</span>
                    <a href="${pageContext.request.contextPath}/user/toRegister">立即注册</a>
                </div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
