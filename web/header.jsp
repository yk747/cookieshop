<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- 导航样式内联，避免浏览器缓存旧 app.css 导致搜索框变回方形默认样式 --%>
<style>
.site-header .container { display: flex; align-items: center; min-height: 64px; }
.site-header .navbar-header { float: none !important; flex: 0 0 auto; }
.site-header .navbar-brand {
    display: flex; align-items: center; height: 64px !important;
    padding: 0 18px 0 0 !important; margin: 0 !important;
    line-height: 1 !important; font-size: 19px; font-weight: 600; color: #684029; letter-spacing: 3px;
}
.site-header .brand-mark {
    display: inline-flex; align-items: center; justify-content: center;
    width: 28px; height: 28px; margin-right: 10px;
    border-radius: 2px; background: #684029; color: #fff; font-size: 14px;
}
.site-header .navbar-collapse {
    display: flex !important; align-items: center; flex: 1 1 auto;
    float: none !important; margin: 0 !important; padding: 0 !important;
}
.site-header .navbar-nav { display: flex !important; align-items: center; float: none !important; margin: 0 !important; }
.site-header .navbar-nav > li { float: none !important; }
.site-header .nav > li > a { padding: 22px 13px !important; font-size: 13px; letter-spacing: 1.5px; color: #684029; }
/* 搜索框：21cake 极简方块 + 深棕按钮，整行垂直居中 */
.site-header .nav-search { float: none !important; margin: 0 0 0 20px !important; padding: 0 !important; }
.site-header .nav-search-box {
    display: flex !important; align-items: center !important;
    width: 250px; height: 36px; border: 1px solid #eae5df;
    border-radius: 2px; background: #faf9f7; overflow: hidden;
}
.site-header .nav-search-icon { padding-left: 12px !important; color: #b08a5e; font-size: 13px; }
.site-header .nav-search-box input {
    flex: 1 1 0 !important; min-width: 0; height: 100% !important;
    border: 0 !important; outline: 0 !important; box-shadow: none !important;
    background: transparent !important; padding: 0 10px !important; font-size: 13px; color: #282828;
}
.site-header .nav-search-btn {
    flex: 0 0 auto !important; white-space: nowrap !important; min-width: 62px;
    height: 100% !important; padding: 0 16px !important; border: 0 !important;
    border-radius: 0 !important;
    background: #684029 !important; color: #fff !important; font-size: 13px; letter-spacing: 2px;
}
.site-header .navbar-right { float: none !important; margin: 0 0 0 auto !important; }
.site-header .badge-cart { margin-left: 4px; background: #684029; color: #fff; border-radius: 2px; }
@media (max-width: 767px) {
    .site-header .container { flex-wrap: wrap; }
    .site-header .navbar-collapse { display: none !important; flex-basis: 100%; flex-wrap: wrap; }
    .site-header .navbar-collapse.in { display: flex !important; }
    .site-header .navbar-right { margin-left: 0 !important; }
    .site-header .nav-search-box { width: 100%; }
}
/* 所有提示框 3 秒后自动收起（内联样式，避免 JS/CSS 缓存导致提示不消失） */
.alert, .uc-alert, .au-alert, .ud-alert {
    max-height: 200px;
    animation: csAlertAutoHide 3s ease forwards;
}
@keyframes csAlertAutoHide {
    0%, 70% { opacity: 1; max-height: 200px; }
    100% { opacity: 0; max-height: 0; margin-top: 0; margin-bottom: 0;
           padding-top: 0; padding-bottom: 0; border-width: 0; overflow: hidden; }
}
</style>

<nav class="navbar navbar-default site-header navbar-fixed-top" role="navigation">
    <div class="container">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#main-nav">
                <span class="sr-only">切换导航</span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
            </button>
            <a class="navbar-brand" href="${ctx}/index.jsp">
                <span class="brand-mark">C</span>蛋糕工坊
            </a>
        </div>
        <div class="collapse navbar-collapse" id="main-nav">
            <ul class="nav navbar-nav">
                <li><a href="${ctx}/index.jsp">首页</a></li>
                <li><a href="${ctx}/goods_list">全部商品</a></li>
                <li class="dropdown">
                    <a href="#" class="dropdown-toggle" data-toggle="dropdown">商品分类 <b class="caret"></b></a>
                    <ul class="dropdown-menu">
                        <li><a href="${ctx}/goods_list">全部系列</a></li>
                        <li role="separator" class="divider"></li>
                        <c:forEach items="${typeList}" var="t">
                            <li><a href="${ctx}/goods_list?typeid=${t.id}">${t.name}</a></li>
                        </c:forEach>
                    </ul>
                </li>
            </ul>
            <form class="nav-search" action="${ctx}/goods_search" role="search">
                <div class="nav-search-box">
                    <span class="glyphicon glyphicon-search nav-search-icon"></span>
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="搜索蛋糕、甜点…" aria-label="搜索商品">
                    <button type="submit" class="nav-search-btn">搜索</button>
                </div>
            </form>
            <ul class="nav navbar-nav navbar-right">
                <li>
                    <a href="${ctx}/goods_cart.jsp">
                        <span class="glyphicon glyphicon-shopping-cart"></span> 购物车
                        <c:if test="${not empty sessionScope.order and not empty sessionScope.order.itemMap}">
                            <span class="badge badge-cart">${sessionScope.order.amount}</span>
                        </c:if>
                    </a>
                </li>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="dropdown">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                                <span class="glyphicon glyphicon-user"></span>
                                ${sessionScope.user.username}
                                <b class="caret"></b>
                            </a>
                            <ul class="dropdown-menu">
                                <li><a href="${ctx}/user_center">个人中心</a></li>
                                <li><a href="${ctx}/goods_cart.jsp">我的购物车</a></li>
                                <c:if test="${sessionScope.user.isadmin}">
                                    <li role="separator" class="divider"></li>
                                    <li><a href="${ctx}/admin/goods_manage">商品管理</a></li>
                                    <li><a href="${ctx}/admin/user_manage">用户管理</a></li>
                                    <li><a href="${ctx}/admin/file_upload.jsp">文件上传下载</a></li>
                                </c:if>
                                <li role="separator" class="divider"></li>
                                <li><a href="${ctx}/user_logout">退出登录</a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="${ctx}/user_login.jsp">登录</a></li>
                        <li><a href="${ctx}/user_register.jsp">注册</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>
