<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>搜索结果 - 蛋糕工坊</title>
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
        <h1>搜索结果</h1>
        <div class="banner-line"></div>
        <ol class="breadcrumb">
            <li><a href="${ctx}/index.jsp">首页</a></li>
            <li class="active">搜索「<span class="ux-hl">${param.keyword}</span>」</li>
        </ol>
    </div>

    <c:choose>
        <c:when test="${empty p.list}">
            <div class="ux-empty ux-reveal">
                <div class="ux-art">
                    <span class="ux-spark s1">✦</span><span class="ux-spark s2">✧</span><span class="ux-spark s3">✦</span>
                    <span class="ux-art-emoji">🔎</span>
                </div>
                <h3>没有找到相关商品</h3>
                <p>换个关键词试试，或浏览我们的全部甜蜜精选</p>
                <a href="${ctx}/goods_list" class="btn btn-cocoa">浏览全部商品</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="sl-result-tip" style="margin:4px 0 18px;color:var(--muted);font-size:14px">
                为你找到 <b style="color:var(--caramel);font-size:17px">${p.totalCount}</b> 款与「<span class="ux-hl">${param.keyword}</span>」相关的甜点
            </div>
            <jsp:include page="/_goods_grid.jsp"/>
            <c:set var="pagerUrl" value="${ctx}/goods_search"/>
            <c:set var="pagerExtra" value="keyword=${keyword}&"/>
            <div class="pager-wrap">
                <jsp:include page="/_pager.jsp"/>
            </div>
        </c:otherwise>
    </c:choose>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
