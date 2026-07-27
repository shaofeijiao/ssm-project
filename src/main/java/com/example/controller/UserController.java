package com.example.controller;

import com.example.entity.User;
import com.example.service.UserService;
import com.example.util.ResponseResult;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

/**
 * 用户控制器
 */
@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 跳转到登录页
     */
    @GetMapping("/toLogin")
    public String toLogin() {
        return "login";
    }

    /**
     * 跳转到注册页
     */
    @GetMapping("/toRegister")
    public String toRegister() {
        return "register";
    }

    /**
     * 登录接口（页面表单提交）
     */
    @PostMapping("/login")
    public String login(@RequestParam("username") String username,
                        @RequestParam("password") String password,
                        HttpSession session,
                        org.springframework.ui.Model model) {

        User user = userService.login(username, password);
        if (user != null) {
            // 登录成功，存入 session
            session.setAttribute("loginUser", user);
            return "redirect:/user/home";
        } else {
            model.addAttribute("error", "用户名或密码错误");
            return "login";
        }
    }

    /**
     * 注册接口（页面表单提交）
     */
    @PostMapping("/register")
    public String register(@RequestParam("username") String username,
                           @RequestParam("password") String password,
                           @RequestParam("confirmPassword") String confirmPassword,
                           @RequestParam("email") String email,
                           @RequestParam(value = "phone", required = false) String phone,
                           org.springframework.ui.Model model) {

        // 参数校验
        if (username == null || username.trim().isEmpty()) {
            model.addAttribute("error", "用户名不能为空");
            return "register";
        }
        if (password == null || password.length() < 6) {
            model.addAttribute("error", "密码长度不能少于6位");
            return "register";
        }
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "两次输入的密码不一致");
            return "register";
        }
        if (email == null || !email.matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$")) {
            model.addAttribute("error", "邮箱格式不正确");
            return "register";
        }

        int result = userService.register(username.trim(), password, email.trim(), phone);
        switch (result) {
            case 1:
                model.addAttribute("error", "用户名已存在");
                return "register";
            case 2:
                model.addAttribute("error", "邮箱已被注册");
                return "register";
            default:
                model.addAttribute("success", "注册成功，请登录");
                return "login";
        }
    }

    /**
     * 登录接口（AJAX JSON 方式，非页面提交）
     */
    @PostMapping("/api/login")
    @ResponseBody
    public ResponseResult<User> apiLogin(@RequestParam("username") String username,
                                         @RequestParam("password") String password,
                                         HttpSession session) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("loginUser", user);
            // 返回时清除密码字段
            user.setPassword(null);
            return ResponseResult.ok("登录成功", user);
        } else {
            return ResponseResult.fail("用户名或密码错误");
        }
    }

    /**
     * 注册接口（AJAX JSON 方式）
     */
    @PostMapping("/api/register")
    @ResponseBody
    public ResponseResult<String> apiRegister(@RequestParam("username") String username,
                                              @RequestParam("password") String password,
                                              @RequestParam("email") String email,
                                              @RequestParam(value = "phone", required = false) String phone) {
        // 参数校验
        if (username == null || username.trim().isEmpty()) {
            return ResponseResult.fail("用户名不能为空");
        }
        if (password == null || password.length() < 6) {
            return ResponseResult.fail("密码长度不能少于6位");
        }
        if (email == null || !email.matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$")) {
            return ResponseResult.fail("邮箱格式不正确");
        }

        int result = userService.register(username.trim(), password, email.trim(), phone);
        switch (result) {
            case 1:
                return ResponseResult.fail("用户名已存在");
            case 2:
                return ResponseResult.fail("邮箱已被注册");
            default:
                return ResponseResult.ok("注册成功");
        }
    }

    /**
     * 主页
     */
    @GetMapping("/home")
    public String home(HttpSession session, org.springframework.ui.Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/user/toLogin";
        }
        model.addAttribute("user", loginUser);
        return "home";
    }

    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/toLogin";
    }

    /**
     * 获取当前登录用户信息
     */
    @GetMapping("/api/currentUser")
    @ResponseBody
    public ResponseResult<User> currentUser(HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return ResponseResult.fail(401, "未登录");
        }
        loginUser.setPassword(null);
        return ResponseResult.ok(loginUser);
    }

    /**
     * 上传头像（AJAX）
     */
    @PostMapping("/api/uploadAvatar")
    @ResponseBody
    public ResponseResult<String> uploadAvatar(@RequestParam("file") MultipartFile file,
                                               HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return ResponseResult.fail(401, "未登录");
        }

        // 1. 校验文件
        if (file.isEmpty()) {
            return ResponseResult.fail("请选择图片文件");
        }

        String originalFilename = file.getOriginalFilename();
        if (originalFilename == null) {
            return ResponseResult.fail("文件名无效");
        }

        String ext = originalFilename.substring(originalFilename.lastIndexOf('.')).toLowerCase();
        if (!ext.matches("\\\\.(jpg|jpeg|png|gif|bmp|webp)$")) {
            return ResponseResult.fail("仅支持 jpg、png、gif、bmp、webp 格式的图片");
        }

        long maxSize = 5 * 1024 * 1024; // 5MB
        if (file.getSize() > maxSize) {
            return ResponseResult.fail("图片大小不能超过 5MB");
        }

        // 2. 保存文件
        String fileName = UUID.randomUUID().toString() + ext;
        String uploadDir = session.getServletContext().getRealPath("/uploads/avatars");
        File dir = new File(uploadDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        try {
            File destFile = new File(dir, fileName);
            file.transferTo(destFile);

            // 3. 更新数据库
            String avatarPath = "/uploads/avatars/" + fileName;
            userService.updateAvatar(loginUser.getId(), avatarPath);

            // 4. 更新 session
            loginUser.setAvatar(avatarPath);
            session.setAttribute("loginUser", loginUser);

            return ResponseResult.ok("头像上传成功", avatarPath);
        } catch (IOException e) {
            return ResponseResult.fail("文件保存失败：" + e.getMessage());
        }
    }
}
