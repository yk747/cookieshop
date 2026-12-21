<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<div class="site-footer">
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <h5>关于蛋糕工坊</h5>
                <p>坚持每日现做，选用优质奶油与当季水果，用心烘焙每一份甜蜜。</p>
            </div>
            <div class="col-md-4">
                <h5>支付方式</h5>
                <div class="pay-icons">
                    <img src="${ctx}/images/wechat.jpg" alt="微信支付">
                    <img src="${ctx}/images/alipay.jpg" alt="支付宝">
                    <img src="${ctx}/images/offline.jpg" alt="货到付款">
                </div>
                <ul class="list-unstyled" style="margin-top:12px">
                    <li>支持微信、支付宝与货到付款</li>
                    <li>当日下单，次日送达</li>
                </ul>
            </div>
            <div class="col-md-4">
                <h5>联系我们</h5>
                <ul class="list-unstyled">
                    <li>客服电话：400-123-4567</li>
                    <li>服务时间：09:00 - 21:00</li>
                    <li>门店地址：甜品街 168 号</li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p style="margin:0 0 6px">&copy; 2026 蛋糕工坊 &nbsp;|&nbsp; 用心烘焙每一天</p>
            <p style="margin:0;color:#8f7c68">用心烘焙 · 当日现做 · 新鲜直达</p>
        </div>
    </div>
</div>
<script src="${ctx}/js/ux.js?v=3"></script>
