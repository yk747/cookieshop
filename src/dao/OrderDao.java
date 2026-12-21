package dao;

import DBUtils.DataSourceUtils;
import model.Order;
import model.OrderItem;
import model.PurchaseItem;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import org.apache.commons.dbutils.handlers.BeanListHandler;
import org.apache.commons.dbutils.handlers.MapListHandler;
import org.apache.commons.dbutils.handlers.ScalarHandler;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;
import java.util.Map;

public class OrderDao {

    /** order 是 MySQL 保留字，必须用反引号包裹 */
    public int insertOrder(Order o) throws SQLException {
        Connection conn = null;
        try {
            conn = DataSourceUtils.getConnection();
            return insertOrder(o, conn);
        } finally {
            if (conn != null) conn.close();
        }
    }

    /** 事务版本：使用外部传入的 Connection */
    public int insertOrder(Order o, Connection conn) throws SQLException {
        String sql = "insert into `order`(total,amount,status,paytype,name,phone,address,datetime,user_id) " +
                "values(?,?,?,?,?,?,?,?,?)";
        Object key = new QueryRunner().insert(conn, sql, new ScalarHandler<Object>(),
                o.getTotal(), o.getAmount(), o.getStatus(), o.getPaytype(),
                o.getName(), o.getPhone(), o.getAddress(),
                o.getDatetime() == null ? new Date() : o.getDatetime(), o.getUserId());
        return key == null ? 0 : Integer.parseInt(key.toString());
    }

    public void insertOrderItem(OrderItem item, int orderId) throws SQLException {
        Connection conn = null;
        try {
            conn = DataSourceUtils.getConnection();
            insertOrderItem(item, orderId, conn);
        } finally {
            if (conn != null) conn.close();
        }
    }

    /** 事务版本：使用外部传入的 Connection */
    public void insertOrderItem(OrderItem item, int orderId, Connection conn) throws SQLException {
        String sql = "insert into orderitem(price,amount,goods_id,order_id) values(?,?,?,?)";
        new QueryRunner().update(conn, sql, item.getPrice(), item.getAmount(), item.getGoods().getId(), orderId);
    }

    /** 事务版本：扣减库存，与订单写入共用同一个 Connection */
    public void updateStock(Connection conn, int goodsId, int stock) throws SQLException {
        new QueryRunner().update(conn, "update goods set stock=? where id=?", stock, goodsId);
    }

    /** 个人中心：查询用户订单总数（用户已删除的记录不计入） */
    public int selectOrderCountByUser(int userId) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select count(*) from `order` where user_id=? and status<>0 and user_deleted=0";
        Long n = r.query(sql, new ScalarHandler<Long>(), userId);
        return n == null ? 0 : n.intValue();
    }

    /** 个人中心：查询用户累计消费金额（用户已删除的记录不计入） */
    public float selectOrderTotalByUser(int userId) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select ifnull(sum(total),0) from `order` where user_id=? and status<>0 and user_deleted=0";
        Object value = r.query(sql, new ScalarHandler<Object>(), userId);
        if (value == null) {
            return 0f;
        }
        return Float.parseFloat(value.toString());
    }

    /** 个人中心：查询用户最近订单（不含明细，避免个人中心页面过重；过滤用户已删除记录） */
    public List<Order> selectOrdersByUser(int userId, int limit) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select id,total,amount,status,refunded,paytype,name,phone,address,datetime,"
                + "user_id as userId,user_deleted as userDeleted "
                + "from `order` where user_id=? and user_deleted=0 order by datetime desc limit ?";
        return r.query(sql, new BeanListHandler<Order>(Order.class), userId, limit);
    }

    /** 个人中心：查询用户被取消并已退款的订单，用于展示通知（过滤用户已删除记录） */
    public List<Order> selectRefundOrdersByUser(int userId, int limit) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select id,total,amount,status,refunded,datetime,user_id as userId,user_deleted as userDeleted "
                + "from `order` where user_id=? and refunded=1 and user_deleted=0 order by datetime desc limit ?";
        return r.query(sql, new BeanListHandler<Order>(Order.class), userId, limit);
    }

    /** 个人中心：退款笔数（过滤用户已删除记录） */
    public int selectRefundCountByUser(int userId) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select count(*) from `order` where user_id=? and refunded=1 and user_deleted=0";
        Long n = r.query(sql, new ScalarHandler<Long>(), userId);
        return n == null ? 0 : n.intValue();
    }

    /** 个人中心：累计退款金额（过滤用户已删除记录） */
    public float selectRefundTotalByUser(int userId) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select ifnull(sum(total),0) from `order` where user_id=? and refunded=1 and user_deleted=0";
        Object value = r.query(sql, new ScalarHandler<Object>(), userId);
        return value == null ? 0f : Float.parseFloat(value.toString());
    }

    /**
     * 个人中心：用户删除（隐藏）已取消的订单记录。
     * 软删除：只设置 user_deleted=1，订单与明细仍保留，管理员端历史记录不受影响。
     * 严格校验归属与状态，防止用户删除进行中或正常的订单。
     */
    public int hideCanceledOrder(int orderId, int userId) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "update `order` set user_deleted=1 "
                + "where id=? and user_id=? and status=0 and user_deleted=0";
        return r.update(sql, orderId, userId);
    }

    /**
     * 后台用户详情：管理员永久删除已取消（已退款）的订单及其明细。
     * 严格校验订单归属与状态，只允许删除 status=0 的记录，避免误删正常订单。
     */
    public boolean deleteCanceledOrder(int orderId, int userId) throws SQLException {
        Connection conn = DataSourceUtils.getConnection();
        try {
            conn.setAutoCommit(false);
            QueryRunner r = new QueryRunner();
            Order order = r.query(conn, "select id from `order` where id=? and user_id=? and status=0",
                    new BeanHandler<Order>(Order.class), orderId, userId);
            if (order == null) {
                conn.rollback();
                return false;
            }
            r.update(conn, "delete from orderitem where order_id=?", orderId);
            r.update(conn, "delete from `order` where id=? and user_id=? and status=0", orderId, userId);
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

    /** 后台用户详情：查询用户买过的商品明细 */
    public List<PurchaseItem> selectPurchaseItemsByUser(int userId, int limit) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select oi.id, o.id as orderId, oi.goods_id as goodsId, "
                + "g.name as goodsName, g.cover as goodsCover, oi.price, oi.amount "
                + "from orderitem oi join `order` o on o.id=oi.order_id "
                + "left join goods g on g.id=oi.goods_id "
                + "where o.user_id=? and o.status<>0 order by o.datetime desc, oi.id desc limit ?";
        return r.query(sql, new BeanListHandler<PurchaseItem>(PurchaseItem.class), userId, limit);
    }

    /** 后台总览：普通会员累计订单数 */
    public int selectNormalUserOrderCount() throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select count(*) from `order` o join user u on u.id=o.user_id where u.isadmin=0 and o.status<>0";
        Long n = r.query(sql, new ScalarHandler<Long>());
        return n == null ? 0 : n.intValue();
    }

    /** 后台总览：普通会员累计消费金额 */
    public float selectNormalUserTotalSpend() throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select ifnull(sum(o.total),0) from `order` o join user u on u.id=o.user_id where u.isadmin=0 and o.status<>0";
        Object value = r.query(sql, new ScalarHandler<Object>());
        if (value == null) {
            return 0f;
        }
        return Float.parseFloat(value.toString());
    }

    /**
     * 后台取消普通会员订单：事务内校验归属、回补库存并标记订单为已取消(status=0)。
     * 只有属于指定用户且尚未取消/完成的订单可取消。
     */
    public boolean cancelOrder(int orderId, int userId) throws SQLException {
        Connection conn = DataSourceUtils.getConnection();
        try {
            conn.setAutoCommit(false);
            QueryRunner r = new QueryRunner();
            Order order = r.query(conn,
                    "select id,status,user_id as userId from `order` where id=? for update",
                    new BeanHandler<Order>(Order.class), orderId);
            if (order == null || order.getUserId() != userId
                    || order.getStatus() == 0 || order.getStatus() == 4) {
                conn.rollback();
                return false;
            }
            List<Map<String, Object>> items = r.query(conn,
                    "select goods_id,amount from orderitem where order_id=?",
                    new MapListHandler(), orderId);
            for (Map<String, Object> item : items) {
                Object goodsId = item.get("goods_id");
                Object amount = item.get("amount");
                if (goodsId == null || amount == null) {
                    continue;
                }
                r.update(conn, "update goods set stock=stock+? where id=?",
                        Integer.parseInt(amount.toString()), Integer.parseInt(goodsId.toString()));
            }
            r.update(conn, "update `order` set status=0, refunded=1 where id=?", orderId);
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
