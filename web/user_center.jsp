<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>个人中心 - 蛋糕工坊</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
    <script src="${ctx}/js/layer.js"></script>
    <style>
    /* 个人中心视觉：uc- 前缀，内联防缓存，沿用 21cake 深棕 / 米杏 / 大留白 */
    :root{
      --uc-cocoa:#684029;--uc-cocoa-deep:#442818;--uc-caramel:#b08a5e;
      --uc-cream:#faf9f7;--uc-line:#eae5df;--uc-ink:#282828;--uc-muted:#9a9a9a;
      --uc-serif:"Songti SC","Noto Serif SC",STSong,Georgia,serif;
    }
    .uc-page{background:#fff;padding:34px 0 70px;min-height:calc(100vh - 64px)}
    .uc-crumb{font-size:12px;color:var(--uc-muted);letter-spacing:1px;margin-bottom:24px}
    .uc-crumb a{color:var(--uc-muted)}
    .uc-crumb a:hover{color:var(--uc-cocoa)}
    .uc-head{margin-bottom:28px}
    .uc-eyebrow{font-size:11px;letter-spacing:4px;color:var(--uc-caramel);margin-bottom:10px}
    .uc-head h1{font-family:var(--uc-serif);font-size:32px;letter-spacing:3px;color:var(--uc-cocoa);margin:0 0 8px;font-weight:600}
    .uc-head p{font-size:13px;color:var(--uc-muted);margin:0}
    .uc-layout{display:grid;grid-template-columns:300px minmax(0,1fr);gap:26px;align-items:start}
    .uc-card{background:#fff;border:1px solid var(--uc-line);border-radius:2px}
    .uc-side{overflow:hidden}
    .uc-cover{height:112px;background:linear-gradient(135deg,#4a3020,#7c5338);position:relative;overflow:hidden}
    .uc-cover::after{content:"";position:absolute;width:190px;height:190px;border:1px solid rgba(255,255,255,.18);border-radius:50%;right:-54px;top:-92px}
    .uc-cover img{width:100%;height:100%;object-fit:cover;opacity:.42}
    .uc-avatar{width:76px;height:76px;border-radius:50%;border:4px solid #fff;background:var(--uc-cocoa);color:#fff;
      display:flex;align-items:center;justify-content:center;font-family:var(--uc-serif);font-size:28px;font-weight:700;
      margin:-40px auto 12px;position:relative;box-shadow:0 8px 20px rgba(68,40,24,.16)}
    .uc-id{text-align:center;padding:0 20px 22px;border-bottom:1px solid var(--uc-line)}
    .uc-id h2{font-family:var(--uc-serif);font-size:20px;color:var(--uc-cocoa);margin:0 0 6px;letter-spacing:1px}
    .uc-id p{font-size:12px;color:var(--uc-muted);margin:0;word-break:break-all}
    .uc-tags{display:flex;justify-content:center;gap:8px;margin-top:12px;flex-wrap:wrap}
    .uc-tag{font-size:10px;letter-spacing:1px;padding:4px 9px;border:1px solid var(--uc-line);color:var(--uc-cocoa);background:var(--uc-cream)}
    .uc-tag.on{background:var(--uc-cocoa);color:#fff;border-color:var(--uc-cocoa)}
    .uc-menu{padding:10px 0}
    .uc-menu a{display:flex;align-items:center;justify-content:space-between;padding:13px 22px;font-size:13px;color:var(--uc-ink);letter-spacing:1px}
    .uc-menu a:hover,.uc-menu a.active{background:var(--uc-cream);color:var(--uc-cocoa);text-decoration:none}
    .uc-menu a span:last-child{font-size:11px;color:var(--uc-caramel)}
    .uc-side-foot{padding:16px 22px;border-top:1px solid var(--uc-line);font-size:11px;color:var(--uc-muted);line-height:1.8}
    .uc-main{display:flex;flex-direction:column;gap:22px;min-width:0}
    .uc-sec{padding:26px 28px}
    .uc-sec-head{display:flex;align-items:flex-end;justify-content:space-between;margin-bottom:22px;padding-bottom:14px;border-bottom:1px solid var(--uc-line)}
    .uc-sec-head h3{font-family:var(--uc-serif);font-size:19px;color:var(--uc-cocoa);margin:0;letter-spacing:2px;font-weight:600}
    .uc-sec-head small{font-size:11px;color:var(--uc-muted);letter-spacing:1px}
    .uc-alert{padding:13px 16px;margin-bottom:20px;font-size:13px;border-radius:2px;letter-spacing:.5px}
    .uc-alert.err{background:#fdf3f2;border:1px solid #f0d6d3;color:#a83c30}
    .uc-alert.ok{background:#f2f8f4;border:1px solid #d8e8dd;color:#4d7a5d}
    .uc-stats{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;margin-bottom:22px}
    .uc-stat{padding:18px 20px;background:var(--uc-cream);border:1px solid var(--uc-line)}
    .uc-stat b{display:block;font-family:var(--uc-serif);font-size:26px;color:var(--uc-cocoa);line-height:1.2}
    .uc-stat span{font-size:11px;color:var(--uc-muted);letter-spacing:1px}
    .uc-form-row{display:grid;grid-template-columns:1fr 1fr;gap:18px}
    .uc-field{margin-bottom:18px}
    .uc-field label{display:block;font-size:12px;color:var(--uc-cocoa);letter-spacing:1px;margin-bottom:7px;font-weight:600}
    .uc-field input,.uc-field textarea{
      width:100%;border:1px solid var(--uc-line);border-radius:2px;background:#fff;color:var(--uc-ink);
      font-size:13px;padding:11px 13px;outline:none;box-shadow:none;transition:border-color .2s;
    }
    .uc-field textarea{min-height:84px;resize:vertical;line-height:1.7}
    .uc-field input:focus,.uc-field textarea:focus{border-color:var(--uc-caramel);background:#fff}
    .uc-field .hint{font-size:11px;color:var(--uc-muted);margin-top:5px}
    .uc-actions{display:flex;gap:12px;align-items:center;margin-top:6px}
    .uc-btn{display:inline-block;border:0;border-radius:2px;padding:11px 30px;font-size:13px;letter-spacing:2px;cursor:pointer;text-decoration:none;text-align:center}
    .uc-btn-main{background:var(--uc-cocoa);color:#fff}
    .uc-btn-main:hover{background:var(--uc-cocoa-deep);color:#fff}
    .uc-btn-line{background:#fff;border:1px solid var(--uc-line);color:var(--uc-cocoa)}
    .uc-btn-line:hover{border-color:var(--uc-caramel);color:var(--uc-cocoa)}
    .uc-info-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:12px 24px;margin-bottom:22px}
    .uc-info{padding-bottom:10px;border-bottom:1px dashed var(--uc-line);font-size:12px;color:var(--uc-ink)}
    .uc-info span{color:var(--uc-muted);margin-right:8px}
    .uc-table{width:100%;border-collapse:collapse;font-size:12px}
    .uc-table th{text-align:left;color:var(--uc-muted);font-weight:400;letter-spacing:1px;padding:0 10px 12px;border-bottom:1px solid var(--uc-line)}
    .uc-table td{padding:14px 10px;border-bottom:1px solid var(--uc-line);color:var(--uc-ink)}
    .uc-status{display:inline-block;padding:3px 9px;background:var(--uc-cream);border:1px solid var(--uc-line);font-size:11px;color:var(--uc-cocoa)}
    .uc-status.refund{background:#faf1ef;border-color:#edd4cd;color:#a83c30}
    .uc-del{background:none;border:0;color:#a83c30;font-size:11px;cursor:pointer;padding:2px 0;text-decoration:underline}
    .uc-del:hover{color:#7d2c22}
    .uc-notice{background:#fbf5ed;border:1px solid #e7d6c0;padding:16px 20px;margin-bottom:20px;font-size:13px;color:var(--uc-cocoa);line-height:1.8;opacity:1;transition:opacity .5s ease,transform .5s ease}
    .uc-notice.dismissed{opacity:0;transform:translateY(-10px)}
    .uc-notice b{display:block;font-family:var(--uc-serif);font-size:15px;letter-spacing:1px;margin-bottom:6px}
    .uc-notice p{margin:0 0 8px}
    .uc-notice-line{font-size:12px;color:#8a6a4d;padding:3px 0 3px 14px;border-left:2px solid #d9b890;margin-top:5px}
    .uc-empty{text-align:center;padding:30px 12px;color:var(--uc-muted);font-size:13px}
    .uc-empty a{color:var(--uc-cocoa);margin-left:6px}
    @media(max-width:900px){
      .uc-layout{grid-template-columns:1fr}
      .uc-form-row,.uc-info-grid{grid-template-columns:1fr}
      .uc-stats{grid-template-columns:repeat(2,1fr)}
      .uc-sec{padding:22px 18px}
      .uc-table{display:block;overflow-x:auto;white-space:nowrap}
    }
    </style>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="uc-page">
  <div class="container">
    <div class="uc-crumb"><a href="${ctx}/index.jsp">首页</a> / 个人中心</div>
    <div class="uc-head">
      <div class="uc-eyebrow">MEMBER CENTER / 会员中心</div>
      <h1>个人中心</h1>
      <p>管理你的账户资料、联系方式与收货信息，让每一次甜蜜配送更顺畅。</p>
    </div>

    <c:if test="${not empty centerError}">
      <div class="uc-alert err">${centerError}</div>
    </c:if>
    <c:if test="${not empty centerMsg}">
      <div class="uc-alert ok">${centerMsg}</div>
    </c:if>
    <c:if test="${param.updated == '1'}">
      <div class="uc-alert ok">个人资料已保存，感谢你完善信息。</div>
    </c:if>
    <c:if test="${param.pwdUpdated == '1'}">
      <div class="uc-alert ok">登录密码修改成功，下次登录请使用新密码。</div>
    </c:if>
    <c:if test="${param.deleted == '1'}">
      <div class="uc-alert ok">已取消的订单记录已从你的订单列表中删除，其他订单不受影响。</div>
    </c:if>
    <c:if test="${param.deleted == '0'}">
      <div class="uc-alert err">删除失败，请确认该记录是可删除的退款订单后重试。</div>
    </c:if>

    <c:if test="${not empty refundOrders}">
      <c:set var="refundOrderIds" value=""/>
      <c:forEach items="${refundOrders}" var="refundItem">
        <c:set var="refundOrderIds" value="${refundOrderIds}${empty refundOrderIds ? '' : ','}${refundItem.id}"/>
      </c:forEach>
      <div class="uc-notice" style="display:none" data-uid="${accountUser.id}" data-order-ids="${refundOrderIds}">
        <b>订单取消与退款通知</b>
        <p>管理员已取消您的 ${refundCount} 笔订单，合计退款 ￥${refundTotalText}，款项将原路退回，请留意查收。</p>
        <c:forEach items="${refundOrders}" var="r">
          <div class="uc-notice-line">订单 #${r.id}（${r.datetimeText}）已取消，退款 ￥${r.totalText}</div>
        </c:forEach>
      </div>
    </c:if>

    <div class="uc-layout">
      <!-- 左侧：身份卡与快捷导航 -->
      <aside class="uc-card uc-side">
        <div class="uc-cover"><img src="${ctx}/images/goods/c01.jpg" alt=""></div>
        <div class="uc-avatar">C</div>
        <div class="uc-id">
          <h2><c:out value="${accountUser.username}"/></h2>
          <p>会员编号 NO. ${accountUser.id}</p>
          <div class="uc-tags">
            <span class="uc-tag on"><c:choose><c:when test="${accountUser.isadmin}">管理员</c:when><c:otherwise>普通会员</c:otherwise></c:choose></span>
            <span class="uc-tag"><c:choose><c:when test="${accountUser.isvalidate}">账号已验证</c:when><c:otherwise>待验证</c:otherwise></c:choose></span>
          </div>
        </div>
        <nav class="uc-menu">
          <a href="#profile"><span>个人资料</span><span>编辑 ›</span></a>
          <a href="#password"><span>修改密码</span><span>安全 ›</span></a>
          <a href="#orders"><span>我的订单</span><span>${orderCount} 笔 ›</span></a>
          <a href="${ctx}/goods_cart.jsp"><span>我的购物车</span><span>查看 ›</span></a>
        </nav>
        <div class="uc-side-foot">
          客服热线 400-123-4567<br>
          FRESHLY BAKED · MADE WITH LOVE
        </div>
      </aside>

      <main class="uc-main">
        <!-- 订单概览 -->
        <section class="uc-card uc-sec">
          <div class="uc-sec-head"><h3>账户概览</h3><small>ACCOUNT OVERVIEW</small></div>
          <div class="uc-stats">
            <div class="uc-stat"><b>${orderCount}</b><span>累计订单</span></div>
            <div class="uc-stat"><b>￥${orderTotalText}</b><span>累计消费</span></div>
            <div class="uc-stat"><b>￥${refundTotalText}</b><span>累计退款</span></div>
            <div class="uc-stat"><b>${empty sessionScope.order ? 0 : sessionScope.order.amount}</b><span>购物车商品</span></div>
          </div>
          <div class="uc-info-grid">
            <div class="uc-info"><span>登录账号</span><c:out value="${accountUser.username}"/></div>
            <div class="uc-info"><span>电子邮箱</span><c:out value="${accountUser.email}"/></div>
            <div class="uc-info"><span>收货人</span><c:out value="${accountUser.name}"/></div>
            <div class="uc-info"><span>联系电话</span><c:out value="${accountUser.phone}"/></div>
            <div class="uc-info" style="grid-column:1/-1"><span>收货地址</span><c:out value="${accountUser.address}"/></div>
          </div>
        </section>

        <!-- 资料编辑 -->
        <section class="uc-card uc-sec" id="profile">
          <div class="uc-sec-head"><h3>编辑个人资料</h3><small>EDIT PROFILE</small></div>
          <form action="${ctx}/user_profile_update" method="post" onsubmit="return checkProfile(this);">
            <div class="uc-form-row">
              <div class="uc-field">
                <label for="username">登录用户名 *</label>
                <input id="username" name="username" maxlength="30" required value="<c:out value="${accountUser.username}"/>">
                <div class="hint">2-30 个字符，登录后显示的名称</div>
              </div>
              <div class="uc-field">
                <label for="email">电子邮箱 *</label>
                <input id="email" name="email" type="email" maxlength="100" required value="<c:out value="${accountUser.email}"/>">
                <div class="hint">用于接收订单通知，不可与其他会员重复</div>
              </div>
            </div>
            <div class="uc-form-row">
              <div class="uc-field">
                <label for="name">收货人姓名</label>
                <input id="name" name="name" maxlength="50" value="<c:out value="${accountUser.name}"/>">
              </div>
              <div class="uc-field">
                <label for="phone">联系电话</label>
                <input id="phone" name="phone" maxlength="30" value="<c:out value="${accountUser.phone}"/>">
              </div>
            </div>
            <div class="uc-field">
              <label for="address">收货地址</label>
              <textarea id="address" name="address" maxlength="200" placeholder="省 / 市 / 区 / 街道门牌号"><c:out value="${accountUser.address}"/></textarea>
              <div class="hint">该地址会作为下单时的默认配送信息</div>
            </div>
            <div class="uc-actions">
              <button type="submit" class="uc-btn uc-btn-main">保存修改</button>
              <button type="reset" class="uc-btn uc-btn-line">重新填写</button>
            </div>
          </form>
        </section>

        <!-- 修改密码 -->
        <section class="uc-card uc-sec" id="password">
          <div class="uc-sec-head"><h3>修改登录密码</h3><small>SECURITY</small></div>
          <form action="${ctx}/user_password_update" method="post" onsubmit="return checkPassword(this);">
            <div class="uc-form-row">
              <div class="uc-field">
                <label for="oldPassword">当前密码 *</label>
                <input id="oldPassword" name="oldPassword" type="password" maxlength="30" required placeholder="请输入当前密码">
              </div>
              <div class="uc-field">
                <label for="newPassword">新密码 *</label>
                <input id="newPassword" name="newPassword" type="password" maxlength="30" required placeholder="6-30 位">
              </div>
            </div>
            <div class="uc-field">
              <label for="confirmPassword">确认新密码 *</label>
              <input id="confirmPassword" name="confirmPassword" type="password" maxlength="30" required placeholder="请再次输入新密码">
            </div>
            <div class="uc-actions">
              <button type="submit" class="uc-btn uc-btn-main">更新密码</button>
              <span style="font-size:11px;color:var(--uc-muted)">为保障安全，修改后其他设备需重新登录</span>
            </div>
          </form>
        </section>

        <!-- 最近订单 -->
        <section class="uc-card uc-sec" id="orders">
          <div class="uc-sec-head"><h3>最近订单</h3><small>RECENT ORDERS</small></div>
          <c:choose>
            <c:when test="${empty recentOrders}">
              <div class="uc-empty">还没有订单记录，<a href="${ctx}/goods_list">去挑选蛋糕 ›</a></div>
            </c:when>
            <c:otherwise>
              <table class="uc-table">
                <thead><tr><th>订单编号</th><th>下单时间</th><th>商品数量</th><th>金额</th><th>状态</th><th>操作</th></tr></thead>
                <tbody>
                <c:forEach items="${recentOrders}" var="o">
                  <tr>
                    <td>#${o.id}</td>
                    <td>${o.datetimeText}</td>
                    <td>${o.amount} 件</td>
                    <td>￥${o.totalText}</td>
                    <td><span class="uc-status${o.status == 0 ? ' refund' : ''}"><c:choose><c:when test="${o.status == 0}">${o.refunded ? '已取消·已退款' : '已取消'}</c:when><c:when test="${o.status == 1}">已提交，等待制作</c:when><c:when test="${o.status == 2}">制作中</c:when><c:when test="${o.status == 3}">配送中</c:when><c:when test="${o.status == 4}">已完成</c:when><c:otherwise>处理中</c:otherwise></c:choose></span></td>
                    <td><c:choose>
                      <c:when test="${o.status == 0}">
                        <form action="${ctx}/user_order_delete" method="post" style="margin:0" onsubmit="return confirm('确定删除这笔已取消的订单记录吗？删除后将不再显示在你的订单列表中。');">
                          <input type="hidden" name="orderId" value="${o.id}">
                          <button type="submit" class="uc-del">删除记录</button>
                        </form>
                      </c:when>
                      <c:otherwise>—</c:otherwise>
                    </c:choose></td>
                  </tr>
                </c:forEach>
                </tbody>
              </table>
            </c:otherwise>
          </c:choose>
        </section>
      </main>
    </div>
  </div>
</div>
<jsp:include page="/footer.jsp"/>
<script>
// 退款通知：同一批退款最多提示 3 次，每次显示 3 秒后淡出
(function(){
  var notices=document.querySelectorAll('.uc-notice');
  if(!notices.length){ return; }
  var first=notices[0];
  var uid=first.getAttribute('data-uid')||'guest';
  var orderIds=first.getAttribute('data-order-ids')||'';
  // 按用户 + 本批订单编号记录次数；新增退款订单会生成新的提示批次
  var key='cookieshop_refund_notice_'+uid+'_'+orderIds;
  var count=0;
  try{ count=parseInt(window.localStorage.getItem(key)||'0',10)||0; }catch(e){ count=0; }
  if(count>=3){
    for(var i=0;i<notices.length;i++){ notices[i].style.display='none'; }
    return;
  }
  try{ window.localStorage.setItem(key,String(count+1)); }catch(e){}
  for(var j=0;j<notices.length;j++){ notices[j].style.display=''; }
  window.setTimeout(function(){
    for(var k=0;k<notices.length;k++){ notices[k].classList.add('dismissed'); }
    window.setTimeout(function(){
      for(var m=0;m<notices.length;m++){ notices[m].style.display='none'; }
    },500);
  },3000);
})();
function tip(msg){
  if(window.layer && layer.msg){ layer.msg(msg); } else { alert(msg); }
}
function checkProfile(form){
  var username=form.username.value.trim(), email=form.email.value.trim();
  if(username.length<2){ tip('用户名至少 2 个字符'); return false; }
  if(email.indexOf('@')<1 || email.indexOf('.')<email.indexOf('@')+2){ tip('请输入有效的邮箱地址'); return false; }
  return true;
}
function checkPassword(form){
  var n=form.newPassword.value, c=form.confirmPassword.value;
  if(n.length<6){ tip('新密码至少 6 位'); return false; }
  if(n!==c){ tip('两次输入的新密码不一致'); return false; }
  return true;
}
</script>
</body>
</html>
