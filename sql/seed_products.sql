-- ============================================================
-- 蛋糕工坊 · 商品数据初始化脚本（可直接用于现有 cookieshop 库）
-- 说明：仅重建 type / goods / recommend 三张表的数据，不触碰用户与订单
-- 图片路径对应 web/images/goods/c01.jpg ~ c12.jpg
-- 用法：mysql -uroot -p --default-character-set=utf8mb4 cookieshop < sql/seed_products.sql
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM recommend;
DELETE FROM goods;
DELETE FROM `type`;
SET FOREIGN_KEY_CHECKS = 1;

-- 分类（id 与首页分类导航图标对应）
INSERT INTO `type`(id, name) VALUES
(1, '奶油蛋糕'),
(2, '慕斯蛋糕'),
(3, '生日蛋糕'),
(4, '巧克力系列'),
(5, '甜点小食'),
(6, '手工曲奇'),
(7, '纸杯蛋糕');

-- 商品：名称 / 封面 / 详情图 / 价格 / 介绍 / 库存 / 分类
INSERT INTO goods(id, name, cover, image1, image2, price, intro, stock, type_id) VALUES
(1, '法式巧克力淋面蛋糕', '/images/goods/c01.jpg', '/images/goods/c01.jpg', '/images/goods/c04.jpg', 198.00,
    '浓郁比利时黑巧克力淋面，搭配绵密榛子奶油与巧克力碎屑，入口丝滑醇厚，是巧克力爱好者的挚爱。', 42, 4),
(2, '草莓酸奶慕斯杯', '/images/goods/c02.jpg', '/images/goods/c02.jpg', '/images/goods/c05.jpg', 28.00,
    '新鲜当季草莓搭配轻盈酸奶慕斯，酸甜清爽、低脂不腻，玻璃杯装便携即食，下午茶的绝佳选择。', 120, 2),
(3, '彩虹星星生日蛋糕', '/images/goods/c03.jpg', '/images/goods/c03.jpg', '/images/goods/c11.jpg', 268.00,
    '缤纷彩虹夹层缀以星星糖霜，为每一个特别的日子增添童话般的惊喜，可写祝福卡片，当日现做。', 25, 3),
(4, '浓情巧克力布朗尼', '/images/goods/c04.jpg', '/images/goods/c04.jpg', '/images/goods/c01.jpg', 36.00,
    '外皮酥脆、内芯湿润的纯正巧克力布朗尼，淋上流心巧克力酱，浓郁可可香一口爆浆。', 88, 5),
(5, '焦糖海盐冰淇淋蛋糕', '/images/goods/c05.jpg', '/images/goods/c05.jpg', '/images/goods/c02.jpg', 158.00,
    '香草冰淇淋与焦糖海盐酱层层交织，顶部脆卷点缀，冰凉甜蜜，夏日限定人气款。', 33, 2),
(6, '树莓鲜奶油蛋糕', '/images/goods/c06.jpg', '/images/goods/c06.jpg', '/images/goods/c03.jpg', 188.00,
    '酸甜树莓与轻盈动物奶油交替堆叠，搭配松软海绵蛋糕胚，果香浓郁，清爽不腻。', 30, 1),
(7, '缤纷彩糖纸杯蛋糕', '/images/goods/c07.jpg', '/images/goods/c07.jpg', '/images/goods/c12.jpg', 22.00,
    '松软蛋糕体配进口奶油霜，撒上五彩糖粒，造型俏皮可爱，儿童聚会与派对的首选。', 150, 7),
(8, '红丝绒奶油杯子蛋糕', '/images/goods/c08.jpg', '/images/goods/c08.jpg', '/images/goods/c07.jpg', 26.00,
    '经典红丝绒蛋糕胚配绵密奶油芝士霜，红艳喜庆，口感湿润细腻，节日送礼倍有面。', 96, 7),
(9, '海盐巧克力软曲奇', '/images/goods/c09.jpg', '/images/goods/c09.jpg', '/images/goods/c04.jpg', 32.00,
    '手工揉制面团融入大块黑巧克力与海盐，外酥内软、微甜回咸，越嚼越香，配咖啡一绝。', 200, 6),
(10, '黑白巧克力淋面蛋糕', '/images/goods/c10.jpg', '/images/goods/c10.jpg', '/images/goods/c01.jpg', 218.00,
    '柔白奶油外层淋上黑巧淋面，点缀巧克力卷，简约高级的配色，送礼自用都显品味。', 20, 4),
(11, '粉色公主生日蛋糕', '/images/goods/c11.jpg', '/images/goods/c11.jpg', '/images/goods/c03.jpg', 288.00,
    '粉嫩渐变淋面搭配彩糖与甜筒装饰，切开是缤纷蛋糕夹层，为小公主打造梦幻生日时刻。', 18, 3),
(12, '樱桃奶油纸杯蛋糕', '/images/goods/c12.jpg', '/images/goods/c12.jpg', '/images/goods/c08.jpg', 24.00,
    '粉嫩奶油霜点缀整颗樱桃与彩糖，口感轻盈香甜，颜值与美味兼备的下午茶小确幸。', 130, 7);

-- 推荐位：type=1 首页热销，type=3 新品上架
INSERT INTO recommend(goods_id, type) VALUES
(1, 1), (3, 1), (11, 1), (4, 1), (6, 1), (8, 1),
(2, 3), (5, 3), (7, 3), (9, 3), (10, 3), (12, 3);

SELECT '分类数' AS item, COUNT(*) AS total FROM `type`
UNION ALL SELECT '商品数', COUNT(*) FROM goods
UNION ALL SELECT '推荐位', COUNT(*) FROM recommend;
