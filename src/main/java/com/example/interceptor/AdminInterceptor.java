package com.example.interceptor;

import com.example.entity.User;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * 管理员权限拦截器
 * 拦截 /admin/** 路径，确保只有管理员可访问
 */
public class AdminInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response,
                             Object handler) throws Exception {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loginUser");

        if (user == null) {
            // 未登录，跳转到登录页
            response.sendRedirect(request.getContextPath() + "/user/toLogin");
            return false;
        }

        if (!user.isAdmin()) {
            // 不是管理员，拒绝访问
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().write("<script>alert('权限不足，仅管理员可访问！');history.back();</script>");
            return false;
        }

        return true;
    }
}
