package com.example.util;

import org.apache.commons.codec.digest.DigestUtils;

/**
 * 密码加密工具类（SHA-256）
 */
public class PasswordUtil {

    /**
     * 对密码进行 SHA-256 加密
     */
    public static String encrypt(String rawPassword) {
        return DigestUtils.sha256Hex(rawPassword);
    }

    /**
     * 验证密码
     */
    public static boolean verify(String rawPassword, String encryptedPassword) {
        return encrypt(rawPassword).equals(encryptedPassword);
    }
}
