<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- 通用分页条：使用前设置 pagerUrl 与 pagerExtra（如 "typeid=0&"） --%>
<div class="pager-info">
    第 <strong>${p.page}</strong> / ${p.totalPage} 页 &nbsp;|&nbsp;
    共 <strong>${p.totalCount}</strong> 条记录 &nbsp;|&nbsp;
    每页 ${p.pageSize} 条 &nbsp;|&nbsp; 显示 ${p.from}-${p.to} 条
</div>
<ul class="pagination">
    <c:choose>
        <c:when test="${p.page > 1}">
            <li><a href="${pagerUrl}?${pagerExtra}page=1&pageSize=${p.pageSize}">首页</a></li>
            <li><a href="${pagerUrl}?${pagerExtra}page=${p.page - 1}&pageSize=${p.pageSize}">上一页</a></li>
        </c:when>
        <c:otherwise>
            <li class="disabled"><span>首页</span></li>
            <li class="disabled"><span>上一页</span></li>
        </c:otherwise>
    </c:choose>

    <c:set var="startPage" value="${p.page - 2 > 1 ? p.page - 2 : 1}"/>
    <c:set var="endPage" value="${startPage + 4 > p.totalPage ? p.totalPage : startPage + 4}"/>
    <c:if test="${startPage > 1}">
        <li><a href="${pagerUrl}?${pagerExtra}page=1&pageSize=${p.pageSize}">1 ...</a></li>
    </c:if>
    <c:forEach begin="${startPage}" end="${endPage}" var="i">
        <li class="${i == p.page ? 'active' : ''}">
            <a href="${pagerUrl}?${pagerExtra}page=${i}&pageSize=${p.pageSize}">${i}</a>
        </li>
    </c:forEach>
    <c:if test="${endPage < p.totalPage}">
        <li><a href="${pagerUrl}?${pagerExtra}page=${p.totalPage}&pageSize=${p.pageSize}">... ${p.totalPage}</a></li>
    </c:if>

    <c:choose>
        <c:when test="${p.page < p.totalPage}">
            <li><a href="${pagerUrl}?${pagerExtra}page=${p.page + 1}&pageSize=${p.pageSize}">下一页</a></li>
            <li><a href="${pagerUrl}?${pagerExtra}page=${p.totalPage}&pageSize=${p.pageSize}">尾页</a></li>
        </c:when>
        <c:otherwise>
            <li class="disabled"><span>下一页</span></li>
            <li class="disabled"><span>尾页</span></li>
        </c:otherwise>
    </c:choose>
</ul>
