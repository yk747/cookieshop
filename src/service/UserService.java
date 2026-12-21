package service;

import dao.UserDao;
import model.User;

import java.sql.SQLException;
import java.util.regex.Pattern;

public class UserService {
    private UserDao uDao = new UserDao();
    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");
    private static final Pattern PHONE = Pattern.compile("^\\d{11}$");

    /**
     * 新用户注册：逐字段校验，返回 null 表示注册成功，否则返回具体错误提示。
     */
    public String register(User user) {
        if (user == null) {
            return "注册信息不完整，请重新填写";
        }
        String username = trim(user.getUsername());
        String email = trim(user.getEmail());
        String password = user.getPassword();
        String name = trim(user.getName());
        String phone = trim(user.getPhone());
        String address = trim(user.getAddress());

        if (username.length() < 2 || username.length() > 30) {
            return "用户名长度需为 2-30 个字符";
        }
        if (!username.matches("[A-Za-z0-9_\\u4e00-\\u9fa5]+")) {
            return "用户名只能包含中英文、数字或下划线";
        }
        if (email.isEmpty() || email.length() > 100 || !EMAIL.matcher(email).matches()) {
            return "请输入有效的邮箱地址";
        }
        if (password == null || password.length() < 6 || password.length() > 30) {
            return "密码长度需为 6-30 位";
        }
        if (name.length() > 50) {
            return "收货人姓名不能超过 50 个字符";
        }
        if (!phone.isEmpty() && !PHONE.matcher(phone).matches()) {
            return "请输入 11 位数字手机号";
        }
        if (address.length() > 200) {
            return "收货地址不能超过 200 个字符";
        }
        try {
            if (uDao.isUsernameExist(username)) {
                return "用户名已被使用，请更换";
            }
            if (uDao.isEmailExist(email)) {
                return "邮箱已被注册，请更换";
            }
            user.setUsername(username);
            user.setEmail(email);
            user.setName(name);
            user.setPhone(phone);
            user.setAddress(address);
            uDao.addUser(user);
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            return "注册失败，请稍后重试";
        }
    }

    /** 供 RememberMeFilter 校验令牌后按用户名加载用户 */
    public User getUserByUsername(String username) {
        if (username == null || username.trim().isEmpty()) {
            return null;
        }
        try {
            return uDao.selectByUsername(username.trim());
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public User login(String ue, String password) {
        User user = null;
        try {
            user = uDao.selectByUsernamePassword(ue, password);
            if (user != null) {
                return user;
            }
            user = uDao.selectByEmailPassword(ue, password);
            if (user != null) {
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public User getUserById(int id) {
        try {
            return uDao.selectById(id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /** 个人中心资料校验：返回 null 表示可以保存，否则返回给用户的提示 */
    public String validateProfile(User user) {
        if (user == null) {
            return "用户不存在，请重新登录";
        }
        String username = trim(user.getUsername());
        String email = trim(user.getEmail());
        if (username.length() < 2 || username.length() > 30) {
            return "用户名长度需为 2-30 个字符";
        }
        if (email.isEmpty() || !EMAIL.matcher(email).matches() || email.length() > 100) {
            return "请输入有效的邮箱地址";
        }
        if (trim(user.getName()).length() > 50) {
            return "姓名不能超过 50 个字符";
        }
        if (trim(user.getPhone()).length() > 30) {
            return "手机号不能超过 30 个字符";
        }
        if (trim(user.getAddress()).length() > 200) {
            return "收货地址不能超过 200 个字符";
        }
        try {
            if (uDao.isUsernameExistExceptId(username, user.getId())) {
                return "该用户名已被其他会员使用";
            }
            if (uDao.isEmailExistExceptId(email, user.getId())) {
                return "该邮箱已被其他会员使用";
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return "校验失败，请稍后重试";
        }
        return null;
    }

    /** 保存个人资料，成功返回 true */
    public boolean updateProfile(User user) {
        String error = validateProfile(user);
        if (error != null) {
            return false;
        }
        user.setUsername(trim(user.getUsername()));
        user.setEmail(trim(user.getEmail()));
        user.setName(trim(user.getName()));
        user.setPhone(trim(user.getPhone()));
        user.setAddress(trim(user.getAddress()));
        try {
            uDao.updateProfile(user);
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** 修改密码：需验证当前密码，返回 null 表示成功 */
    public String changePassword(User sessionUser, String oldPwd, String newPwd, String confirmPwd) {
        if (sessionUser == null) {
            return "用户不存在，请重新登录";
        }
        User dbUser = uDao.getUserByIdForPassword(sessionUser.getId());
        if (dbUser == null) {
            return "用户不存在，请重新登录";
        }
        if (oldPwd == null || !oldPwd.equals(dbUser.getPassword())) {
            return "当前密码不正确";
        }
        if (newPwd == null || newPwd.length() < 6 || newPwd.length() > 30) {
            return "新密码长度需为 6-30 位";
        }
        if (!newPwd.equals(confirmPwd)) {
            return "两次输入的新密码不一致";
        }
        try {
            User update = new User();
            update.setId(sessionUser.getId());
            update.setPassword(newPwd);
            uDao.updatePwd(update);
            sessionUser.setPassword(newPwd);
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            return "保存失败，请稍后重试";
        }
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
