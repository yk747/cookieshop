package dao;

import DBUtils.DataSourceUtils;
import model.AdminUserView;
import model.User;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import org.apache.commons.dbutils.handlers.BeanListHandler;
import org.apache.commons.dbutils.handlers.ScalarHandler;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

public class UserDao {

    public void addUser(User user) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "insert into user(username,email,password,name,phone,address,isadmin,isvalidate) values(?,?,?,?,?,?,?,?)";
        r.update(sql, user.getUsername(), user.getEmail(), user.getPassword(), user.getName(),
                user.getPhone(), user.getAddress(), user.isIsadmin(), user.isIsvalidate());
    }

    public boolean isUsernameExist(String username) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user where username=?";
        User u = r.query(sql, new BeanHandler<User>(User.class), username);
        return u != null;
    }

    public boolean isEmailExist(String email) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user where email=?";
        User u = r.query(sql, new BeanHandler<User>(User.class), email);
        return u != null;
    }

    public User selectByUsernamePassword(String username, String password) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user where username=? and password=?";
        return r.query(sql, new BeanHandler<User>(User.class), username, password);
    }

    public User selectByEmailPassword(String email, String password) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user where email=? and password=?";
        return r.query(sql, new BeanHandler<User>(User.class), email, password);
    }

    /** 供“记住我”自动登录按用户名精确查询 */
    public User selectByUsername(String username) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user where username=?";
        return r.query(sql, new BeanHandler<User>(User.class), username);
    }

    /** 修改用户名时排除当前用户，避免自己占用自己的用户名 */
    public boolean isUsernameExistExceptId(String username, int id) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select id from user where username=? and id<>?";
        User u = r.query(sql, new BeanHandler<User>(User.class), username, id);
        return u != null;
    }

    /** 修改邮箱时排除当前用户，避免自己占用自己的邮箱 */
    public boolean isEmailExistExceptId(String email, int id) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select id from user where email=? and id<>?";
        User u = r.query(sql, new BeanHandler<User>(User.class), email, id);
        return u != null;
    }

    public User selectById(int id) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user where id=?";
        return r.query(sql, new BeanHandler<User>(User.class), id);
    }

    /** 个人中心修改密码时读取当前数据库密码 */
    public User getUserByIdForPassword(int id) {
        try {
            return selectById(id);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    /** 个人中心：一次性更新可公开的账号资料（不含角色/状态/密码） */
    public void updateProfile(User user) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "update user set username=?,email=?,name=?,phone=?,address=? where id=?";
        r.update(sql, user.getUsername(), user.getEmail(), user.getName(),
                user.getPhone(), user.getAddress(), user.getId());
    }

    public void updatePwd(User user) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "update user set password=? where id=?";
        r.update(sql, user.getPassword(), user.getId());
    }

    public int selectUserCount() throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select count(*) from user";
        return r.query(sql, new ScalarHandler<Long>()).intValue();
    }

    /** 后台：统计普通会员数（不含管理员） */
    public int selectNormalUserCount() throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select count(*) from user where isadmin=0";
        Long n = r.query(sql, new ScalarHandler<Long>());
        return n == null ? 0 : n.intValue();
    }

    /** 后台：按用户名/邮箱/姓名/手机号搜索普通会员 */
    public int selectNormalUserCountByKeyword(String keyword) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String kw = keyword == null ? "" : keyword.trim();
        String sql = "select count(*) from user where isadmin=0 "
                + "and (username like ? or email like ? or name like ? or phone like ?)";
        String like = "%" + kw + "%";
        Long n = r.query(sql, new ScalarHandler<Long>(), like, like, like, like);
        return n == null ? 0 : n.intValue();
    }

    /** 后台：普通会员列表，附带订单数、累计消费与最近下单时间 */
    public List<AdminUserView> selectNormalUserList(String keyword, int start, int size) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String kw = keyword == null ? "" : keyword.trim();
        String like = "%" + kw + "%";
        String sql = "select u.*, "
                + "(select count(*) from `order` o where o.user_id=u.id and o.status<>0) as orderCount, "
                + "(select ifnull(sum(o.total),0) from `order` o where o.user_id=u.id and o.status<>0) as totalSpend, "
                + "(select max(o.datetime) from `order` o where o.user_id=u.id and o.status<>0) as lastOrderTime "
                + "from user u where u.isadmin=0 "
                + "and (u.username like ? or u.email like ? or u.name like ? or u.phone like ?) "
                + "order by u.id desc limit ?,?";
        return r.query(sql, new BeanListHandler<AdminUserView>(AdminUserView.class),
                like, like, like, like, start, size);
    }

    /** 后台：按 ID 查询普通会员详情（不允许管理管理员） */
    public AdminUserView selectNormalUserById(int id) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select u.*, "
                + "(select count(*) from `order` o where o.user_id=u.id and o.status<>0) as orderCount, "
                + "(select ifnull(sum(o.total),0) from `order` o where o.user_id=u.id and o.status<>0) as totalSpend, "
                + "(select max(o.datetime) from `order` o where o.user_id=u.id and o.status<>0) as lastOrderTime "
                + "from user u where u.id=? and u.isadmin=0";
        return r.query(sql, new BeanHandler<AdminUserView>(AdminUserView.class), id);
    }

    /** 后台：管理员编辑普通会员资料 */
    public void updateUserByAdmin(User user) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "update user set email=?,name=?,phone=?,address=?,isvalidate=? where id=? and isadmin=0";
        r.update(sql, user.getEmail(), user.getName(), user.getPhone(), user.getAddress(),
                user.isIsvalidate(), user.getId());
    }

    /** 后台：启用/停用普通会员 */
    public void updateValidate(int id, boolean validate) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "update user set isvalidate=? where id=? and isadmin=0";
        r.update(sql, validate, id);
    }

    /** 后台：锁定/解除锁定普通会员（已锁定账号无法登录） */
    public boolean updateLocked(int id, boolean locked) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "update user set islocked=? where id=? and isadmin=0";
        return r.update(sql, locked, id) > 0;
    }

    /** 后台：统计被锁定的普通会员数 */
    public int selectLockedUserCount() throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select count(*) from user where isadmin=0 and islocked=1";
        Long n = r.query(sql, new ScalarHandler<Long>());
        return n == null ? 0 : n.intValue();
    }

    public List<User> selectUserList(int pageNo, int pageSize) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from user limit ?,?";
        return r.query(sql, new BeanListHandler<User>(User.class), (pageNo - 1) * pageSize, pageSize);
    }

    public void delete(int id) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "delete from user where id=?";
        r.update(sql, id);
    }

    /** 后台删除普通会员：事务内清理订单明细、订单与账号，禁止删除管理员 */
    public boolean deleteNormalUserCascade(int id) throws SQLException {
        Connection conn = DataSourceUtils.getConnection();
        try {
            conn.setAutoCommit(false);
            QueryRunner r = new QueryRunner();
            User user = r.query(conn, "select * from user where id=? and isadmin=0",
                    new BeanHandler<User>(User.class), id);
            if (user == null) {
                conn.rollback();
                return false;
            }
            r.update(conn, "delete oi from orderitem oi join `order` o on o.id=oi.order_id where o.user_id=?", id);
            r.update(conn, "delete from `order` where user_id=?", id);
            r.update(conn, "delete from user where id=? and isadmin=0", id);
            conn.commit();
            return true;
        } catch (SQLException e) {
            conn.rollback();
            throw e;
        } finally {
            try {
                conn.setAutoCommit(true);
            } catch (SQLException ignored) {
            }
            conn.close();
        }
    }
}
