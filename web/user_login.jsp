<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户登录 - 蛋糕工坊</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
    <script src="${ctx}/js/layer.js"></script>
    <style>
    /* 登录页商业视觉：au- 前缀，内联防缓存，与首页 hp- 同款品牌配色 */
    :root{
      --au-cocoa:#3c2f22;--au-caramel:#c08a4e;--au-caramel-l:#d9a86a;
      --au-cream:#fbf6ee;--au-ink:#4a3f35;--au-muted:#948876;--au-line:#e9ddcb;
      --au-serif:"Songti SC","Noto Serif SC",STSong,Georgia,serif;
    }
    body{background-color:var(--au-cream)}
    .au-shell{position:relative;overflow:hidden;min-height:calc(100vh - 64px);display:flex;align-items:center;justify-content:center;padding:40px 20px}
    .au-card{position:relative;z-index:2;width:1000px;max-width:100%;min-height:560px;display:flex;background:#fff;border-radius:16px;overflow:hidden;
      box-shadow:0 24px 70px rgba(60,47,34,.16),0 4px 12px rgba(60,47,34,.06)}

    /* ---- 四周蛋糕贴图与点缀：填充留白、营造氛围，pointer-events:none 不影响表单 ---- */
    .au-deco{position:absolute;inset:0;z-index:0;pointer-events:none;overflow:hidden}
    .au-deco .dk{position:absolute;border-radius:50%;object-fit:cover;opacity:.5;
      border:5px solid rgba(255,255,255,.85);box-shadow:0 14px 34px rgba(60,47,34,.18)}
    .au-deco .dk-1{width:132px;height:132px;top:2%;left:3%;transform:rotate(-13deg)}
    .au-deco .dk-2{width:104px;height:104px;top:4%;right:4%;transform:rotate(11deg)}
    .au-deco .dk-3{width:114px;height:114px;bottom:3%;left:5%;transform:rotate(9deg)}
    .au-deco .dk-4{width:126px;height:126px;bottom:2%;right:3%;transform:rotate(-10deg)}
    .au-deco .dk-5{width:80px;height:80px;top:1%;left:27%;transform:rotate(8deg)}
    .au-deco .dk-6{width:78px;height:78px;top:2%;right:28%;transform:rotate(-9deg)}
    .au-deco .dk-7{width:86px;height:86px;bottom:2%;left:28%;transform:rotate(-7deg)}
    .au-deco .dk-8{width:82px;height:82px;bottom:3%;right:27%;transform:rotate(11deg)}
    .au-deco .dk-9{width:72px;height:72px;top:45%;left:0.8%;transform:rotate(-6deg)}
    .au-deco .dk-10{width:76px;height:76px;bottom:42%;right:0.8%;transform:rotate(7deg)}
    .au-deco .dt{position:absolute;border-radius:50%;background:rgba(192,138,78,.16)}
    .au-deco .dt-1{width:12px;height:12px;top:16%;left:20%}
    .au-deco .dt-2{width:8px;height:8px;top:24%;left:14%}
    .au-deco .dt-3{width:14px;height:14px;bottom:18%;right:18%}
    .au-deco .dt-4{width:9px;height:9px;bottom:26%;right:12%}
    .au-deco .dt-5{width:6px;height:6px;top:12%;right:24%}
    .au-deco .dt-6{width:7px;height:7px;bottom:12%;left:26%}
    .au-deco .dt-7{width:10px;height:10px;top:31%;left:10%}
    .au-deco .dt-8{width:7px;height:7px;top:39%;right:9%}
    .au-deco .dt-9{width:11px;height:11px;bottom:31%;left:12%}
    .au-deco .dt-10{width:6px;height:6px;bottom:41%;right:8%}
    .au-deco .dt-11{width:5px;height:5px;top:8%;left:45%}
    .au-deco .dt-12{width:5px;height:5px;bottom:9%;right:46%}
    .au-deco .ring{position:absolute;border:1px solid rgba(192,138,78,.14);border-radius:50%}
    .au-deco .ring-1{width:180px;height:180px;top:-40px;right:12%}
    .au-deco .ring-2{width:220px;height:220px;bottom:-70px;left:14%}
    .au-deco .ring-3{width:140px;height:140px;top:36%;left:7%}
    .au-deco .ring-4{width:120px;height:120px;bottom:34%;right:8%}

    /* ---- 左侧品牌展示区 ---- */
    .au-brand{position:relative;flex:0 0 42%;overflow:hidden;padding:38px 38px 30px;color:#fff;
      background:linear-gradient(155deg,#3c2f22 0%,#5b4630 55%,#7a5c3c 100%)}
    .au-brand::before{content:"";position:absolute;right:-90px;top:-90px;width:320px;height:320px;border-radius:50%;
      background:radial-gradient(circle,rgba(217,168,106,.28),transparent 70%)}
    .au-brand::after{content:"";position:absolute;left:-60px;bottom:-120px;width:280px;height:280px;border-radius:50%;
      border:1px solid rgba(230,189,134,.18)}
    .au-brand>*{position:relative;z-index:1}
    .au-logo-row{display:flex;align-items:center;gap:12px;margin-bottom:52px}
    .au-logo{display:inline-flex;align-items:center;justify-content:center;width:42px;height:42px;border-radius:50%;
      background:var(--au-caramel);font-size:20px;box-shadow:0 6px 16px rgba(0,0,0,.2)}
    .au-logo-txt{font-family:var(--au-serif);font-size:19px;font-weight:700;letter-spacing:2px;line-height:1.1}
    .au-logo-txt small{display:block;font-family:Arial,sans-serif;font-size:9px;letter-spacing:3px;color:#e6bd86;margin-top:4px;font-weight:400}
    .au-eyebrow{font-size:11px;letter-spacing:4px;color:#e6bd86;margin-bottom:14px}
    .au-brand h2{font-family:var(--au-serif);font-size:clamp(30px,3vw,40px);line-height:1.3;margin:0 0 14px;color:#fff;letter-spacing:2px}
    .au-brand .lead{font-size:13px;line-height:1.9;color:#dcc9b2;margin:0 0 26px;max-width:300px}
    .au-points{list-style:none;padding:0;margin:0 0 30px}
    .au-points li{display:flex;align-items:center;gap:10px;font-size:12.5px;color:#e6d7c4;margin-bottom:11px;letter-spacing:.5px}
    .au-points .glyphicon{color:#e6bd86;font-size:13px}
    .au-pic{position:relative;border-radius:12px;overflow:hidden;height:172px;box-shadow:0 16px 36px rgba(0,0,0,.32)}
    .au-pic img{width:100%;height:100%;object-fit:cover;display:block;filter:saturate(1.05)}
    .au-pic::after{content:"";position:absolute;inset:0;background:linear-gradient(0deg,rgba(60,47,34,.28),transparent 55%)}
    .au-foot{position:absolute;left:38px;bottom:14px;font-size:9px;letter-spacing:3px;color:rgba(230,189,134,.55)}

    /* ---- 右侧表单区 ---- */
    .au-panel{flex:1;display:flex;align-items:center;justify-content:center;padding:46px 52px}
    .au-panel-inner{width:100%;max-width:380px}
    .au-panel .eyebrow{font-size:11px;letter-spacing:4px;color:var(--au-caramel);margin-bottom:10px}
    .au-panel h3{font-family:var(--au-serif);font-size:30px;color:var(--au-cocoa);margin:0 0 8px;font-weight:700;letter-spacing:1px}
    .au-panel .sub{font-size:13px;color:var(--au-muted);margin:0 0 28px}
    .au-field{position:relative;margin-bottom:18px}
    .au-input{width:100%;height:48px;border:1px solid var(--au-line);border-radius:10px;background:#fdfaf6;
      padding:0 16px;font-size:14px;color:var(--au-ink);transition:border-color .2s,box-shadow .2s,background .2s;
      outline:none;box-shadow:none}
    .au-input::placeholder{color:#b7a997}
    .au-input:focus{border-color:var(--au-caramel);background:#fff;box-shadow:0 0 0 3px rgba(192,138,78,.12)}
    .au-row{display:flex;align-items:center;justify-content:space-between;margin:2px 0 26px}
    .au-remember{display:inline-flex;align-items:center;gap:7px;font-size:13px;color:var(--au-muted);cursor:pointer}
    .au-remember input{margin:0}
    .au-forgot{font-size:12.5px;color:var(--au-caramel)}
    .au-forgot:hover{color:var(--au-cocoa);text-decoration:underline}
    .au-submit{width:100%;height:50px;border:0;border-radius:10px;color:#fff;font-size:15px;font-weight:600;letter-spacing:3px;
      background:linear-gradient(135deg,var(--au-caramel-l),var(--au-caramel));box-shadow:0 10px 24px rgba(192,138,78,.32);
      transition:transform .2s,box-shadow .2s;cursor:pointer}
    .au-submit:hover{transform:translateY(-2px);box-shadow:0 14px 30px rgba(192,138,78,.42);color:#fff}
    .au-submit:active{transform:translateY(0)}
    .au-divider{display:flex;align-items:center;gap:14px;margin:26px 0 20px;color:var(--au-muted);font-size:12.5px}
    .au-divider::before,.au-divider::after{content:"";flex:1;height:1px;background:var(--au-line)}
    .au-switch{display:block;width:100%;height:46px;line-height:44px;text-align:center;border:1px solid var(--au-caramel);
      border-radius:10px;color:var(--au-caramel);font-size:14px;font-weight:600;letter-spacing:1px;transition:.2s}
    .au-switch:hover{background:var(--au-caramel);color:#fff}
    .au-secure{display:flex;align-items:center;justify-content:center;gap:6px;margin-top:20px;font-size:11px;color:#b0a08e}
    .au-secure .glyphicon{color:#9db38a}
    .au-alert{margin-bottom:18px;font-size:13px;border-radius:8px}
    @media(max-width:900px){
      .au-card{max-width:520px;min-height:auto}
      .au-brand{flex:none;padding:28px 30px}
      .au-logo-row{margin-bottom:26px}
      .au-pic,.au-points{display:none}
      .au-panel{padding:34px 30px}
      .au-deco{opacity:.4}
      .au-deco .dk-1,.au-deco .dk-4{display:none}
    }
    </style>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="au-shell">
  <!-- 四周蛋糕贴图装饰（不拦截点击） -->
  <div class="au-deco" aria-hidden="true">
    <img class="dk dk-1" src="${ctx}/images/goods/c07.jpg" alt="">
    <img class="dk dk-2" src="${ctx}/images/goods/c02.jpg" alt="">
    <img class="dk dk-3" src="${ctx}/images/goods/c08.jpg" alt="">
    <img class="dk dk-4" src="${ctx}/images/goods/c12.jpg" alt="">
    <img class="dk dk-5" src="${ctx}/images/goods/c11.jpg" alt="">
    <img class="dk dk-6" src="${ctx}/images/goods/c03.jpg" alt="">
    <img class="dk dk-7" src="${ctx}/images/goods/c06.jpg" alt="">
    <img class="dk dk-8" src="${ctx}/images/goods/c02.jpg" alt="">
    <img class="dk dk-9" src="${ctx}/images/goods/c10.jpg" alt="">
    <img class="dk dk-10" src="${ctx}/images/goods/c05.jpg" alt="">
    <span class="dt dt-1"></span><span class="dt dt-2"></span><span class="dt dt-3"></span>
    <span class="dt dt-4"></span><span class="dt dt-5"></span><span class="dt dt-6"></span>
    <span class="dt dt-7"></span><span class="dt dt-8"></span><span class="dt dt-9"></span>
    <span class="dt dt-10"></span><span class="dt dt-11"></span><span class="dt dt-12"></span>
    <span class="ring ring-1"></span><span class="ring ring-2"></span>
    <span class="ring ring-3"></span><span class="ring ring-4"></span>
  </div>
  <div class="au-card">
    <!-- 左侧品牌展示 -->
    <aside class="au-brand">
      <div class="au-logo-row">
        <span class="au-logo">🎂</span>
        <span class="au-logo-txt">蛋糕工坊<small>CAKE ATELIER</small></span>
      </div>
      <div class="au-eyebrow">WELCOME BACK · 欢迎回来</div>
      <h2>甜蜜，<br>从这里继续</h2>
      <p class="lead">每日现做，用心烘焙。登录账户，找回属于你的那份甜蜜记忆。</p>
      <ul class="au-points">
        <li><span style="color:#e6bd86;font-weight:700">✓</span> 查看订单，追踪每一份甜蜜配送</li>
        <li><span style="color:#e6bd86;font-weight:700">✓</span> 收藏心动蛋糕，随时一键下单</li>
        <li><span style="color:#e6bd86;font-weight:700">✓</span> 会员专享优惠与新鲜资讯</li>
      </ul>
      <div class="au-pic"><img src="${ctx}/images/goods/c01.jpg" alt="招牌巧克力蛋糕"></div>
      <div class="au-foot">FRESHLY BAKED · MADE WITH LOVE</div>
    </aside>

    <!-- 右侧登录表单 -->
    <div class="au-panel">
      <div class="au-panel-inner">
        <div class="eyebrow">MEMBER LOGIN / 会员登录</div>
        <h3>登录账户</h3>
        <p class="sub">请输入用户名或邮箱与密码</p>

        <c:if test="${param.locked == '1'}">
            <div class="alert alert-danger au-alert">账户已被锁定，请联系管理员解除锁定后再登录！</div>
        </c:if>
        <c:if test="${not empty failMsg}">
            <div class="alert alert-danger au-alert">${failMsg}</div>
        </c:if>
        <c:if test="${not empty msg}">
            <div class="alert alert-success au-alert">${msg}</div>
        </c:if>

        <form action="${ctx}/user_login" method="post">
            <div class="au-field">
                <input type="text" class="au-input" name="ue" placeholder="请输入用户名或邮箱" required="required">
            </div>
            <div class="au-field">
                <input type="password" class="au-input" name="password" placeholder="请输入密码" required="required">
            </div>
            <div class="au-row">
                <label class="au-remember"><input type="checkbox" name="rememberme" value="on"> 记住我（7 天内免登录）</label>
                <a class="au-forgot" href="javascript:;" onclick="if(window.layer){layer.msg('忘记密码请联系客服重置');}">忘记密码？</a>
            </div>
            <input type="hidden" name="redirect" value="${param.redirect}">
            <button type="submit" class="au-submit">登 录</button>
        </form>

        <div class="au-divider">还没有账号？</div>
        <a href="${ctx}/user_register.jsp" class="au-switch">立即注册</a>
        <div class="au-secure"><span style="color:#9db38a;font-weight:700">🔒</span> 您的信息受加密保护，请放心登录</div>
      </div>
    </div>
  </div>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
