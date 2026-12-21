<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>会员详情 - 后台管理</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
    <style>
    /* 会员详情：ud- 前缀，内联防缓存 */
    .ud-grid{display:grid;grid-template-columns:330px minmax(0,1fr);gap:22px;align-items:start}
    .ud-card{background:#fff;border:1px solid var(--line);border-radius:2px}
    .ud-card-h{padding:18px 22px;border-bottom:1px solid var(--line);display:flex;align-items:center;justify-content:space-between}
    .ud-card-h h3{font-family:"Songti SC",serif;font-size:17px;color:var(--cocoa);margin:0;letter-spacing:2px}
    .ud-card-h small{font-size:10px;color:var(--muted);letter-spacing:2px}
    .ud-body{padding:22px}
    .ud-avatar{width:72px;height:72px;border-radius:2px;background:var(--cocoa);color:#fff;display:flex;align-items:center;justify-content:center;font-family:"Songti SC",serif;font-size:28px;margin-bottom:14px}
    .ud-name{font-family:"Songti SC",serif;font-size:22px;color:var(--cocoa);margin-bottom:4px;letter-spacing:1px}
    .ud-sub{font-size:11px;color:var(--muted);letter-spacing:1px;margin-bottom:18px}
    .ud-line{display:flex;justify-content:space-between;gap:12px;padding:9px 0;border-bottom:1px dashed var(--line);font-size:12px}
    .ud-line span:first-child{color:var(--muted);flex:0 0 auto}
    .ud-line span:last-child{text-align:right;word-break:break-all;color:var(--ink)}
    .ud-stats{display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin-bottom:22px}
    .ud-stat{background:var(--cream);border:1px solid var(--line);padding:16px 18px}
    .ud-stat b{display:block;font-family:"Songti SC",serif;font-size:24px;color:var(--cocoa)}
    .ud-stat span{font-size:11px;color:var(--muted);letter-spacing:1px}
    .ud-field{margin-bottom:14px}
    .ud-field label{display:block;font-size:12px;color:var(--cocoa);margin-bottom:6px;font-weight:600}
    .ud-field input,.ud-field textarea{width:100%;border:1px solid var(--line);border-radius:2px;padding:10px 12px;font-size:13px;background:#fff;box-shadow:none;outline:none}
    .ud-field input:focus,.ud-field textarea:focus{border-color:var(--caramel)}
    .ud-field textarea{min-height:70px;resize:vertical}
    .ud-actions{display:flex;gap:10px;flex-wrap:wrap}
    .ud-btn{border:0;border-radius:2px;padding:10px 20px;font-size:12px;letter-spacing:1px;cursor:pointer}
    .ud-main{background:var(--cocoa);color:#fff}
    .ud-line-btn{background:#fff;border:1px solid var(--line);color:var(--cocoa)}
    .ud-danger{background:#fff;border:1px solid #e8cfc8;color:#a83c30}
    .ud-hint{font-size:11px;color:var(--muted);line-height:1.7;margin-top:10px}
    .ud-order{border:1px solid var(--line);padding:16px 18px;margin-bottom:12px;background:#fff}
    .ud-order.cancelled{opacity:.62}
    .ud-order.cancelled .ud-amount{text-decoration:line-through}
    .ud-order-h{display:flex;justify-content:space-between;gap:12px;flex-wrap:wrap;padding-bottom:10px;border-bottom:1px solid var(--line);font-size:12px;color:var(--muted)}
    .ud-order-h b{color:var(--cocoa);font-size:13px}
    .ud-status{display:inline-block;padding:3px 8px;background:var(--cream);border:1px solid var(--line);font-size:11px;color:var(--cocoa)}
    .ud-amount{font-family:"Songti SC",serif;font-size:18px;color:var(--price);font-weight:600}
    .ud-goods{display:flex;align-items:center;gap:12px;padding:10px 0;border-bottom:1px dashed var(--line)}
    .ud-goods:last-child{border-bottom:0}
    .ud-goods img{width:48px;height:48px;object-fit:cover;border:1px solid var(--line)}
    .ud-goods-info{flex:1;min-width:0;font-size:12px}
    .ud-goods-info b{display:block;color:var(--ink);font-weight:600}
    .ud-goods-info small{color:var(--muted)}
    .ud-table{width:100%;border-collapse:collapse;font-size:12px}
    .ud-table th{text-align:left;padding:0 10px 10px;border-bottom:1px solid var(--line);color:var(--muted);font-weight:400;letter-spacing:1px}
    .ud-table td{padding:12px 10px;border-bottom:1px solid var(--line)}
    .ud-mini-img{width:40px;height:40px;object-fit:cover;border:1px solid var(--line);vertical-align:middle;margin-right:8px}
    .ud-empty{padding:26px 10px;text-align:center;color:var(--muted);font-size:12px}
    @media(max-width:960px){.ud-grid{grid-template-columns:1fr}.ud-stats{grid-template-columns:1fr}.ud-table{display:block;overflow-x:auto;white-space:nowrap}}
    </style>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container admin-page">
    <div class="admin-heading">
        <div>
            <h1>会员详情</h1>
            <p>查看会员资料、订单记录与商品明细，支持锁定账号、取消订单与重置密码</p>
        </div>
        <div class="admin-actions">
            <a href="${ctx}/admin/user_manage" class="btn btn-outline">‹ 返回用户列表</a>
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

    <div class="ud-grid">
        <!-- 左侧：会员资料与账号操作 -->
        <div>
            <section class="ud-card">
                <div class="ud-body">
                    <div class="ud-avatar">C</div>
                    <div class="ud-name"><c:out value="${detailUser.username}"/></div>
                    <div class="ud-sub">MEMBER NO. ${detailUser.id}</div>
                    <div class="ud-line"><span>账号状态</span><span><c:choose><c:when test="${detailUser.islocked}"><b style="color:#a83c30">已锁定（无法登录）</b></c:when><c:otherwise>${detailUser.isvalidate ? '已验证' : '待验证'}</c:otherwise></c:choose></span></div>
                    <div class="ud-line"><span>会员身份</span><span>普通会员</span></div>
                    <div class="ud-line"><span>累计订单</span><span>${detailUser.orderCount} 笔</span></div>
                    <div class="ud-line"><span>累计消费</span><span>￥${detailUser.totalSpendText}</span></div>
                    <div class="ud-line"><span>最近下单</span><span>${detailUser.lastOrderText}</span></div>
                </div>
            </section>

            <section class="ud-card" style="margin-top:18px">
                <div class="ud-card-h"><h3>编辑资料</h3><small>PROFILE</small></div>
                <div class="ud-body">
                    <form action="${ctx}/admin/user_update" method="post">
                        <input type="hidden" name="action" value="profile">
                        <input type="hidden" name="id" value="${detailUser.id}">
                        <div class="ud-field"><label>登录用户名（不可修改）</label><input value="<c:out value="${detailUser.username}"/>" disabled></div>
                        <div class="ud-field"><label>邮箱</label><input type="email" name="email" maxlength="100" required value="<c:out value="${detailUser.email}"/>"></div>
                        <div class="ud-field"><label>收货人</label><input name="name" maxlength="50" value="<c:out value="${detailUser.name}"/>"></div>
                        <div class="ud-field"><label>联系电话</label><input name="phone" maxlength="30" value="<c:out value="${detailUser.phone}"/>"></div>
                        <div class="ud-field"><label>收货地址</label><textarea name="address" maxlength="200"><c:out value="${detailUser.address}"/></textarea></div>
                        <button type="submit" class="ud-btn ud-main">保存资料</button>
                    </form>
                </div>
            </section>

            <section class="ud-card" style="margin-top:18px">
                <div class="ud-card-h"><h3>账号操作</h3><small>ACCOUNT</small></div>
                <div class="ud-body">
                    <form action="${ctx}/admin/user_update" method="post" style="margin-bottom:10px">
                        <input type="hidden" name="action" value="validate">
                        <input type="hidden" name="id" value="${detailUser.id}">
                        <input type="hidden" name="validate" value="${detailUser.isvalidate ? '0' : '1'}">
                        <button type="submit" class="ud-btn ud-line-btn btn-block">${detailUser.isvalidate ? '取消验证标记' : '标记为已验证'}</button>
                    </form>
                    <form action="${ctx}/admin/user_update" method="post" style="margin-bottom:18px" onsubmit="return confirm('${detailUser.islocked ? '确定解除锁定，允许该会员登录吗？' : '确定锁定该账号吗？锁定后该会员将无法登录。'}');">
                        <input type="hidden" name="action" value="lock">
                        <input type="hidden" name="id" value="${detailUser.id}">
                        <input type="hidden" name="locked" value="${detailUser.islocked ? '0' : '1'}">
                        <div class="ud-field"><label>管理员登录密码（二次确认）</label><input type="password" name="adminPassword" maxlength="30" required placeholder="请输入当前管理员密码"></div>
                        <button type="submit" class="ud-btn ${detailUser.islocked ? 'ud-line-btn' : 'ud-danger'} btn-block">${detailUser.islocked ? '解除锁定' : '锁定账号'}</button>
                    </form>
                    <form action="${ctx}/admin/user_update" method="post" onsubmit="return checkPwd(this);">
                        <input type="hidden" name="action" value="password">
                        <input type="hidden" name="id" value="${detailUser.id}">
                        <div class="ud-field"><label>重置登录密码</label><input type="password" name="password" maxlength="30" required placeholder="6-30 位"></div>
                        <div class="ud-field"><label>确认新密码</label><input type="password" name="confirm" maxlength="30" required></div>
                        <button type="submit" class="ud-btn ud-line-btn btn-block">重置密码</button>
                    </form>
                    <form action="${ctx}/admin/user_update" method="post" style="margin-top:22px" onsubmit="return confirm('确定删除该会员及其全部订单记录吗？此操作不可恢复。');">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="${detailUser.id}">
                        <button type="submit" class="ud-btn ud-danger btn-block">删除会员及订单</button>
                    </form>
                    <p class="ud-hint">锁定/解除锁定需输入当前管理员登录密码二次确认；锁定后该会员无法登录，已登录会话也会立即失效；取消订单会自动回补商品库存；已取消的订单可在订单记录中直接删除，订单及明细将永久清理；删除会员会同时清理其全部订单和订单明细。管理员账号不可被管理或删除。</p>
                </div>
            </section>
        </div>

        <!-- 右侧：订单与购买明细 -->
        <div>
            <section class="ud-card">
                <div class="ud-card-h"><h3>订单记录</h3><small>ORDER HISTORY</small></div>
                <div class="ud-body">
                    <div class="ud-stats">
                        <div class="ud-stat"><b>${detailUser.orderCount}</b><span>累计订单</span></div>
                        <div class="ud-stat"><b>${orders.size()}</b><span>近期订单</span></div>
                        <div class="ud-stat"><b>￥${detailUser.totalSpendText}</b><span>累计消费</span></div>
                    </div>

                    <c:choose>
                        <c:when test="${empty orders}">
                            <div class="ud-empty">该会员还没有下单记录。</div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${orders}" var="o">
                                <div class="ud-order${o.status == 0 ? ' cancelled' : ''}">
                                    <div class="ud-order-h">
                                        <div>订单编号 <b>#${o.id}</b> &nbsp;|&nbsp; ${o.datetimeText} &nbsp;|&nbsp; ${o.amount} 件商品</div>
                                        <div class="ud-status"><c:choose><c:when test="${o.status == 0}">已取消·已退款</c:when><c:when test="${o.status == 1}">已提交，等待制作</c:when><c:when test="${o.status == 2}">制作中</c:when><c:when test="${o.status == 3}">配送中</c:when><c:when test="${o.status == 4}">已完成</c:when><c:otherwise>处理中</c:otherwise></c:choose></div>
                                    </div>
                                    <div style="display:flex;justify-content:space-between;align-items:center;gap:10px;padding-top:12px">
                                        <span style="font-size:11px;color:var(--muted)">收货人：<c:out value="${o.name}"/> &nbsp; ${o.phone}</span>
                                        <span style="display:flex;align-items:center;gap:12px">
                                            <span class="ud-amount">￥${o.totalText}</span>
                                            <c:choose>
                                                <c:when test="${o.status == 0}">
                                                    <form action="${ctx}/admin/user_update" method="post" style="margin:0" onsubmit="return confirm('确定永久删除已取消订单 #${o.id} 吗？订单及明细将一并删除，用户端的退款提示也会同步清除。');">
                                                        <input type="hidden" name="action" value="delete_canceled_order">
                                                        <input type="hidden" name="id" value="${detailUser.id}">
                                                        <input type="hidden" name="orderId" value="${o.id}">
                                                        <button type="submit" class="ud-btn ud-line-btn" style="padding:6px 12px">删除记录</button>
                                                    </form>
                                                </c:when>
                                                <c:when test="${o.status != 4}">
                                                    <form action="${ctx}/admin/user_update" method="post" style="margin:0" onsubmit="return confirm('确定取消订单 #${o.id} 吗？取消后商品库存将自动回补。');">
                                                        <input type="hidden" name="action" value="cancel_order">
                                                        <input type="hidden" name="id" value="${detailUser.id}">
                                                        <input type="hidden" name="orderId" value="${o.id}">
                                                        <button type="submit" class="ud-btn ud-danger" style="padding:6px 12px">取消订单</button>
                                                    </form>
                                                </c:when>
                                            </c:choose>
                                        </span>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </section>

            <section class="ud-card" style="margin-top:18px">
                <div class="ud-card-h"><h3>购买商品明细</h3><small>PURCHASES</small></div>
                <div class="ud-body">
                    <c:choose>
                        <c:when test="${empty purchases}">
                            <div class="ud-empty">暂无已购商品记录。</div>
                        </c:when>
                        <c:otherwise>
                            <table class="ud-table">
                                <thead><tr><th>商品</th><th>所属订单</th><th>单价</th><th>数量</th><th>小计</th></tr></thead>
                                <tbody>
                                <c:forEach items="${purchases}" var="item">
                                    <tr>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty item.goodsCover}"><img class="ud-mini-img" src="${ctx}${item.goodsCover}" alt=""></c:when>
                                                <c:otherwise><img class="ud-mini-img" src="${ctx}/images/slid.jpg" alt=""></c:otherwise>
                                            </c:choose>
                                            <c:out value="${item.goodsName}"/>
                                        </td>
                                        <td>#${item.orderId}</td>
                                        <td>￥${item.priceText}</td>
                                        <td>${item.amount}</td>
                                        <td style="color:var(--price);font-weight:600">￥${item.subtotalText}</td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </div>
            </section>
        </div>
    </div>
</div>
<jsp:include page="/footer.jsp"/>
<script>
function checkPwd(form){
  var p = form.password.value, c = form.confirm.value;
  if(p.length < 6){ alert('密码至少 6 位'); return false; }
  if(p !== c){ alert('两次输入的密码不一致'); return false; }
  return true;
}
</script>
</body>
</html>
