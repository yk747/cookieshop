package model;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** 后台用户管理列表视图：用户信息 + 订单/消费汇总 */
public class AdminUserView extends User {
    private int orderCount;
    private float totalSpend;
    private Date lastOrderTime;

    public int getOrderCount() {
        return orderCount;
    }

    public void setOrderCount(int orderCount) {
        this.orderCount = orderCount;
    }

    public float getTotalSpend() {
        return totalSpend;
    }

    public void setTotalSpend(float totalSpend) {
        this.totalSpend = totalSpend;
    }

    public Date getLastOrderTime() {
        return lastOrderTime;
    }

    public void setLastOrderTime(Date lastOrderTime) {
        this.lastOrderTime = lastOrderTime;
    }

    public String getTotalSpendText() {
        return String.format(Locale.CHINA, "%.2f", totalSpend);
    }

    public String getLastOrderText() {
        return lastOrderTime == null ? "暂无下单"
                : new SimpleDateFormat("yyyy-MM-dd HH:mm").format(lastOrderTime);
    }

    public String getNameText() {
        String name = getName();
        return name == null || name.trim().isEmpty() ? "未填写" : name;
    }

    public String getPhoneText() {
        String phone = getPhone();
        return phone == null || phone.trim().isEmpty() ? "未填写" : phone;
    }
}
