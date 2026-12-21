
/**
 * 加入购物车
 * 提示统一走 uxToast（footer.jsp 引入 ux.js）；若页面未引入则回退到 layer.msg
 */
function _tip(msg, type, cb) {
    if (typeof window.uxToast === "function") {
        window.uxToast(msg, type, 1600);
        if (cb) setTimeout(cb, 700);
    } else if (typeof layer !== "undefined") {
        layer.msg(msg, { time: 1000 }, cb);
    } else {
        alert(msg);
        if (cb) cb();
    }
}
function buy(goodid){
	$.post("goods_buy", {goodsid:goodid}, function(data){
		if(data=="ok")
		{
			_tip("已加入购物车", "ok", function(){ location.reload(); });
		}
		else if(data=="fail")
		{
			_tip("库存不足，换个商品试试吧", "warn");
		}
		else
		{
			_tip("操作失败，请稍后再试", "err");
		}
	});
}

function lessen(goodsid){
    $.post("goods_lessen", {goodsid:goodsid}, function(data){
        if(data=="ok"){
            _tip("数量已减少", "info", function(){ location.reload(); });
        }
    });
}

/**
 * 购物车删除
 */
function deletes(goodid){
    $.post("goods_delete", {goodsid:goodid}, function(data){
        if(data=="ok"){
            _tip("已从购物车移除", "ok", function(){ location.reload(); });
        }
    });
}
