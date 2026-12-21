<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:choose>
    <c:when test="${empty p.list}">
        <div class="ux-empty">
            <div class="ux-art">
                <span class="ux-spark s1">✦</span><span class="ux-spark s2">✧</span><span class="ux-spark s3">✦</span>
                <span class="ux-art-emoji">🧁</span>
            </div>
            <h3>这里还没有商品</h3>
            <p>去别处逛逛，发现更多甜蜜吧～</p>
            <a href="${ctx}/goods_list" class="btn btn-cocoa">全部商品</a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="row goods-grid">
            <c:forEach items="${p.list}" var="g">
                <div class="col-md-3 col-sm-4 col-xs-6">
                    <div class="goods-card">
                        <a class="goods-thumb" href="${ctx}/goods_detail?id=${g.id}">
                            <c:choose>
                                <c:when test="${not empty g.cover}">
                                    <img src="${ctx}${g.cover}" alt="${g.name}" loading="lazy">
                                </c:when>
                                <c:otherwise>
                                    <img src="${ctx}/images/slid.jpg" alt="${g.name}" loading="lazy">
                                </c:otherwise>
                            </c:choose>
                            <c:if test="${g.stock <= 0}">
                                <span class="tag-soldout">已售罄</span>
                            </c:if>
                        </a>
                        <div class="goods-body">
                            <h4 class="goods-name">
                                <a href="${ctx}/goods_detail?id=${g.id}">${g.name}</a>
                            </h4>
                            <p class="goods-intro">${g.intro}</p>
                            <div class="goods-meta">
                                <span class="goods-price">￥${g.price}</span>
                                <span class="goods-stock">库存 ${g.stock}</span>
                            </div>
                        </div>
                        <div class="goods-actions">
                            <c:choose>
                                <c:when test="${g.stock > 0}">
                                    <a href="javascript:buy(${g.id});" class="btn btn-cart btn-block">
                                        <span class="glyphicon glyphicon-shopping-cart"></span> 加入购物车
                                    </a>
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
    </c:otherwise>
</c:choose>
