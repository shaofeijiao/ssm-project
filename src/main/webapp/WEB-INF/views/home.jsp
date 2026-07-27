<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="ctx" content="${pageContext.request.contextPath}">
    <title>个人主页</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <!-- Toast 提示容器 -->
    <div id="toast" class="toast"></div>

    <div class="container">
        <div class="card home-card">
            <!-- 头像区域 -->
            <div class="avatar-section">
                <div class="avatar-wrapper" id="avatarWrapper" title="点击更换头像">
                    <c:choose>
                        <c:when test="${not empty user.avatar}">
                            <img src="${pageContext.request.contextPath}${user.avatar}"
                                 alt="头像" class="avatar-img" id="avatarImg"/>
                        </c:when>
                        <c:otherwise>
                            <div class="avatar-placeholder" id="avatarPlaceholder">
                                <span>${fn:toUpperCase(fn:substring(user.username, 0, 1))}</span>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    <div class="avatar-overlay">
                        <span>更换头像</span>
                    </div>
                </div>
                <input type="file" id="avatarInput" accept="image/*" style="display:none"/>
            </div>

            <div class="home-header">
                <h2>欢迎回来，${user.username}！</h2>
                <span class="user-status online">
                    <c:choose>
                        <c:when test="${user.role eq 'admin'}">管理员</c:when>
                        <c:otherwise>在线</c:otherwise>
                    </c:choose>
                </span>
            </div>

            <div class="user-info">
                <div class="info-row">
                    <span class="info-label">用户ID：</span>
                    <span class="info-value">${user.id}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">用户名：</span>
                    <span class="info-value">${user.username}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">角色：</span>
                    <span class="info-value">
                        <c:choose>
                            <c:when test="${user.role eq 'admin'}">
                                <span class="badge badge-admin">管理员</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-user">普通用户</span>
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <div class="info-row">
                    <span class="info-label">邮箱：</span>
                    <span class="info-value">${user.email}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">手机号：</span>
                    <span class="info-value">${empty user.phone ? '未填写' : user.phone}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">账号状态：</span>
                    <span class="info-value">
                        <c:choose>
                            <c:when test="${user.status eq 1}">正常</c:when>
                            <c:otherwise><span class="text-danger">已禁用</span></c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <div class="info-row">
                    <span class="info-label">注册时间：</span>
                    <span class="info-value">
                        <c:out value="${user.createTime}"/>
                    </span>
                </div>
            </div>

            <div class="home-actions">
                <c:if test="${user.role eq 'admin'}">
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary">进入管理后台</a>
                </c:if>
                <a href="${pageContext.request.contextPath}/user/logout" class="btn btn-danger">退出登录</a>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
