<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>我的购物车 - 蛋糕工坊</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
    <script src="${ctx}/js/layer.js"></script>
    <script src="${ctx}/js/cart.js"></script>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container">
    <div class="page-banner">
        <h1>我的购物车</h1>
        <div class="banner-line"></div>
        <ol class="breadcrumb">
            <li><a href="${ctx}/index.jsp">首页</a></li>
            <li class="active">购物车</li>
        </ol>
    </div>

    <c:choose>
        <c:when test="${empty sessionScope.order or empty sessionScope.order.itemMap}">
            <div class="ux-empty ux-reveal">
                <div class="ux-art">
                    <span class="ux-spark s1">✦</span><span class="ux-spark s2">✧</span><span class="ux-spark s3">✦</span>
                    <span class="ux-art-emoji">🧺</span>
                </div>
                <h3>购物车还是空的</h3>
                <p>先去逛逛吧，挑几款喜欢的蛋糕带回家～</p>
                <a href="${ctx}/goods_list" class="btn btn-cocoa">去挑选蛋糕</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="cart-wrap ux-reveal">
                <table class="table cart-table">
                    <thead>
                    <tr>
                        <th width="44%">商品信息</th>
                        <th width="15%">单价</th>
                        <th width="21%">数量</th>
                        <th width="14%">小计</th>
                        <th width="11%" class="text-center">操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${sessionScope.order.itemMap}" var="item">
                        <tr>
                            <td>
                                <div class="cart-goods">
                                    <c:choose>
                                        <c:when test="${not empty item.value.goods.cover}">
                                            <img src="${ctx}${item.value.goods.cover}" alt="${item.value.goods.name}">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${ctx}/images/slid.jpg" alt="${item.value.goods.name}">
                                        </c:otherwise>
                                    </c:choose>
                                    <a href="${ctx}/goods_detail?id=${item.key}">${item.value.goods.name}</a>
                                </div>
                            </td>
                            <td>￥<fmt:formatNumber value="${item.value.price}" pattern="#0.00"/></td>
                            <td>
                                <div class="qty-box">
                                    <a href="javascript:lessen(${item.key});" title="减少">－</a>
                                    <span>${item.value.amount}</span>
                                    <a href="javascript:buy(${item.key});" title="增加">＋</a>
                                </div>
                            </td>
                            <td class="text-danger">
                                ￥<fmt:formatNumber value="${item.value.price * item.value.amount}" pattern="#0.00"/>
                            </td>
                            <td class="text-center">
                                <a href="javascript:deletes(${item.key});" class="btn btn-sm btn-outline">移除</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>

                <div class="row">
                    <div class="col-sm-8" style="padding-top:14px">
                        <a href="${ctx}/goods_list" class="btn btn-outline">‹ 继续购物</a>
                    </div>
                    <div class="col-sm-4">
                        <div class="cart-deal">
                            <p style="color:var(--muted);font-size:13px;margin-bottom:6px">
                                共 <b style="color:var(--cocoa)">${sessionScope.order.amount}</b> 件商品，合计
                            </p>
                            <p style="margin-bottom:14px">
                                <span class="sum">￥<fmt:formatNumber value="${sessionScope.order.total}" pattern="#0.00"/></span>
                            </p>
                            <c:choose>
                                <c:when test="${empty sessionScope.user}">
                                    <p class="cart-login-tip">您尚未登录，登录后即可提交订单</p>
                                    <a href="${ctx}/user_login.jsp?redirect=${ctx}/order_submit" class="btn btn-cocoa btn-lg btn-block">登录后结算</a>
                                </c:when>
                                <c:otherwise>
                                    <a href="${ctx}/order_submit" class="btn btn-cocoa btn-lg btn-block">提交订单 ›</a>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
