package com.example.controller;

import com.example.entity.User;
import com.example.service.UserService;
import com.example.util.ResponseResult;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 管理员控制器
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;

    /**
     * 管理员首页/用户管理页面
     */
    @GetMapping({"/", "/dashboard"})
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loginUser");
        if (user == null || !user.isAdmin()) {
            return "redirect:/user/home";
        }
        List<User> userList = userService.getAllUsers();
        int userCount = userService.countUsersByRole("user");
        int adminCount = userService.countUsersByRole("admin");
        model.addAttribute("userList", userList);
        model.addAttribute("userCount", userCount);
        model.addAttribute("adminCount", adminCount);
        model.addAttribute("loginUser", user);
        return "admin_dashboard";
    }

    /**
     * 获取用户列表 (AJAX)
     */
    @GetMapping("/users")
    @ResponseBody
    public ResponseResult<List<User>> getUsers(
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String email,
            @RequestParam(required = false) String role) {
        List<User> users = userService.getUsersByCondition(username, email, role);
        return ResponseResult.ok(users);
    }

    /**
     * 更新用户角色
     */
    @PostMapping("/user/role")
    @ResponseBody
    public ResponseResult<Void> updateRole(@RequestParam Long id, @RequestParam String role,
                                           HttpSession session) {
        User operator = (User) session.getAttribute("loginUser");
        if (id.equals(operator.getId())) {
            return ResponseResult.fail("不能修改自己的角色！");
        }
        userService.updateUserRole(id, role);
        return ResponseResult.ok(null);
    }

    /**
     * 启用/禁用用户
     */
    @PostMapping("/user/status")
    @ResponseBody
    public ResponseResult<Void> updateStatus(@RequestParam Long id, @RequestParam Integer status,
                                             HttpSession session) {
        User operator = (User) session.getAttribute("loginUser");
        if (id.equals(operator.getId())) {
            return ResponseResult.fail("不能禁用自己的账号！");
        }
        userService.updateUserStatus(id, status);
        return ResponseResult.ok(null);
    }

    /**
     * 删除用户
     */
    @PostMapping("/user/delete")
    @ResponseBody
    public ResponseResult<Void> deleteUser(@RequestParam Long id, HttpSession session) {
        User operator = (User) session.getAttribute("loginUser");
        int result = userService.deleteUser(id, operator.getId());
        if (result == -1) {
            return ResponseResult.fail("不能删除自己！");
        }
        if (result == -2) {
            return ResponseResult.fail("系统至少需要保留一个管理员！");
        }
        return ResponseResult.ok(null);
    }
}
