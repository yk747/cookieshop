package service;

import DBUtils.DataSourceUtils;
import dao.OrderDao;
import model.Goods;
import model.Order;
import model.OrderItem;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

public class OrderService {
    private OrderDao oDao = new OrderDao();

    /**
     * 进阶层-类别三：基本事务控制。
     * 提交订单包含多条 SQL（订单表 + 订单明细表 + 库存更新），
     * 使用同一个 Connection 手动 setAutoCommit(false) / commit() / rollback()，
     * 保证“订单与库存要么全部成功，要么全部失败”。
     */
    public int submit(Order o) {
        Connection conn = null;
        try {
            conn = DataSourceUtils.getConnection();
            conn.setAutoCommit(false);

            int orderId = oDao.insertOrder(o, conn);
            if (orderId == 0) {
                throw new SQLException("写入订单失败");
            }
            for (OrderItem item : o.getItemMap().values()) {
                Goods goods = item.getGoods();
                if (goods == null || goods.getStock() < item.getAmount()) {
                    throw new SQLException("商品库存不足，订单已回滚");
                }
                oDao.insertOrderItem(item, orderId, conn);
                oDao.updateStock(conn, goods.getId(), goods.getStock() - item.getAmount());
            }

            conn.commit();
            return orderId;
        } catch (Exception e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ignored) {
                }
            }
            return 0;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                } catch (SQLException ignored) {
                }
                try {
                    conn.close();
                } catch (SQLException ignored) {
                }
            }
        }
    }

    /** 个人中心：用户订单总数 */
    public int countOrdersByUser(int userId) {
        try {
            return oDao.selectOrderCountByUser(userId);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }

    /** 个人中心：用户累计消费 */
    public float sumOrdersByUser(int userId) {
        try {
            return oDao.selectOrderTotalByUser(userId);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0f;
        }
    }

    /** 个人中心：最近订单 */
    public List<Order> recentOrdersByUser(int userId, int limit) {
        try {
            return oDao.selectOrdersByUser(userId, limit);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    /** 个人中心：被取消并已退款的订单 */
    public List<Order> refundOrdersByUser(int userId, int limit) {
        try {
            return oDao.selectRefundOrdersByUser(userId, limit);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    /** 个人中心：退款笔数 */
    public int countRefundsByUser(int userId) {
        try {
            return oDao.selectRefundCountByUser(userId);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }

    /** 个人中心：累计退款金额 */
    public float sumRefundsByUser(int userId) {
        try {
            return oDao.selectRefundTotalByUser(userId);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0f;
        }
    }

    /** 个人中心：删除（隐藏）已取消的订单记录 */
    public boolean hideCanceledOrder(int orderId, int userId) {
        try {
            return oDao.hideCanceledOrder(orderId, userId) > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
