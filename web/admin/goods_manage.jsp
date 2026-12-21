<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>商品管理 - 后台管理</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container admin-page">
    <div class="admin-heading">
        <div>
            <h1>商品管理</h1>
            <p>管理商品信息、库存与上下架，支持异步搜索与无刷新删除</p>
        </div>
        <div class="admin-actions">
            <a href="${ctx}/admin/goods_add.jsp" class="btn btn-cocoa">＋ 新增商品</a>
            <a href="${ctx}/admin/file_upload.jsp" class="btn btn-outline">文件上传下载</a>
        </div>
    </div>

    <div class="stat-grid">
        <div class="stat-card c1"><div class="s-ico">🍰</div><div><span class="s-num">${p.totalCount}</span><span class="s-label">商品总数</span></div></div>
        <div class="stat-card c2"><div class="s-ico">🏷️</div><div><span class="s-num">${typeList.size()}</span><span class="s-label">商品分类</span></div></div>
        <div class="stat-card c3"><div class="s-ico">📦</div><div><span class="s-num">${p.list.size()}</span><span class="s-label">当前页展示</span></div></div>
        <div class="stat-card c4"><div class="s-ico">⚙️</div><div><span class="s-num">管理中</span><span class="s-label">系统状态</span></div></div>
    </div>

    <c:if test="${not empty sessionScope.adminMsg}">
        <div class="alert alert-info">${sessionScope.adminMsg}</div>
        <c:remove var="adminMsg" scope="session"/>
    </c:if>

    <div class="admin-toolbar">
        <input type="text" class="form-control" id="ajaxKeyword" placeholder="输入商品名称关键字（异步搜索）"
               value="${keyword}" onkeydown="if(event.keyCode==13)searchGoods();">
        <button type="button" class="btn btn-cocoa" onclick="searchGoods();">异步搜索</button>
    </div>
    <p class="ajax-result" id="ajaxResult" style="display:none"></p>

    <div class="table-card">
    <table class="table table-hover admin-table">
        <thead>
        <tr>
            <th width="6%">ID</th>
            <th width="12%">封面</th>
            <th width="22%">商品名称</th>
            <th width="10%">价格</th>
            <th width="8%">库存</th>
            <th width="14%">分类</th>
            <th width="28%" class="text-center">操作</th>
        </tr>
        </thead>
        <tbody id="goodsRows">
        <c:forEach items="${p.list}" var="g">
            <tr id="row-${g.id}">
                <td>${g.id}</td>
                <td>
                    <c:choose>
                        <c:when test="${not empty g.cover}">
                            <img src="${ctx}${g.cover}" alt="${g.name}">
                        </c:when>
                        <c:otherwise>
                            <img src="${ctx}/images/slid.jpg" alt="${g.name}">
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${g.name}</td>
                <td style="color:var(--price);font-weight:700">￥${g.price}</td>
                <td>
                    <c:choose>
                        <c:when test="${g.stock > 0}"><span class="ux-pill green">${g.stock}</span></c:when>
                        <c:otherwise><span class="ux-pill red">售罄</span></c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:forEach items="${typeList}" var="t">
                        <c:if test="${t.id == g.typeid}">${t.name}</c:if>
                    </c:forEach>
                </td>
                <td class="text-center">
                    <a href="${ctx}/admin/goods_edit?id=${g.id}" class="btn btn-sm btn-outline">修改</a>
                    <button type="button" class="btn btn-sm btn-danger" onclick="deleteGoods(${g.id}, this);">删除</button>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    </div>

    <div class="pager-wrap">
        <c:set var="pagerUrl" value="${ctx}/admin/goods_manage"/>
        <c:set var="pagerExtra" value="keyword=${encodedKeyword}&typeid=${typeid}&"/>
        <jsp:include page="/_pager.jsp"/>
    </div>
</div>
<jsp:include page="/footer.jsp"/>

<script type="text/javascript">
    function _notice(msg, type) {
        if (typeof window.uxToast === 'function') window.uxToast(msg, type || 'info');
        else alert(msg);
    }
    // 进阶层-类别五：Ajax 关键字搜索，返回 JSON 后由 JS 动态刷新表格（无整页刷新）
    function searchGoods() {
        var keyword = $('#ajaxKeyword').val();
        $.getJSON('${ctx}/api/goods/search', {keyword: keyword, pageSize: 20}, function (data) {
            var html = '';
            $.each(data, function (i, g) {
                var cover = g.cover ? ('${ctx}' + g.cover) : '${ctx}/images/slid.jpg';
                var stockPill = g.stock > 0
                    ? '<span class="ux-pill green">' + g.stock + '</span>'
                    : '<span class="ux-pill red">售罄</span>';
                html += '<tr id="row-' + g.id + '">'
                    + '<td>' + g.id + '</td>'
                    + '<td><img src="' + cover + '" alt="' + g.name + '"></td>'
                    + '<td>' + g.name + '</td>'
                    + '<td style="color:#d1544c;font-weight:700">￥' + g.price + '</td>'
                    + '<td>' + stockPill + '</td>'
                    + '<td>' + g.typeid + '</td>'
                    + '<td class="text-center"><a href="${ctx}/admin/goods_edit?id=' + g.id + '" class="btn btn-sm btn-outline">修改</a> '
                    + '<button type="button" class="btn btn-sm btn-danger" onclick="deleteGoods(' + g.id + ', this);">删除</button></td>'
                    + '</tr>';
            });
            $('#goodsRows').html(html);
            var $r = $('#ajaxResult');
            $r.text('异步搜索完成，共 ' + data.length + ' 条结果（页面未刷新）').show();
        });
    }

    // 进阶层-类别五：Ajax 无刷新删除
    function deleteGoods(id, btn) {
        if (!confirm('确定要删除 ID 为 ' + id + ' 的商品吗？')) return;
        $.post('${ctx}/api/goods/delete', {id: id}, function (res) {
            if (res.success) {
                $(btn).closest('tr').fadeOut(260, function () { $(this).remove(); });
                var $r = $('#ajaxResult');
                $r.text(res.msg + '（页面未刷新）').show();
                _notice(res.msg, 'ok');
            } else {
                _notice(res.msg, 'err');
            }
        }, 'json');
    }
</script>
</body>
</html>
