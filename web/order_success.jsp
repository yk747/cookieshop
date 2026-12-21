<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>下单成功 - 蛋糕工坊</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container">
    <div class="ux-success ux-reveal">
        <div class="ux-success-check">✓</div>
        <h2>下单成功，感谢你的信任！</h2>
        <p class="lead">甜蜜正在路上，我们会尽快为你安排新鲜现做与配送</p>

        <div class="ux-order-card">
            <div class="row-line">订单编号：<b>#${orderId}</b></div>
            <div class="row-line">订单金额：<b class="amt">￥${total}</b></div>
            <div class="row-line">订单状态：<b>已提交，等待制作</b></div>
        </div>

        <div class="ux-timeline">
            <div class="ux-tl-step done"><span class="dot"></span>提交订单</div>
            <div class="ux-tl-step active"><span class="dot"></span>商家接单</div>
            <div class="ux-tl-step"><span class="dot"></span>现做烘焙</div>
            <div class="ux-tl-step"><span class="dot"></span>配送到家</div>
        </div>

        <div>
            <a href="${ctx}/goods_list" class="btn btn-cocoa btn-lg">继续逛逛</a>
            <a href="${ctx}/goods_cart.jsp" class="btn btn-outline btn-lg">查看购物车</a>
        </div>
        <p style="color:var(--muted);font-size:12px;margin:24px 0 0">如有疑问，可拨打客服电话 400-123-4567</p>
    </div>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
