<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<div class="sl-shelf">
    <c:forEach items="${p.list}" var="g">
        <c:set var="slCat" value="精选甜点"/>
        <c:choose>
            <c:when test="${g.typeid == 1}"><c:set var="slCat" value="奶油蛋糕"/></c:when>
            <c:when test="${g.typeid == 2}"><c:set var="slCat" value="慕斯蛋糕"/></c:when>
            <c:when test="${g.typeid == 3}"><c:set var="slCat" value="生日蛋糕"/></c:when>
            <c:when test="${g.typeid == 4}"><c:set var="slCat" value="巧克力系列"/></c:when>
            <c:when test="${g.typeid == 5}"><c:set var="slCat" value="甜点小食"/></c:when>
            <c:when test="${g.typeid == 6}"><c:set var="slCat" value="手工曲奇"/></c:when>
            <c:when test="${g.typeid == 7}"><c:set var="slCat" value="纸杯蛋糕"/></c:when>
        </c:choose>
        <div class="sl-card" data-price="${g.price}" data-id="${g.id}">
            <a class="sl-pic" href="${ctx}/goods_detail?id=${g.id}">
                <c:choose>
                    <c:when test="${not empty g.cover}">
                        <img src="${ctx}${g.cover}" alt="${g.name}" loading="lazy">
                    </c:when>
                    <c:otherwise>
                        <img src="${ctx}/images/slid.jpg" alt="${g.name}" loading="lazy">
                    </c:otherwise>
                </c:choose>
                <c:choose>
                    <c:when test="${g.stock <= 0}">
                        <span class="sl-corner soldout">已售罄</span>
                    </c:when>
                    <c:when test="${g.typeid == 3}">
                        <span class="sl-corner hot">招牌定制</span>
                    </c:when>
                    <c:when test="${g.price >= 150}">
                        <span class="sl-corner hot">人气热卖</span>
                    </c:when>
                    <c:when test="${g.price < 60}">
                        <span class="sl-corner new">轻盈小点</span>
                    </c:when>
                    <c:otherwise>
                        <span class="sl-corner new">匠心推荐</span>
                    </c:otherwise>
                </c:choose>
                <c:if test="${g.stock > 0}">
                    <span class="sl-quick glyphicon glyphicon-shopping-cart" onclick="buy(${g.id});return false;" title="加入购物车"></span>
                </c:if>
            </a>
            <div class="sl-info">
                <span class="sl-cat">${slCat}</span>
                <h3 class="sl-name"><a href="${ctx}/goods_detail?id=${g.id}">${g.name}</a></h3>
                <p class="sl-desc">${g.intro}</p>
                <div class="sl-price-row">
                    <span class="sl-price"><small>¥</small>${g.price.intValue()}</span>
                    <span class="sl-stock">${g.stock > 0 ? '库存 '.concat(g.stock).concat(' 件') : '暂时缺货'}</span>
                </div>
                <div class="sl-promise">
                    <c:choose>
                        <c:when test="${g.typeid == 3}"><span>✓ 当日现做</span><span>✓ 支持定制</span><span>✓ 精美包装</span></c:when>
                        <c:when test="${g.typeid == 2 || g.typeid == 4}"><span>✓ 当日现做</span><span>✓ 冷链配送</span><span>✓ 新鲜食材</span></c:when>
                        <c:otherwise><span>✓ 当日现做</span><span>✓ 新鲜食材</span><span>✓ 下午茶点</span></c:otherwise>
                    </c:choose>
                </div>
                <c:choose>
                    <c:when test="${g.stock > 0}">
                        <a href="javascript:buy(${g.id});" class="sl-add"><span class="glyphicon glyphicon-shopping-cart"></span>加入购物车</a>
                    </c:when>
                    <c:otherwise>
                        <button type="button" class="sl-add disabled" disabled="disabled">暂时售罄</button>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </c:forEach>
</div>
