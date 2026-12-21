package model;

/** 后台用户详情中的已购商品明细 */
public class PurchaseItem {
    private int id;
    private int orderId;
    private int goodsId;
    private String goodsName;
    private String goodsCover;
    private float price;
    private int amount;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getGoodsId() {
        return goodsId;
    }

    public void setGoodsId(int goodsId) {
        this.goodsId = goodsId;
    }

    public String getGoodsName() {
        return goodsName;
    }

    public void setGoodsName(String goodsName) {
        this.goodsName = goodsName;
    }

    public String getGoodsCover() {
        return goodsCover;
    }

    public void setGoodsCover(String goodsCover) {
        this.goodsCover = goodsCover;
    }

    public float getPrice() {
        return price;
    }

    public void setPrice(float price) {
        this.price = price;
    }

    public int getAmount() {
        return amount;
    }

    public void setAmount(int amount) {
        this.amount = amount;
    }

    public float getSubtotal() {
        return price * amount;
    }

    public String getPriceText() {
        return String.format(java.util.Locale.CHINA, "%.2f", price);
    }

    public String getSubtotalText() {
        return String.format(java.util.Locale.CHINA, "%.2f", getSubtotal());
    }
}
