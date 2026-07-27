<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- 自动跳转到登录页 --%>
<%
    response.sendRedirect(request.getContextPath() + "/user/toLogin");
%>
