package com.example.service;

import com.example.entity.User;

import java.util.List;

/**
 * 用户服务接口
 */
public interface UserService {

    /**
     * 用户注册
     * @param username 用户名
     * @param password 密码（明文）
     * @param email    邮箱
     * @param phone    手机号（可选）
     * @return 注册结果: 0-成功, 1-用户名已存在, 2-邮箱已存在
     */
    int register(String username, String password, String email, String phone);

    /**
     * 用户登录
     * @param username 用户名
     * @param password 密码（明文）
     * @return 登录成功返回用户对象，失败返回 null
     */
    User login(String username, String password);

    /**
     * 根据ID获取用户
     */
    User getUserById(Long id);

    // ==================== 管理员操作 ====================

    /**
     * 获取所有用户列表
     */
    List<User> getAllUsers();

    /**
     * 根据条件查询用户列表
     */
    List<User> getUsersByCondition(String username, String email, String role);

    /**
     * 更新用户角色
     */
    int updateUserRole(Long id, String role);

    /**
     * 更新用户状态（启用/禁用）
     */
    int updateUserStatus(Long id, Integer status);

    /**
     * 删除用户（不允许删除管理员自己）
     */
    int deleteUser(Long id, Long operatorId);

    /**
     * 统计用户数
     */
    int countUsersByRole(String role);

    /**
     * 更新用户头像
     * @param userId     用户ID
     * @param avatarPath 头像路径
     * @return 受影响行数
     */
    int updateAvatar(Long userId, String avatarPath);
}
