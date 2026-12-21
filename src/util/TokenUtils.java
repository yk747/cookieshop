package util;

import model.User;

import java.net.URLDecoder;
import java.net.URLEncoder;
import java.security.MessageDigest;

/** 进阶层-类别二：“记住我”令牌工具（用户名 + 密码 + 盐值做 MD5，防明文泄露） */
public class TokenUtils {
    public static final String COOKIE_NAME = "rememberMe";
    public static final int COOKIE_MAX_AGE = 7 * 24 * 60 * 60; // 7 天，单位秒
    private static final String SALT = "cake-shop-remember-me-2026";

    public static String md5(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] bytes = md.digest(input.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) {
                sb.append(String.format("%02x", b & 0xff));
            }
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public static String generateToken(User user) {
        return md5(user.getUsername() + "|" + user.getPassword() + "|" + SALT);
    }

    /** Cookie 值：URL 编码的用户名 + "|" + 令牌 */
    public static String buildCookieValue(User user) {
        try {
            return URLEncoder.encode(user.getUsername(), "UTF-8") + "|" + generateToken(user);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    /** 解析 Cookie，返回 {用户名, 令牌}，格式非法时返回 null */
    public static String[] parseCookieValue(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        String[] parts = value.split("\\|", 2);
        if (parts.length != 2) {
            return null;
        }
        try {
            return new String[]{URLDecoder.decode(parts[0], "UTF-8"), parts[1]};
        } catch (Exception e) {
            return null;
        }
    }

    public static boolean verify(User user, String token) {
        return user != null && token != null && generateToken(user).equals(token);
    }
}
