<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理后台 - 用户管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="admin-container">
        <!-- 顶部导航 -->
        <div class="admin-header">
            <div class="admin-header-left">
                <h1>管理后台</h1>
            </div>
            <div class="admin-header-right">
                <span class="admin-user-info">
                    管理员：<strong>${loginUser.username}</strong>
                </span>
                <a href="${pageContext.request.contextPath}/user/home" class="btn btn-sm">返回主页</a>
                <a href="${pageContext.request.contextPath}/user/logout" class="btn btn-danger btn-sm">退出登录</a>
            </div>
        </div>

        <div class="admin-main">
            <!-- 侧边栏 -->
            <div class="admin-sidebar">
                <ul class="sidebar-menu">
                    <li class="active"><a href="#">用户管理</a></li>
                </ul>
            </div>

            <!-- 内容区 -->
            <div class="admin-content">
                <!-- 统计卡片 -->
                <div class="stats-row">
                    <div class="stat-card">
                        <div class="stat-number">${userCount + adminCount}</div>
                        <div class="stat-label">用户总数</div>
                    </div>
                    <div class="stat-card stat-admin">
                        <div class="stat-number">${adminCount}</div>
                        <div class="stat-label">管理员</div>
                    </div>
                    <div class="stat-card stat-user">
                        <div class="stat-number">${userCount}</div>
                        <div class="stat-label">普通用户</div>
                    </div>
                </div>

                <!-- 筛选框 -->
                <div class="filter-bar">
                    <form class="filter-form" onsubmit="searchUsers(event)">
                        <input type="text" id="searchUsername" placeholder="用户名" />
                        <input type="text" id="searchEmail" placeholder="邮箱" />
                        <select id="searchRole">
                            <option value="">全部角色</option>
                            <option value="admin">管理员</option>
                            <option value="user">普通用户</option>
                        </select>
                        <button type="submit" class="btn btn-primary btn-sm">搜索</button>
                        <button type="button" class="btn btn-sm" onclick="resetSearch()">重置</button>
                    </form>
                </div>

                <!-- 用户表格 -->
                <div class="table-wrapper">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>用户名</th>
                                <th>邮箱</th>
                                <th>手机号</th>
                                <th>角色</th>
                                <th>状态</th>
                                <th>注册时间</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody id="userTableBody">
                            <c:forEach items="${userList}" var="u">
                                <tr data-id="${u.id}">
                                    <td>${u.id}</td>
                                    <td>${u.username}</td>
                                    <td>${u.email}</td>
                                    <td>${empty u.phone ? '-' : u.phone}</td>
                                    <td>
                                        <span class="badge ${u.role eq 'admin' ? 'badge-admin' : 'badge-user'}">
                                            ${u.role eq 'admin' ? '管理员' : '普通用户'}
                                        </span>
                                    </td>
                                    <td>
                                        <span class="status-dot ${u.status eq 1 ? 'status-online' : 'status-disabled'}"></span>
                                        ${u.status eq 1 ? '正常' : '已禁用'}
                                    </td>
                                    <td><fmt:formatDate value="${u.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                    <td class="action-cell">
                                        <c:if test="${u.id ne loginUser.id}">
                                            <c:choose>
                                                <c:when test="${u.status eq 1}">
                                                    <button class="btn btn-warning btn-xs" onclick="toggleStatus(${u.id}, 0)">禁用</button>
                                                </c:when>
                                                <c:otherwise>
                                                    <button class="btn btn-success btn-xs" onclick="toggleStatus(${u.id}, 1)">启用</button>
                                                </c:otherwise>
                                            </c:choose>
                                            <c:choose>
                                                <c:when test="${u.role eq 'user'}">
                                                    <button class="btn btn-info btn-xs" onclick="changeRole(${u.id}, 'admin')">设为管理员</button>
                                                </c:when>
                                                <c:otherwise>
                                                    <button class="btn btn-info btn-xs" onclick="changeRole(${u.id}, 'user')">设为用户</button>
                                                </c:otherwise>
                                            </c:choose>
                                            <button class="btn btn-danger btn-xs" onclick="deleteUser(${u.id})">删除</button>
                                        </c:if>
                                        <c:if test="${u.id eq loginUser.id}">
                                            <span class="text-muted">当前用户</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script>
        var ctx = '${pageContext.request.contextPath}';

        // 搜索用户
        function searchUsers(e) {
            e.preventDefault();
            var username = document.getElementById('searchUsername').value;
            var email = document.getElementById('searchEmail').value;
            var role = document.getElementById('searchRole').value;

            var params = [];
            if (username) params.push('username=' + encodeURIComponent(username));
            if (email) params.push('email=' + encodeURIComponent(email));
            if (role) params.push('role=' + encodeURIComponent(role));
            var query = params.length > 0 ? '?' + params.join('&') : '';

            fetch(ctx + '/admin/users' + query)
                .then(function(r) { return r.json(); })
                .then(function(res) {
                    if (res.code === 200 && res.data) {
                        renderTable(res.data);
                    }
                });
        }

        // 重置搜索
        function resetSearch() {
            document.getElementById('searchUsername').value = '';
            document.getElementById('searchEmail').value = '';
            document.getElementById('searchRole').value = '';
            location.reload();
        }

        // 渲染表格
        function renderTable(users) {
            var tbody = document.getElementById('userTableBody');
            var html = '';
            for (var i = 0; i < users.length; i++) {
                var u = users[i];
                html += '<tr data-id="' + u.id + '">';
                html += '<td>' + u.id + '</td>';
                html += '<td>' + escapeHtml(u.username) + '</td>';
                html += '<td>' + escapeHtml(u.email || '') + '</td>';
                html += '<td>' + (u.phone || '-') + '</td>';
                html += '<td><span class="badge ' + (u.role === 'admin' ? 'badge-admin' : 'badge-user') + '">' + (u.role === 'admin' ? '管理员' : '普通用户') + '</span></td>';
                html += '<td><span class="status-dot ' + (u.status === 1 ? 'status-online' : 'status-disabled') + '"></span>' + (u.status === 1 ? '正常' : '已禁用') + '</td>';
                html += '<td>' + (u.createTime ? u.createTime.substring(0, 16) : '') + '</td>';
                html += '<td class="action-cell">';
                if (u.id !== ${loginUser.id}) {
                    if (u.status === 1) {
                        html += '<button class="btn btn-warning btn-xs" onclick="toggleStatus(' + u.id + ', 0)">禁用</button> ';
                    } else {
                        html += '<button class="btn btn-success btn-xs" onclick="toggleStatus(' + u.id + ', 1)">启用</button> ';
                    }
                    if (u.role === 'user') {
                        html += '<button class="btn btn-info btn-xs" onclick="changeRole(' + u.id + ', \'admin\')">设为管理员</button> ';
                    } else {
                        html += '<button class="btn btn-info btn-xs" onclick="changeRole(' + u.id + ', \'user\')">设为用户</button> ';
                    }
                    html += '<button class="btn btn-danger btn-xs" onclick="deleteUser(' + u.id + ')">删除</button>';
                } else {
                    html += '<span class="text-muted">当前用户</span>';
                }
                html += '</td></tr>';
            }
            if (users.length === 0) {
                html = '<tr><td colspan="8" style="text-align:center;color:#999;">暂无数据</td></tr>';
            }
            tbody.innerHTML = html;
        }

        function escapeHtml(str) {
            var div = document.createElement('div');
            div.appendChild(document.createTextNode(str));
            return div.innerHTML;
        }

        // 切换用户状态
        function toggleStatus(id, status) {
            var action = status === 0 ? '禁用' : '启用';
            if (!confirm('确定要' + action + '该用户吗？')) return;

            fetch(ctx + '/admin/user/status', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'id=' + id + '&status=' + status
            })
            .then(function(r) { return r.json(); })
            .then(function(res) {
                if (res.code === 200) {
                    alert(action + '成功');
                    location.reload();
                } else {
                    alert(res.msg || '操作失败');
                }
            });
        }

        // 修改用户角色
        function changeRole(id, role) {
            var roleText = role === 'admin' ? '管理员' : '普通用户';
            if (!confirm('确定要将该用户设为' + roleText + '吗？')) return;

            fetch(ctx + '/admin/user/role', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'id=' + id + '&role=' + role
            })
            .then(function(r) { return r.json(); })
            .then(function(res) {
                if (res.code === 200) {
                    alert('角色修改成功');
                    location.reload();
                } else {
                    alert(res.msg || '操作失败');
                }
            });
        }

        // 删除用户
        function deleteUser(id) {
            if (!confirm('确定要删除该用户吗？此操作不可恢复！')) return;

            fetch(ctx + '/admin/user/delete', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'id=' + id
            })
            .then(function(r) { return r.json(); })
            .then(function(res) {
                if (res.code === 200) {
                    alert('删除成功');
                    location.reload();
                } else {
                    alert(res.msg || '删除失败');
                }
            });
        }
    </script>
</body>
</html>
