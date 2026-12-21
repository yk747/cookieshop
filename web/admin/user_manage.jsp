<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户管理 - 后台管理</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
    <style>
    /* 用户管理：um- 前缀，内联防缓存，沿用 21cake 后台视觉 */
    .um-search{display:flex;gap:10px;align-items:center;margin-bottom:18px}
    .um-search input{max-width:380px;border:1px solid var(--line);border-radius:2px;height:42px;padding:0 14px;background:#faf9f7;font-size:13px;box-shadow:none}
    .um-search input:focus{border-color:var(--caramel);background:#fff;outline:none}
    .um-avatar{display:inline-flex;align-items:center;justify-content:center;width:36px;height:36px;border-radius:2px;background:var(--cocoa);color:#fff;font-family:"Songti SC",serif;font-size:15px;margin-right:10px}
    .um-member{display:flex;align-items:center}
    .um-member b{display:block;font-size:13px;color:var(--ink)}
    .um-member small{display:block;font-size:11px;color:var(--muted);margin-top:2px;word-break:break-all}
    .um-pill{display:inline-block;padding:3px 9px;border-radius:2px;font-size:11px;letter-spacing:.5px;border:1px solid var(--line)}
    .um-pill.on{background:#f1f7f2;color:#54785e;border-color:#cfe3d4}
    .um-pill.off{background:#faf1ef;color:#a06b5d;border-color:#edd4cd}
    .um-pill.locked{background:#f7e8e5;color:#a83c30;border-color:#e8cfc8;font-weight:600}
    .um-amount{font-family:"Songti SC",serif;font-size:16px;color:var(--cocoa);font-weight:600}
    .um-empty{text-align:center;padding:42px 12px;color:var(--muted);font-size:13px}
    .um-note{font-size:11px;color:var(--muted);margin:8px 0 0}
    </style>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container admin-page">
    <div class="admin-heading">
        <div>
            <h1>用户管理</h1>
            <p>查看普通会员资料、购买记录与消费金额，支持编辑、锁定账号、取消订单、重置密码与删除</p>
        </div>
        <div class="admin-actions">
            <a href="${ctx}/admin/goods_manage" class="btn btn-outline">商品管理</a>
            <a href="${ctx}/index.jsp" class="btn btn-cocoa">返回商城</a>
        </div>
    </div>

    <c:if test="${not empty sessionScope.adminUserMsg}">
        <div class="alert alert-success">${sessionScope.adminUserMsg}</div>
        <c:remove var="adminUserMsg" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.adminUserError}">
        <div class="alert alert-danger">${sessionScope.adminUserError}</div>
        <c:remove var="adminUserError" scope="session"/>
    </c:if>

    <div class="stat-grid">
        <div class="stat-card c1"><div class="s-ico" style="font-family:'Songti SC',serif;font-size:20px">友</div><div><span class="s-num">${normalUserCount}</span><span class="s-label">普通会员</span></div></div>
        <div class="stat-card c2"><div class="s-ico" style="font-family:'Songti SC',serif;font-size:20px">单</div><div><span class="s-num">${orderCount}</span><span class="s-label">累计订单</span></div></div>
        <div class="stat-card c3"><div class="s-ico">¥</div><div><span class="s-num">￥${totalSpendText}</span><span class="s-label">会员累计消费</span></div></div>
        <div class="stat-card c4"><div class="s-ico">⊘</div><div><span class="s-num">${lockedUserCount}</span><span class="s-label">锁定会员</span></div></div>
    </div>

    <form class="um-search" action="${ctx}/admin/user_manage" method="get">
        <input type="text" name="keyword" value="${keyword}" placeholder="搜索用户名、邮箱、姓名或手机号">
        <button type="submit" class="btn btn-cocoa">搜索会员</button>
        <c:if test="${not empty keyword}">
            <a href="${ctx}/admin/user_manage" class="btn btn-outline">清除</a>
        </c:if>
    </form>

    <div class="table-card">
        <table class="table table-hover admin-table">
            <thead>
            <tr>
                <th width="7%">ID</th>
                <th width="22%">会员信息</th>
                <th width="18%">联系方式</th>
                <th width="11%">账号状态</th>
                <th width="10%">订单数</th>
                <th width="13%">累计消费</th>
                <th width="11%">最近下单</th>
                <th width="8%" class="text-center">操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${p.list}" var="u">
                <tr>
                    <td>${u.id}</td>
                    <td>
                        <div class="um-member">
                            <span class="um-avatar">C</span>
                            <span><b><c:out value="${u.username}"/></b><small>收货人：<c:out value="${u.nameText}"/></small></span>
                        </div>
                    </td>
                    <td>
                        <div style="font-size:12px;color:var(--ink)"><c:out value="${u.email}"/></div>
                        <div style="font-size:11px;color:var(--muted);margin-top:3px"><c:out value="${u.phoneText}"/></div>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${u.islocked}"><span class="um-pill locked">已锁定</span></c:when>
                            <c:when test="${u.isvalidate}"><span class="um-pill on">已验证</span></c:when>
                            <c:otherwise><span class="um-pill off">待验证</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>${u.orderCount} 笔</td>
                    <td><span class="um-amount">￥${u.totalSpendText}</span></td>
                    <td style="font-size:12px;color:var(--muted)">${u.lastOrderText}</td>
                    <td class="text-center">
                        <a href="${ctx}/admin/user_detail?id=${u.id}" class="btn btn-sm btn-outline">查看详情</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty p.list}">
                <tr><td colspan="8">
                    <div class="um-empty">没有找到符合条件的会员。<br><span class="um-note">管理员账号不在普通会员列表中</span></div>
                </td></tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <div class="pager-wrap">
        <c:set var="pagerUrl" value="${ctx}/admin/user_manage"/>
        <c:set var="pagerExtra" value="keyword=${encodedKeyword}&"/>
        <jsp:include page="/_pager.jsp"/>
    </div>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
