package com.example.dao;

import com.example.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 用户 Mapper 接口
 */
public interface UserMapper {

    /**
     * 根据用户名查询用户
     */
    User selectByUsername(@Param("username") String username);

    /**
     * 根据邮箱查询用户
     */
    User selectByEmail(@Param("email") String email);

    /**
     * 根据用户ID查询
     */
    User selectById(@Param("id") Long id);

    /**
     * 插入新用户（注册）
     */
    int insertUser(User user);

    /**
     * 用户名+密码校验登录
     */
    User selectByUsernameAndPassword(@Param("username") String username,
                                     @Param("password") String password);

    // ==================== 管理员操作 ====================

    /**
     * 查询所有用户
     */
    List<User> selectAllUsers();

    /**
     * 根据条件查询用户列表
     */
    List<User> selectUsersByCondition(@Param("username") String username,
                                      @Param("email") String email,
                                      @Param("role") String role);

    /**
     * 修改用户角色
     */
    int updateUserRole(@Param("id") Long id, @Param("role") String role);

    /**
     * 修改用户状态（启用/禁用）
     */
    int updateUserStatus(@Param("id") Long id, @Param("status") Integer status);

    /**
     * 删除用户
     */
    int deleteUser(@Param("id") Long id);

    /**
     * 统计指定角色用户数
     */
    int countUsers(@Param("role") String role);

    /**
     * 更新用户头像
     */
    int updateAvatar(@Param("id") Long id, @Param("avatar") String avatar);
}
