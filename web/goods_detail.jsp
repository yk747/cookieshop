<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${g.name} - 蛋糕工坊</title>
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
        <h1>商品详情</h1>
        <div class="banner-line"></div>
        <ol class="breadcrumb">
            <li><a href="${ctx}/index.jsp">首页</a></li>
            <li><a href="${ctx}/goods_list?typeid=${g.typeid}">同系列商品</a></li>
            <li class="active">${g.name}</li>
        </ol>
    </div>

    <div class="detail-wrap ux-reveal">
        <div class="row">
            <!-- 画廊 -->
            <div class="col-md-5">
                <div class="gallery-main" title="点击放大查看">
                    <c:choose>
                        <c:when test="${not empty g.cover}">
                            <img id="mainImg" src="${ctx}${g.cover}" alt="${g.name}">
                        </c:when>
                        <c:otherwise>
                            <img id="mainImg" src="${ctx}/images/slid.jpg" alt="${g.name}">
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="gallery-thumbs" style="margin-top:12px">
                    <c:if test="${not empty g.cover}">
                        <a class="thumb active" href="javascript:;" data-src="${ctx}${g.cover}">
                            <img src="${ctx}${g.cover}" alt="${g.name}"></a>
                    </c:if>
                    <c:if test="${not empty g.image1}">
                        <a class="thumb" href="javascript:;" data-src="${ctx}${g.image1}">
                            <img src="${ctx}${g.image1}" alt="${g.name}"></a>
                    </c:if>
                    <c:if test="${not empty g.image2}">
                        <a class="thumb" href="javascript:;" data-src="${ctx}${g.image2}">
                            <img src="${ctx}${g.image2}" alt="${g.name}"></a>
                    </c:if>
                </div>
                <p style="color:var(--muted);font-size:12px;margin-top:10px">点击上方图片可放大查看细节</p>
            </div>

            <!-- 信息 -->
            <div class="col-md-7">
                <div class="ux-pill orange" style="margin-bottom:10px">当日现做 · 新鲜直达</div>
                <h1 class="detail-title">${g.name}</h1>
                <div class="detail-price">
                    <span class="unit">￥</span><span class="price">${g.price.intValue()}</span>
                    <span class="ux-pill ${g.stock > 0 ? 'green' : 'red'}" style="margin-left:14px;vertical-align:middle">
                        <c:choose><c:when test="${g.stock > 0}">现货 ${g.stock} 件</c:when><c:otherwise>暂时售罄</c:otherwise></c:choose>
                    </span>
                </div>

                <div class="ux-detail-tags">
                    <span class="ux-tag"><b>✓</b> 精选食材</span>
                    <span class="ux-tag"><b>✓</b> 手工现做</span>
                    <span class="ux-tag"><b>✓</b> 精美包装</span>
                    <span class="ux-tag"><b>✓</b> 冷链配送</span>
                </div>

                <div class="detail-intro">${g.intro}</div>

                <p class="ux-spec-label">规格选择</p>
                <div class="ux-spec-row">
                    <span class="ux-spec active" data-spec="标准款">标准款</span>
                    <span class="ux-spec" data-spec="加量款">加量款</span>
                    <span class="ux-spec" data-spec="礼盒装">礼盒装</span>
                </div>

                <div class="ux-buy-row">
                    <div class="qty-box">
                        <a href="javascript:;" id="qtyMinus">－</a>
                        <span id="qtyVal">1</span>
                        <a href="javascript:;" id="qtyPlus">＋</a>
                    </div>
                    <c:choose>
                        <c:when test="${g.stock > 0}">
                            <a href="javascript:;" class="btn btn-cart btn-lg" onclick="addToCart()">加入购物车</a>
                            <a href="javascript:;" class="btn btn-cocoa btn-lg" onclick="buyNow()">立即购买</a>
                        </c:when>
                        <c:otherwise>
                            <button type="button" class="btn btn-lg btn-outline" disabled="disabled">暂时售罄</button>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div class="ux-svc">
                    <div><span class="ico">◕</span><b>当日现做</b>接单后手工制作</div>
                    <div><span class="ico">❄</span><b>冷链配送</b>全程锁鲜到家</div>
                    <div><span class="ico">✦</span><b>贴心售后</b>破损补发保障</div>
                </div>
            </div>
        </div>
    </div>

    <!-- 猜你喜欢 -->
    <c:if test="${not empty related}">
    <div class="also-like ux-reveal">
        <h3>猜你喜欢</h3>
        <div class="row goods-grid">
            <c:forEach items="${related}" var="r">
                <div class="col-md-3 col-sm-4 col-xs-6">
                    <div class="goods-card">
                        <a class="goods-thumb" href="${ctx}/goods_detail?id=${r.id}">
                            <c:choose>
                                <c:when test="${not empty r.cover}">
                                    <img src="${ctx}${r.cover}" alt="${r.name}" loading="lazy">
                                </c:when>
                                <c:otherwise>
                                    <img src="${ctx}/images/slid.jpg" alt="${r.name}" loading="lazy">
                                </c:otherwise>
                            </c:choose>
                        </a>
                        <div class="goods-body">
                            <h4 class="goods-name"><a href="${ctx}/goods_detail?id=${r.id}">${r.name}</a></h4>
                            <div class="goods-meta">
                                <span class="goods-price">￥${r.price.intValue()}</span>
                            </div>
                        </div>
                        <div class="goods-actions">
                            <c:choose>
                                <c:when test="${r.stock > 0}">
                                    <a href="javascript:buy(${r.id});" class="btn btn-cart btn-block">加入购物车</a>
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="btn btn-block btn-outline" disabled="disabled">已售罄</button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
    </c:if>
</div>
<jsp:include page="/footer.jsp"/>
<script>
    $(function () {
        var qty = 1;
        var stock = ${g.stock};
        $('#qtyMinus').on('click', function () {
            if (qty > 1) { qty--; $('#qtyVal').text(qty); }
        });
        $('#qtyPlus').on('click', function () {
            if (qty < stock) { qty++; $('#qtyVal').text(qty); }
            else if (typeof uxToast === 'function') uxToast('已达库存上限', 'warn');
        });
        $('.ux-spec').on('click', function () {
            $('.ux-spec').removeClass('active');
            $(this).addClass('active');
        });
        // 主图切换 + 点击放大
        $('.gallery-thumbs .thumb').on('click', function () {
            $('#mainImg').attr('src', $(this).data('src'));
            $('.gallery-thumbs .thumb').removeClass('active');
            $(this).addClass('active');
        });
        $('#mainImg').on('click', function () {
            window.open(this.src, '_blank');
        });

        function doAdd(cb) {
            var n = qty, ok = 0;
            function step() {
                $.post('${ctx}/goods_buy', {goodsid: ${g.id}}, function (data) {
                    if (data == 'ok') ok++;
                    n--;
                    if (n > 0) step();
                    else {
                        if (ok > 0) {
                            if (typeof uxToast === 'function') uxToast('已加入购物车 ' + ok + ' 件', 'ok');
                            if (cb) cb(); else setTimeout(function(){ location.reload(); }, 700);
                        } else if (typeof uxToast === 'function') uxToast('库存不足', 'warn');
                    }
                });
            }
            step();
        }
        window.addToCart = function () { doAdd(null); };
        window.buyNow = function () {
            doAdd(function () { location.href = '${ctx}/goods_cart.jsp'; });
        };
    });
</script>
</body>
</html>
