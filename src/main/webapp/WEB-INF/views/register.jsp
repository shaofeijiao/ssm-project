<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h2 class="card-title">用户注册</h2>

            <%-- 错误提示 --%>
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <span>${error}</span>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/user/register" method="post"
                  id="registerForm" onsubmit="return validateRegister()">
                <div class="form-group">
                    <label for="username">用户名 <span class="required">*</span></label>
                    <input type="text" id="username" name="username"
                           placeholder="请输入用户名（4-20位字母、数字或下划线）"
                           value="${param.username}" required autocomplete="off">
                </div>

                <div class="form-group">
                    <label for="email">邮箱 <span class="required">*</span></label>
                    <input type="email" id="email" name="email"
                           placeholder="请输入邮箱地址"
                           value="${param.email}" required>
                </div>

                <div class="form-group">
                    <label for="phone">手机号</label>
                    <input type="text" id="phone" name="phone"
                           placeholder="请输入手机号（选填）"
                           value="${param.phone}">
                </div>

                <div class="form-group">
                    <label for="password">密码 <span class="required">*</span></label>
                    <input type="password" id="password" name="password"
                           placeholder="请输入密码（至少6位）" required>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">确认密码 <span class="required">*</span></label>
                    <input type="password" id="confirmPassword" name="confirmPassword"
                           placeholder="请再次输入密码" required>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary btn-block">注 册</button>
                </div>

                <div class="form-footer">
                    <span>已有账号？</span>
                    <a href="${pageContext.request.contextPath}/user/toLogin">立即登录</a>
                </div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/static/js/main.js"></script>
    <script>
        function validateRegister() {
            var username = document.getElementById('username').value.trim();
            var password = document.getElementById('password').value;
            var confirmPwd = document.getElementById('confirmPassword').value;
            var email = document.getElementById('email').value.trim();

            if (!/^[a-zA-Z0-9_]{4,20}$/.test(username)) {
                alert('用户名必须为4-20位字母、数字或下划线');
                return false;
            }
            if (password.length < 6) {
                alert('密码长度不能少于6位');
                return false;
            }
            if (password !== confirmPwd) {
                alert('两次输入的密码不一致');
                return false;
            }
            if (!/^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$/.test(email)) {
                alert('请输入正确的邮箱格式');
                return false;
            }
            return true;
        }
    </script>
</body>
</html>
