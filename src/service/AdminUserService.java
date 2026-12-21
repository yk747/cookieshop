package service;

import dao.OrderDao;
import dao.UserDao;
import model.AdminUserView;
import model.Order;
import model.Page;
import model.PurchaseItem;
import model.User;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

/** 后台用户管理：只处理 isadmin=0 的普通会员 */
public class AdminUserService {
    private UserDao uDao = new UserDao();
    private OrderDao oDao = new OrderDao();
    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");

    public Page getUserPage(String keyword, int page, int pageSize) {
        Page p = new Page();
        p.setPage(page);
        p.setPageSize(pageSize);
        try {
            int total = uDao.selectNormalUserCountByKeyword(keyword);
            p.setTotalCount(total);
            p.setTotalPage((int) Math.ceil(total * 1.0 / pageSize));
            int safePage = Math.min(p.getPage(), Math.max(1, p.getTotalPage()));
            p.setPage(safePage);
            p.setList(uDao.selectNormalUserList(keyword, p.getOffset(), pageSize));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return p;
    }

    public AdminUserView getUserDetail(int id) {
        try {
            return uDao.selectNormalUserById(id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Order> getUserOrders(int userId, int limit) {
        try {
            return oDao.selectOrdersByUser(userId, limit);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return new ArrayList<Order>();
    }

    public List<PurchaseItem> getUserPurchases(int userId, int limit) {
        try {
            return oDao.selectPurchaseItemsByUser(userId, limit);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return new ArrayList<PurchaseItem>();
    }

    public int getNormalUserCount() {
        try {
            return uDao.selectNormalUserCount();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /** 后台总览：被锁定的普通会员数 */
    public int getLockedUserCount() {
        try {
            return uDao.selectLockedUserCount();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getOrderCount() {
        try {
            return oDao.selectNormalUserOrderCount();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public float getTotalSpend() {
        try {
            return oDao.selectNormalUserTotalSpend();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0f;
    }

    /** 管理员编辑普通会员：返回 null 表示成功，否则返回错误提示 */
    public String updateUser(User user) {
        if (user == null || uDao.getUserByIdForPassword(user.getId()) == null
                || isAdmin(user.getId())) {
            return "用户不存在，或该账号不是普通会员";
        }
        String email = trim(user.getEmail());
        if (email.isEmpty() || !EMAIL.matcher(email).matches() || email.length() > 100) {
            return "请输入有效的邮箱地址";
        }
        if (trim(user.getName()).length() > 50 || trim(user.getPhone()).length() > 30
                || trim(user.getAddress()).length() > 200) {
            return "资料长度超出限制";
        }
        try {
            if (uDao.isEmailExistExceptId(email, user.getId())) {
                return "该邮箱已被其他会员使用";
            }
            user.setEmail(email);
            user.setName(trim(user.getName()));
            user.setPhone(trim(user.getPhone()));
            user.setAddress(trim(user.getAddress()));
            uDao.updateUserByAdmin(user);
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            return "保存失败，请稍后重试";
        }
    }

    public boolean updateValidate(int id, boolean validate) {
        try {
            if (isAdmin(id)) {
                return false;
            }
            uDao.updateValidate(id, validate);
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public String resetPassword(int id, String password, String confirm) {
        if (isAdmin(id)) {
            return "不能重置管理员密码";
        }
        if (password == null || password.length() < 6 || password.length() > 30) {
            return "新密码长度需为 6-30 位";
        }
        if (!password.equals(confirm)) {
            return "两次输入的密码不一致";
        }
        try {
            User user = new User();
            user.setId(id);
            user.setPassword(password);
            uDao.updatePwd(user);
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            return "重置失败，请稍后重试";
        }
    }

    /** 校验管理员登录密码，用于锁定/解锁等敏感操作的二次确认（以数据库最新密码为准） */
    public boolean verifyAdminPassword(int adminId, String password) {
        if (password == null || password.trim().isEmpty()) {
            return false;
        }
        User admin = uDao.getUserByIdForPassword(adminId);
        return admin != null && admin.isIsadmin() && password.equals(admin.getPassword());
    }

    /** 锁定/解锁普通会员，管理员账号不允许被锁定 */
    public boolean updateLocked(int id, boolean locked) {
        try {
            if (isAdmin(id)) {
                return false;
            }
            return uDao.updateLocked(id, locked);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** 管理员取消指定用户的订单，事务内回补商品库存 */
    public boolean cancelUserOrder(int orderId, int userId) {
        if (isAdmin(userId)) {
            return false;
        }
        try {
            return oDao.cancelOrder(orderId, userId);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** 管理员永久删除指定用户已取消的订单及明细 */
    public boolean deleteCanceledOrder(int orderId, int userId) {
        if (isAdmin(userId)) {
            return false;
        }
        try {
            return oDao.deleteCanceledOrder(orderId, userId);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** 判断用户是否已被锁定（供登录与会话校验复用） */
    public boolean isLocked(int id) {
        User user = uDao.getUserByIdForPassword(id);
        return user != null && user.isIslocked();
    }

    public boolean deleteUser(int id) {
        try {
            return uDao.deleteNormalUserCascade(id);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private boolean isAdmin(int id) {
        User user = uDao.getUserByIdForPassword(id);
        return user != null && user.isIsadmin();
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
