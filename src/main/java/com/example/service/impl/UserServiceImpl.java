package com.example.service.impl;

import com.example.dao.UserMapper;
import com.example.entity.User;
import com.example.service.UserService;
import com.example.util.PasswordUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 用户服务实现类
 */
@Service("userService")
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    /**
     * 用户注册
     * @return 0-成功, 1-用户名已存在, 2-邮箱已存在
     */
    @Override
    @Transactional
    public int register(String username, String password, String email, String phone) {
        // 1. 检查用户名是否已存在
        User existUser = userMapper.selectByUsername(username);
        if (existUser != null) {
            return 1; // 用户名已存在
        }

        // 2. 检查邮箱是否已存在
        User existEmail = userMapper.selectByEmail(email);
        if (existEmail != null) {
            return 2; // 邮箱已存在
        }

        // 3. 密码加密
        String encryptedPassword = PasswordUtil.encrypt(password);

        // 4. 创建用户 (构造器中已设置 role = "user")
        User user = new User(username, encryptedPassword, email, phone);
        userMapper.insertUser(user);

        return 0; // 注册成功
    }

    /**
     * 用户登录
     */
    @Override
    public User login(String username, String password) {
        // 密码加密后与数据库比对
        String encryptedPassword = PasswordUtil.encrypt(password);
        return userMapper.selectByUsernameAndPassword(username, encryptedPassword);
    }

    /**
     * 根据ID获取用户
     */
    @Override
    public User getUserById(Long id) {
        return userMapper.selectById(id);
    }

    // ==================== 管理员操作 ====================

    @Override
    public List<User> getAllUsers() {
        return userMapper.selectAllUsers();
    }

    @Override
    public List<User> getUsersByCondition(String username, String email, String role) {
        return userMapper.selectUsersByCondition(username, email, role);
    }

    @Override
    @Transactional
    public int updateUserRole(Long id, String role) {
        return userMapper.updateUserRole(id, role);
    }

    @Override
    @Transactional
    public int updateUserStatus(Long id, Integer status) {
        return userMapper.updateUserStatus(id, status);
    }

    @Override
    @Transactional
    public int deleteUser(Long id, Long operatorId) {
        // 不能删除自己
        if (id.equals(operatorId)) {
            return -1; // 不能删除自己
        }
        // 不能删除最后一个管理员
        User target = userMapper.selectById(id);
        if (target != null && "admin".equals(target.getRole())) {
            int adminCount = userMapper.countUsers("admin");
            if (adminCount <= 1) {
                return -2; // 至少保留一个管理员
            }
        }
        return userMapper.deleteUser(id);
    }

    @Override
    public int countUsersByRole(String role) {
        return userMapper.countUsers(role);
    }

    @Override
    @Transactional
    public int updateAvatar(Long userId, String avatarPath) {
        return userMapper.updateAvatar(userId, avatarPath);
    }
}
