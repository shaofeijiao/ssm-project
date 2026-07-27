-- =============================================
-- SSM 登录注册系统 - 数据库初始化脚本
-- =============================================

CREATE DATABASE IF NOT EXISTS `ssm_demo`
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE `ssm_demo`;

-- ----------------------------
-- 用户表
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
    `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `username`    VARCHAR(50)  NOT NULL                COMMENT '用户名',
    `password`    VARCHAR(128) NOT NULL                COMMENT '密码(加密存储)',
    `email`       VARCHAR(100) DEFAULT NULL            COMMENT '邮箱',
    `phone`       VARCHAR(20)  DEFAULT NULL            COMMENT '手机号',
    `avatar`      VARCHAR(255) DEFAULT NULL            COMMENT '头像URL',
    `role`        VARCHAR(20)  DEFAULT 'user'          COMMENT '角色: admin-管理员, user-普通用户',
    `status`      TINYINT      DEFAULT 1               COMMENT '状态: 0-禁用, 1-正常',
    `create_time` DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    UNIQUE KEY `uk_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 插入管理员测试用户 (密码: 123456, 使用 SHA-256 加密)
INSERT INTO `t_user` (`username`, `password`, `email`, `phone`, `role`)
VALUES ('admin', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'admin@example.com', '13800138000', 'admin');

-- 插入普通用户测试用户 (密码: 123456)
INSERT INTO `t_user` (`username`, `password`, `email`, `phone`, `role`)
VALUES ('testuser', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'test@example.com', '13900139000', 'user');

-- 如果表已存在，执行以下 ALTER 语句添加 role 列:
-- ALTER TABLE `t_user` ADD COLUMN `role` VARCHAR(20) DEFAULT 'user' COMMENT '角色: admin-管理员, user-普通用户' AFTER `avatar`;
-- UPDATE `t_user` SET `role` = 'admin' WHERE `username` = 'admin';
