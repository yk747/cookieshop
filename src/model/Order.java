package model;

import DBUtils.PriceUtils;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/**
 * 既作为会话中的购物车对象使用，也直接对应数据库 `order` 表的一行记录。
 */
public class Order {
    private Map<Integer, OrderItem> itemMap = new HashMap<Integer, OrderItem>();
    private float total = 0f;
    private int amount = 0;

    // 以下字段对应 `order` 表
    private int id;
    private int status;
    private boolean refunded;
    private boolean userDeleted;
    private int paytype;
    private String name;
    private String phone;
    private String address;
    private Date datetime;
    private int userId;

    public Map<Integer, OrderItem> getItemMap() {
        return itemMap;
    }

    public void setItemMap(Map<Integer, OrderItem> itemMap) {
        this.itemMap = itemMap;
    }

    public float getTotal() {
        return total;
    }

    public void setTotal(float total) {
        this.total = total;
    }

    public int getAmount() {
        return amount;
    }

    public void setAmount(int amount) {
        this.amount = amount;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public boolean isRefunded() {
        return refunded;
    }

    public void setRefunded(boolean refunded) {
        this.refunded = refunded;
    }

    public boolean isUserDeleted() {
        return userDeleted;
    }

    public void setUserDeleted(boolean userDeleted) {
        this.userDeleted = userDeleted;
    }

    public int getPaytype() {
        return paytype;
    }

    public void setPaytype(int paytype) {
        this.paytype = paytype;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public Date getDatetime() {
        return datetime;
    }

    public void setDatetime(Date datetime) {
        this.datetime = datetime;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    /** 个人中心展示用：规避部分课程环境 JSTL fmt 不生效的问题 */
    public String getTotalText() {
        return String.format(Locale.CHINA, "%.2f", total);
    }

    public String getDatetimeText() {
        return datetime == null ? "" : new SimpleDateFormat("yyyy-MM-dd HH:mm").format(datetime);
    }

    public boolean isEmpty() {
        return itemMap == null || itemMap.isEmpty();
    }

    public void addGoods(Goods g) {
        if (itemMap.containsKey(g.getId())) {
            OrderItem item = itemMap.get(g.getId());
            item.setAmount(item.getAmount() + 1);
        } else {
            OrderItem item = new OrderItem(g.getPrice(), 1, g, this);
            itemMap.put(g.getId(), item);
        }
        amount++;
        total = PriceUtils.add(total, g.getPrice());
    }

    public void lessen(int goodsid) {
        OrderItem item = itemMap.get(goodsid);
        if (item == null) {
            return;
        }
        if (item.getAmount() > 1) {
            item.setAmount(item.getAmount() - 1);
        } else {
            itemMap.remove(goodsid);
        }
        amount--;
        if (amount < 0) {
            amount = 0;
        }
        total = PriceUtils.subtract(total, item.getPrice());
        if (total < 0) {
            total = 0f;
        }
    }

    public void delete(int goodsid) {
        OrderItem item = itemMap.get(goodsid);
        if (item != null) {
            total = PriceUtils.subtract(total, item.getAmount() * item.getPrice());
            amount -= item.getAmount();
            if (amount < 0) {
                amount = 0;
            }
            if (total < 0) {
                total = 0f;
            }
            itemMap.remove(goodsid);
        }
    }
}
