<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>蛋糕工坊 · 用心烘焙每一份甜蜜</title>
    <meta name="description" content="蛋糕工坊，坚持每日现做，选用优质奶油与当季水果，为您烘焙每一份甜蜜。">
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
    <script src="${ctx}/js/layer.js"></script>
    <script src="${ctx}/js/cart.js"></script>
    <%--
      21cake 风格首页：深咖啡棕 + 米杏 + 极简大留白 + 诗意短句。
      样式全部内联（hp- 前缀），避免 IDEA/Tomcat 缓存旧 app.css。
    --%>
    <style>
    :root{
      --hp-cocoa:#684029; --hp-deep:#442818; --hp-tan:#b08a5e;
      --hp-apricot:#d5bfa7; --hp-paper:#fff; --hp-bg:#faf9f7;
      --hp-ink:#282828; --hp-muted:#9a9a9a; --hp-line:#eae5df;
      --hp-price:#a83c30;
      --hp-serif:"Songti SC","Noto Serif SC",STSong,Georgia,serif;
    }
    .hp-page{background:var(--hp-bg);color:var(--hp-ink);letter-spacing:.4px}
    .hp-page *{box-sizing:border-box}
    .hp-page a{color:inherit;text-decoration:none}
    .hp-page img{display:block;max-width:100%}
    .hp-wrap{width:1180px;max-width:92%;margin:0 auto}

    /* 1. HERO：超大图 + 诗意短句，无遮罩，文字落在图片暖色区 */
    .hp-hero{position:relative;overflow:hidden;background:#efe9e2}
    .hp-hero .carousel-inner>.item>img{width:100%;height:auto;display:block}
    .hp-hero .carousel-caption{left:10%;right:auto;bottom:auto;top:50%;transform:translateY(-50%);
      text-align:left;max-width:520px;z-index:2;padding:0;color:var(--hp-deep)}
    .hp-eyebrow{font-size:11px;letter-spacing:5px;color:var(--hp-cocoa);display:flex;align-items:center;gap:14px;margin-bottom:24px;font-weight:600}
    .hp-eyebrow::before{content:"";width:36px;height:1px;background:var(--hp-cocoa)}
    .hp-hero .carousel-caption h1{font-family:var(--hp-serif);font-size:clamp(32px,3.6vw,52px);line-height:1.35;
      font-weight:400;margin:0 0 22px;letter-spacing:3px;color:var(--hp-deep)}
    .hp-hero .carousel-caption p{font-size:14px;line-height:2;color:#5e4835;margin:0 0 32px;max-width:430px;letter-spacing:1px}
    .hp-btn{display:inline-flex;align-items:center;gap:16px;background:var(--hp-cocoa);color:#fff!important;
      padding:15px 30px;font-size:13px;letter-spacing:3px;border:0;border-radius:0;transition:.25s}
    .hp-btn:hover{background:var(--hp-deep);color:#fff!important}
    .hp-btn span{font-size:18px;line-height:1;transition:transform .25s}
    .hp-btn:hover span{transform:translateX(5px)}
    .hp-hero .carousel-control{width:6%;background:none;opacity:.5;z-index:3;font-size:30px;color:var(--hp-cocoa);text-shadow:none}
    .hp-hero .carousel-control:hover{opacity:1}
    .hp-hero .carousel-indicators{z-index:3;bottom:24px;margin:0}
    .hp-hero .carousel-indicators li{width:7px;height:7px;border:none;border-radius:50%;margin:0 5px;background:rgba(104,64,41,.3)}
    .hp-hero .carousel-indicators li.active{width:7px;background:var(--hp-cocoa)}

    /* 2. 品牌宣言 */
    .hp-manifesto{background:var(--hp-paper);text-align:center;padding:70px 20px 64px;border-bottom:1px solid var(--hp-line)}
    .hp-manifesto .en{font-size:10px;letter-spacing:6px;color:var(--hp-tan);margin-bottom:20px}
    .hp-manifesto h2{font-family:var(--hp-serif);font-size:clamp(21px,2.4vw,30px);font-weight:400;
      color:var(--hp-cocoa);letter-spacing:5px;margin:0;line-height:1.7}
    .hp-manifesto .rule{width:1px;height:38px;background:var(--hp-line);margin:24px auto 0}

    /* 通用标题 */
    .hp-section{padding:82px 0 0}
    .hp-sec-head{display:flex;align-items:flex-end;justify-content:space-between;margin-bottom:38px}
    .hp-sec-head .en{font-size:10px;letter-spacing:5px;color:var(--hp-tan);margin-bottom:12px;display:block}
    .hp-sec-head h3{font-family:var(--hp-serif);font-size:30px;font-weight:400;color:var(--hp-cocoa);margin:0;letter-spacing:4px}
    .hp-sec-head .more{font-size:12px;color:var(--hp-muted);letter-spacing:2px;border-bottom:1px solid var(--hp-line);padding-bottom:5px;transition:.2s}
    .hp-sec-head .more:hover{color:var(--hp-cocoa);border-color:var(--hp-cocoa)}

    /* 3. 场景分类：精致拼图 */
    .hp-collections{display:grid;grid-template-columns:repeat(4,1fr);gap:14px}
    .hp-coll{position:relative;height:200px;overflow:hidden;background:#ddd;display:block;border-radius:0}
    .hp-coll:first-child{grid-row:span 2;height:414px}
    .hp-coll img{width:100%;height:100%;object-fit:cover;transition:transform .6s ease}
    .hp-coll:hover img{transform:scale(1.05)}
    .hp-shade{position:absolute;inset:0;background:linear-gradient(0deg,rgba(40,24,14,.78) 0%,rgba(40,24,14,.12) 55%,rgba(40,24,14,.02) 100%)}
    .hp-label{position:absolute;left:22px;bottom:22px;color:#fff}
    .hp-num{font-size:10px;letter-spacing:3px;color:var(--hp-apricot)}
    .hp-cn{font-family:var(--hp-serif);font-size:21px;font-weight:400;margin-top:8px;letter-spacing:3px}
    .hp-coll:first-child .hp-cn{font-size:28px}
    .hp-arrow{position:absolute;right:20px;bottom:24px;color:#fff;font-size:16px;opacity:.85}

    /* 4. 招牌主推：深棕沉浸 */
    .hp-signature{margin-top:84px;background:var(--hp-deep);color:#f0e6d8;overflow:hidden}
    .hp-signature .row2{display:grid;grid-template-columns:1.1fr 1fr;align-items:stretch}
    .hp-signature .pic{min-height:440px;position:relative;overflow:hidden}
    .hp-signature .pic img{width:100%;height:100%;object-fit:cover;position:absolute;inset:0}
    .hp-signature .tag{position:absolute;top:28px;left:28px;background:var(--hp-cocoa);color:#fff;font-size:10px;letter-spacing:3px;padding:9px 16px}
    .hp-signature .txt{padding:60px 8%;display:flex;flex-direction:column;justify-content:center}
    .hp-signature .en{font-size:10px;letter-spacing:5px;color:var(--hp-apricot);margin-bottom:18px}
    .hp-signature h3{font-family:var(--hp-serif);font-size:clamp(27px,3vw,40px);line-height:1.4;margin:0 0 20px;color:#fff;letter-spacing:2px;font-weight:400}
    .hp-signature p{font-size:13px;line-height:2.1;color:#c9b49c;margin:0 0 28px;max-width:440px;letter-spacing:1px}
    .hp-price{font-family:var(--hp-serif);font-size:30px;color:var(--hp-apricot);margin-bottom:28px;font-weight:400}
    .hp-price small{font-size:14px;margin-right:3px}
    .hp-signature .hp-btn{display:inline-flex;align-self:flex-start;background:transparent;border:1px solid var(--hp-apricot);color:var(--hp-apricot)!important;padding:13px 30px}
    .hp-signature .hp-btn:hover{background:var(--hp-apricot);color:var(--hp-deep)!important}

    /* 5/6. 商品卡：白底直角极简 */
    .hp-goods-row{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
    .hp-card{background:#fff;border:1px solid var(--hp-line);transition:.28s;position:relative}
    .hp-card:hover{border-color:var(--hp-apricot);box-shadow:var(--sh-2);transform:translateY(-3px)}
    .hp-card .img{position:relative;height:230px;overflow:hidden;background:#f6f3ef}
    .hp-card .img img{width:100%;height:100%;object-fit:cover;transition:transform .5s}
    .hp-card:hover .img img{transform:scale(1.05)}
    .hp-rank{position:absolute;top:0;left:0;background:var(--hp-cocoa);color:#fff;font-size:11px;letter-spacing:2px;padding:7px 13px;font-family:Georgia,serif}
    .hp-new{position:absolute;top:0;left:0;background:var(--hp-tan);color:#fff;font-size:10px;letter-spacing:2px;padding:7px 13px}
    .hp-card .body{padding:20px 18px 22px}
    .hp-name{font-family:var(--hp-serif);font-size:17px;font-weight:400;color:var(--hp-cocoa);letter-spacing:1px;margin-bottom:10px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
    .hp-desc{font-size:12px;color:var(--hp-muted);line-height:1.7;height:40px;overflow:hidden;margin-bottom:16px;letter-spacing:.5px}
    .hp-foot{display:flex;align-items:center;justify-content:space-between;border-top:1px solid var(--hp-line);padding-top:16px}
    .hp-foot .hp-price{font-size:22px;margin:0}
    .hp-cart{border:1px solid var(--hp-cocoa);color:var(--hp-cocoa);font-size:11px;letter-spacing:2px;padding:8px 14px;transition:.2s;white-space:nowrap}
    .hp-cart:hover{background:var(--hp-cocoa);color:#fff}
    .hp-sec-tail{text-align:center;margin-top:40px}
    .hp-sec-tail a{display:inline-block;border:1px solid var(--hp-cocoa);color:var(--hp-cocoa);font-size:12px;letter-spacing:3px;padding:13px 40px;transition:.2s}
    .hp-sec-tail a:hover{background:var(--hp-cocoa);color:#fff}

    /* 7. 品牌故事 */
    .hp-story{margin-top:90px;padding:76px 0;background:var(--hp-cocoa);color:#e8dac8;overflow:hidden}
    .hp-story .grid{display:grid;grid-template-columns:1.15fr 1fr;gap:70px;align-items:center}
    .hp-story .en{font-size:10px;letter-spacing:5px;color:var(--hp-apricot);margin-bottom:20px;display:block}
    .hp-story h3{font-family:var(--hp-serif);font-size:clamp(25px,3vw,36px);line-height:1.5;margin:0 0 24px;color:#fff;letter-spacing:2px;font-weight:400}
    .hp-story p{font-size:13px;line-height:2.2;color:#cbb69d;margin-bottom:14px;letter-spacing:.5px}
    .hp-stats{display:grid;grid-template-columns:1fr 1fr;gap:1px;background:rgba(213,191,167,.2)}
    .hp-stat{background:var(--hp-cocoa);padding:30px 18px;text-align:center}
    .hp-stat b{font-family:var(--hp-serif);font-size:34px;color:var(--hp-apricot);display:block;line-height:1;font-weight:400}
    .hp-stat b sup{font-size:14px}
    .hp-stat span{font-size:11px;color:#bda88f;letter-spacing:3px;display:block;margin-top:12px}

    @media(max-width:991px){
      .hp-collections{grid-template-columns:repeat(2,1fr)}
      .hp-coll:first-child{grid-row:auto;height:200px}
      .hp-coll:first-child .hp-cn{font-size:21px}
      .hp-goods-row{grid-template-columns:repeat(2,1fr)}
      .hp-signature .row2,.hp-story .grid{grid-template-columns:1fr}
      .hp-signature .pic{min-height:300px}
    }
    @media(max-width:560px){
      .hp-hero .carousel-caption{left:6%;right:6%;max-width:none}
      .hp-sec-head h3{font-size:24px}
      .hp-goods-row{gap:12px}
      .hp-stats{gap:1px}
    }
    </style>
</head>
<body>
<jsp:include page="/header.jsp"/>

<div class="hp-page">

<!-- ============ 1. 主视觉轮播 ============ -->
<div id="homeSlider" class="carousel slide hp-hero" data-ride="carousel" data-interval="5200">
    <ol class="carousel-indicators">
        <li data-target="#homeSlider" data-slide-to="0" class="active"></li>
        <li data-target="#homeSlider" data-slide-to="1"></li>
        <li data-target="#homeSlider" data-slide-to="2"></li>
    </ol>
    <div class="carousel-inner" role="listbox">
        <div class="item active">
            <img src="${ctx}/images/banner/banner-1.jpg" alt="鲜花生日蛋糕">
            <div class="carousel-caption">
                <div class="hp-eyebrow">FRESH · 当日现做</div>
                <h1>新摘的鲜花，<br>刚打的奶油。</h1>
                <p>东有机红颜，佐以进口奶油。<br>为每一个值得纪念的日子，留一份甜。</p>
                <a href="${ctx}/goods_list?typeid=3" class="hp-btn">选购生日蛋糕 <span>›</span></a>
            </div>
        </div>
        <div class="item">
            <img src="${ctx}/images/banner/banner-2.jpg" alt="法式巧克力蛋糕">
            <div class="carousel-caption">
                <div class="hp-eyebrow">COCOA · 味觉盛宴</div>
                <h1>醇厚可可，<br>一口沦陷。</h1>
                <p>甄选比利时进口巧克力，匠心慢烘。<br>浓郁丝滑，是给巧克力爱好者的情书。</p>
                <a href="${ctx}/goods_list?typeid=4" class="hp-btn">探索巧克力 <span>›</span></a>
            </div>
        </div>
        <div class="item">
            <img src="${ctx}/images/banner/banner-3.jpg" alt="缤纷纸杯蛋糕">
            <div class="carousel-caption">
                <div class="hp-eyebrow">SWEET · 甜蜜惊喜</div>
                <h1>缤纷小点，<br>治愈好心情。</h1>
                <p>颜值与美味兼备的纸杯蛋糕，<br>是下午茶与聚会里的快乐担当。</p>
                <a href="${ctx}/goods_list?typeid=7" class="hp-btn">看看纸杯蛋糕 <span>›</span></a>
            </div>
        </div>
    </div>
    <a class="left carousel-control" href="#homeSlider" data-slide="prev"><span class="glyphicon glyphicon-chevron-left"></span></a>
    <a class="right carousel-control" href="#homeSlider" data-slide="next"><span class="glyphicon glyphicon-chevron-right"></span></a>
</div>

<!-- ============ 2. 品牌宣言 ============ -->
<div class="hp-manifesto">
    <div class="en">OUR PHILOSOPHY</div>
    <h2>一块好蛋糕，是对生活最温柔的认真</h2>
    <div class="rule"></div>
</div>

<!-- ============ 3. 场景化分类 ============ -->
<div class="hp-section">
    <div class="hp-wrap">
        <div class="hp-sec-head">
            <div><span class="en">COLLECTIONS / 精选分类</span><h3>总有一款甜，治愈你的此刻</h3></div>
            <a class="more" href="${ctx}/goods_list">查看全部 ›</a>
        </div>
        <div class="hp-collections">
            <c:forEach items="${typeList}" var="t" varStatus="st">
                <c:choose>
                    <c:when test="${t.id == 1}"><c:set var="cimg" value="c06.jpg"/><c:set var="cen" value="CREAM"/></c:when>
                    <c:when test="${t.id == 2}"><c:set var="cimg" value="c02.jpg"/><c:set var="cen" value="MOUSSE"/></c:when>
                    <c:when test="${t.id == 3}"><c:set var="cimg" value="c03.jpg"/><c:set var="cen" value="BIRTHDAY"/></c:when>
                    <c:when test="${t.id == 4}"><c:set var="cimg" value="c01.jpg"/><c:set var="cen" value="CHOCOLATE"/></c:when>
                    <c:when test="${t.id == 5}"><c:set var="cimg" value="c04.jpg"/><c:set var="cen" value="DESSERT"/></c:when>
                    <c:when test="${t.id == 6}"><c:set var="cimg" value="c09.jpg"/><c:set var="cen" value="COOKIE"/></c:when>
                    <c:when test="${t.id == 7}"><c:set var="cimg" value="c07.jpg"/><c:set var="cen" value="CUPCAKE"/></c:when>
                    <c:otherwise><c:set var="cimg" value="c07.jpg"/><c:set var="cen" value="SWEET"/></c:otherwise>
                </c:choose>
                <a class="hp-coll" href="${ctx}/goods_list?typeid=${t.id}">
                    <img src="${ctx}/images/goods/${cimg}" alt="${t.name}" loading="lazy">
                    <div class="hp-shade"></div>
                    <div class="hp-label">
                        <div class="hp-num">${st.index + 1 < 10 ? '0' : ''}${st.index + 1} / ${cen}</div>
                        <div class="hp-cn">${t.name}</div>
                    </div>
                    <span class="hp-arrow">›</span>
                </a>
            </c:forEach>
        </div>
    </div>
</div>

<!-- ============ 4. 招牌主推 ============ -->
<c:if test="${not empty hotList}">
<c:set var="sg" value="${hotList[0]}"/>
<div class="hp-signature">
    <div class="hp-wrap">
        <div class="row2">
            <div class="pic">
                <img src="${ctx}${sg.cover}" alt="${sg.name}" loading="lazy">
                <span class="tag">SIGNATURE · 本季招牌</span>
            </div>
            <div class="txt">
                <div class="en">CRAFTED WITH CARE</div>
                <h3>${sg.name}</h3>
                <p>${sg.intro}</p>
                <div class="hp-price"><small>￥</small>${sg.price.intValue()}</div>
                <a class="hp-btn" href="${ctx}/goods_detail?id=${sg.id}">立即选购 <span>›</span></a>
            </div>
        </div>
    </div>
</div>
</c:if>

<!-- ============ 5. 热销榜 ============ -->
<div class="hp-section">
    <div class="hp-wrap">
        <div class="hp-sec-head">
            <div><span class="en">BEST SELLERS / 人气榜</span><h3>大家都在买</h3></div>
            <a class="more" href="${ctx}/goods_list">查看全部 ›</a>
        </div>
        <div class="hp-goods-row">
            <c:forEach items="${hotList}" var="g" varStatus="st">
                <div class="hp-card">
                    <div class="img">
                        <a href="${ctx}/goods_detail?id=${g.id}"><img src="${ctx}${g.cover}" alt="${g.name}" loading="lazy"></a>
                        <span class="hp-rank">${st.index + 1 < 10 ? '0' : ''}${st.index + 1}</span>
                    </div>
                    <div class="body">
                        <div class="hp-name"><a href="${ctx}/goods_detail?id=${g.id}">${g.name}</a></div>
                        <div class="hp-desc">${g.intro}</div>
                        <div class="hp-foot">
                            <div class="hp-price"><small>￥</small>${g.price.intValue()}</div>
                            <a href="javascript:buy(${g.id});" class="hp-cart">加入购物车</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <div class="hp-sec-tail"><a href="${ctx}/goods_list">查看全部商品 ›</a></div>
    </div>
</div>

<!-- ============ 6. 新品上架 ============ -->
<div class="hp-section">
    <div class="hp-wrap">
        <div class="hp-sec-head">
            <div><span class="en">NEW ARRIVALS / 新鲜出炉</span><h3>新品上架</h3></div>
            <a class="more" href="${ctx}/goods_list">查看全部 ›</a>
        </div>
        <div class="hp-goods-row">
            <c:forEach items="${newList}" var="g">
                <div class="hp-card">
                    <div class="img">
                        <a href="${ctx}/goods_detail?id=${g.id}"><img src="${ctx}${g.cover}" alt="${g.name}" loading="lazy"></a>
                        <span class="hp-new">NEW</span>
                    </div>
                    <div class="body">
                        <div class="hp-name"><a href="${ctx}/goods_detail?id=${g.id}">${g.name}</a></div>
                        <div class="hp-desc">${g.intro}</div>
                        <div class="hp-foot">
                            <div class="hp-price"><small>￥</small>${g.price.intValue()}</div>
                            <a href="javascript:buy(${g.id});" class="hp-cart">加入购物车</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<!-- ============ 7. 品牌故事 ============ -->
<div class="hp-story">
    <div class="hp-wrap">
        <div class="grid">
            <div>
                <span class="en">ABOUT US / 关于我们</span>
                <h3>用心烘焙<br>让每一口都值得回味</h3>
                <p>蛋糕工坊创立至今，始终坚持"新鲜、品质、用心"的理念。我们只选用优质奶油与当季新鲜水果，每日限量现做，拒绝任何添加剂与隔夜库存。</p>
                <p>从选材到烘焙，从包装到配送，每一个环节都倾注匠心，只为把最甜蜜的幸福味道，送到您的手中。</p>
            </div>
            <div class="hp-stats">
                <div class="hp-stat"><b>10<sup>万+</sup></b><span>甜蜜顾客</span></div>
                <div class="hp-stat"><b>5000<sup>+</sup></b><span>好评如潮</span></div>
                <div class="hp-stat"><b>12<sup>款</sup></b><span>精选美味</span></div>
                <div class="hp-stat"><b>99<sup>%</sup></b><span>满意度</span></div>
            </div>
        </div>
    </div>
</div>

</div>

<jsp:include page="/footer.jsp"/>
</body>
</html>
