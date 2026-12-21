<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${empty t.name ? '全部商品' : t.name} - 蛋糕工坊</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
    <script src="${ctx}/js/layer.js"></script>
    <script src="${ctx}/js/cart.js"></script>
    <style>
    /* 商品货架页专属样式（sl- 前缀），与首页落地页风格区分，内联防缓存 */
    .sl-wrap{max-width:1200px;margin:0 auto;padding:0 24px}
    .sl-head{background:#faf9f7;border-bottom:1px solid #eae5df;position:relative;overflow:hidden}
    .sl-head:after{display:none}
    .sl-head .sl-wrap{display:flex;align-items:center;justify-content:space-between;padding-top:26px;padding-bottom:24px;position:relative;z-index:1;flex-wrap:wrap;gap:18px}
    .sl-title .crumb{font-size:12px;color:#9a9a9a;margin-bottom:12px;letter-spacing:1px}
    .sl-title .crumb a:hover{color:#684029}
    .sl-title h1{font-family:"Songti SC","Noto Serif SC",Georgia,serif;font-size:32px;font-weight:400;color:#684029;margin:0 0 8px;letter-spacing:4px}
    .sl-title .sub{font-size:12px;color:#9a9a9a;letter-spacing:2px}
    .sl-stat{display:flex;gap:34px;text-align:center}
    .sl-stat .n{font-size:26px;font-weight:400;color:#684029;font-family:Georgia,serif;line-height:1}
    .sl-stat .t{font-size:11px;color:#9a9a9a;margin-top:7px;letter-spacing:2px}

    .sl-filter{background:#fff;border-bottom:1px solid #eae5df}
    .sl-filter .sl-wrap{display:flex;align-items:center;gap:18px;padding-top:16px;padding-bottom:16px;flex-wrap:wrap}
    .sl-flabel{font-size:13px;color:#918477;font-weight:600;white-space:nowrap}
    .sl-flabel .glyphicon{color:#b08a5e;margin-right:5px}
    .sl-chips{display:flex;gap:9px;flex-wrap:wrap}
    .sl-chip{display:inline-block;padding:7px 18px;border-radius:2px;font-size:13px;letter-spacing:1px;color:#8e7a68;background:#faf9f7;border:1px solid #eae5df;transition:all .2s}
    .sl-chip:hover{color:#684029;border-color:#d5bfa7}
    .sl-chip.active{background:#684029;color:#fff;box-shadow:none;border-color:#684029}

    .sl-toolbar{display:flex;align-items:center;justify-content:space-between;padding:20px 0 6px;flex-wrap:wrap;gap:12px}
    .sl-count{font-size:13px;color:#918477}
    .sl-count b{color:#5d4b33;font-size:15px}
    .sl-sorts{display:flex;gap:6px;align-items:center}
    .sl-sorts .lbl{font-size:12px;color:#918477;margin-right:4px}
    .sl-sort{padding:6px 14px;font-size:12px;letter-spacing:1px;color:#7a6b59;border:1px solid #eae5df;background:#fff;border-radius:2px;cursor:pointer;transition:all .2s}
    .sl-sort:hover{border-color:#d5bfa7;color:#684029}
    .sl-sort.active{color:#684029;border-color:#684029;font-weight:600}

    .sl-shelf{display:grid;grid-template-columns:repeat(4,1fr);gap:18px;padding:14px 0 30px}
    .sl-card{background:#fff;border:1px solid #eae5df;border-radius:0;overflow:hidden;transition:transform .25s,box-shadow .25s,border-color .25s;position:relative}
    .sl-card:hover{transform:translateY(-4px);box-shadow:0 8px 24px rgba(68,40,24,.10);border-color:#d5bfa7}
    .sl-pic{position:relative;height:230px;overflow:hidden;background:#f6f3ef;display:block}
    .sl-pic img{width:100%;height:100%;object-fit:cover;display:block;transition:transform .4s}
    .sl-card:hover .sl-pic img{transform:scale(1.06)}
    .sl-corner{position:absolute;top:0;left:0;padding:6px 13px;border-radius:0;font-size:10px;color:#fff;letter-spacing:2px;box-shadow:none}
    .sl-corner.hot{background:#684029}
    .sl-corner.new{background:#b08a5e}
    .sl-corner.soldout{background:rgba(68,40,24,.85)}
    .sl-quick{position:absolute;right:12px;bottom:12px;width:40px;height:40px;border-radius:2px;background:#fff;color:#684029;display:flex;align-items:center;justify-content:center;box-shadow:0 3px 10px rgba(0,0,0,.15);opacity:0;transform:translateY(8px);transition:all .25s;cursor:pointer;font-size:16px;padding-top:11px}
    .sl-card:hover .sl-quick{opacity:1;transform:translateY(0)}
    .sl-info{padding:15px 15px 16px}
    .sl-cat{display:inline-block;font-size:10px;color:#b08a5e;border:1px solid #d5bfa7;border-radius:2px;padding:3px 9px;margin-bottom:10px;letter-spacing:1px;background:#faf6f1}
    .sl-name{font-family:"Songti SC","Noto Serif SC",serif;font-size:16px;font-weight:400;color:#684029;margin:0 0 10px;line-height:1.5;height:48px;overflow:hidden;letter-spacing:1px}
    .sl-name a{color:#684029}
    .sl-desc{font-size:12px;color:#9a9a9a;line-height:1.7;height:40px;overflow:hidden;margin:0 0 14px;letter-spacing:.5px}
    .sl-price-row{display:flex;align-items:baseline;justify-content:space-between;margin-bottom:12px}
    .sl-price{color:#a83c30;font-size:23px;font-weight:400;font-family:Arial,sans-serif}
    .sl-price small{font-size:13px;font-weight:600}
    .sl-stock{font-size:11px;color:#b0a192}
    .sl-promise{display:flex;gap:6px;flex-wrap:wrap;margin-bottom:13px}
    .sl-promise span{font-size:10px;color:#8a7a68;background:#faf8f5;padding:3px 7px;border-radius:2px}
    .sl-add{display:block;width:100%;border:0;border-radius:0;background:#684029;color:#fff;font-size:13px;font-weight:400;padding:11px 0;cursor:pointer;transition:all .2s;letter-spacing:2px;text-align:center}
    .sl-add:hover{background:#442818;box-shadow:none;color:#fff}
    .sl-add.disabled{background:#d8d2cb;cursor:not-allowed;box-shadow:none}
    .sl-empty{padding:70px 20px;text-align:center;background:#fff;border:1px dashed #efe3d6;border-radius:10px;color:#918477;grid-column:1/-1}
    .sl-empty .glyphicon{font-size:44px;color:#dfcdbb;margin-bottom:14px}
    .pager-wrap{text-align:center;margin:10px 0 40px}
    @media(max-width:991px){.sl-shelf{grid-template-columns:repeat(3,1fr)}.sl-stat{display:none}}
    @media(max-width:767px){.sl-shelf{grid-template-columns:repeat(2,1fr);gap:12px}.sl-pic{height:160px}.sl-title h1{font-size:24px}}
    </style>
</head>
<body>
<jsp:include page="/header.jsp"/>

<div class="sl-head">
    <div class="sl-wrap">
        <div class="sl-title">
            <div class="crumb"><a href="${ctx}/index.jsp">首页</a> / ${empty t.name ? '全部商品' : t.name}</div>
            <h1>${empty t.name ? '全部商品' : t.name}</h1>
            <div class="sub">THE COLLECTION · 每一款，都是用心烘焙的甜蜜作品</div>
        </div>
        <div class="sl-stat">
            <div><div class="n">${p.totalCount}</div><div class="t">在售单品</div></div>
            <div><div class="n">${typeList.size()}</div><div class="t">精选分类</div></div>
            <div><div class="n">100%</div><div class="t">当日现做</div></div>
        </div>
    </div>
</div>

<div class="sl-filter">
    <div class="sl-wrap">
        <span class="sl-flabel"><span class="glyphicon glyphicon-th"></span>按分类</span>
        <div class="sl-chips">
            <a href="${ctx}/goods_list" class="sl-chip ${id == 0 || id == '0' ? 'active' : ''}">全部商品</a>
            <c:forEach items="${typeList}" var="tp">
                <a href="${ctx}/goods_list?typeid=${tp.id}" class="sl-chip ${id == tp.id ? 'active' : ''}">${tp.name}</a>
            </c:forEach>
        </div>
    </div>
</div>

<div class="sl-wrap">
    <div class="sl-toolbar">
        <div class="sl-count">为您找到 <b>${p.totalCount}</b> 款甜蜜好物</div>
        <div class="sl-sorts">
            <span class="lbl">排序</span>
            <span class="sl-sort active" data-sort="default">综合</span>
            <span class="sl-sort" data-sort="priceAsc">价格 ↑</span>
            <span class="sl-sort" data-sort="priceDesc">价格 ↓</span>
            <span class="sl-sort" data-sort="newest">最新</span>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty p.list}">
            <div class="sl-shelf"><div class="sl-empty">
                <div class="glyphicon glyphicon-shopping-cart"></div>
                <p>这里还没有商品，去别处逛逛吧～</p>
                <a href="${ctx}/goods_list" class="btn btn-cocoa">全部商品</a>
            </div></div>
        </c:when>
        <c:otherwise>
            <jsp:include page="/_goods_shelf.jsp"/>
        </c:otherwise>
    </c:choose>

    <c:if test="${not empty p.list}">
        <c:set var="pagerUrl" value="${ctx}/goods_list"/>
        <c:set var="pagerExtra" value="typeid=${id}&"/>
        <div class="pager-wrap">
            <jsp:include page="/_pager.jsp"/>
        </div>
    </c:if>
</div>

<script>
$(function () {
    var $shelf = $('.sl-shelf');
    $shelf.children('.sl-card').each(function (i) { $(this).attr('data-order', i); });
    $('.sl-sort').on('click', function () {
        var mode = $(this).data('sort');
        $('.sl-sort').removeClass('active');
        $(this).addClass('active');
        var cards = $shelf.children('.sl-card').get();
        cards.sort(function (a, b) {
            var pa = parseFloat($(a).data('price')), pb = parseFloat($(b).data('price'));
            var oa = parseInt($(a).attr('data-order')), ob = parseInt($(b).attr('data-order'));
            if (mode === 'priceAsc') return pa - pb;
            if (mode === 'priceDesc') return pb - pa;
            if (mode === 'newest') return parseInt($(b).data('id')) - parseInt($(a).data('id'));
            return oa - ob;
        });
        $.each(cards, function (_, c) { $shelf.append(c); });
    });
});
</script>

<jsp:include page="/footer.jsp"/>
</body>
</html>
