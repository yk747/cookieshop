/**
 * 蛋糕工坊 · 全站体验增强脚本
 * 依赖 jQuery。提供：统一 Toast、返回顶部、进入视口淡入。
 * 通过 footer.jsp 全站引入；若某页未引 footer，可单独引入本文件。
 */
(function (win, $) {
    "use strict";

    /* ---------- 统一 Toast ---------- */
    var wrap = null;
    function ensureWrap() {
        if (!wrap || !wrap.length) {
            wrap = $('<div class="ux-toast-wrap"></div>');
            $("body").append(wrap);
        }
        return wrap;
    }

    /**
     * 轻提示
     * @param {string} msg  文案
     * @param {string} type ok | warn | err | info
     * @param {number} duration 毫秒，0 表示不自动关闭
     */
    function uxToast(msg, type, duration) {
        type = type || "info";
        // 全站提示统一 3 秒后自动消失，传入更短的时间也以 3 秒为准
        duration = duration == null ? 3000 : Math.max(3000, duration);
        var icons = { ok: "✓", warn: "!", err: "×", info: "i" };
        var $w = ensureWrap();
        var $t = $('<div class="ux-toast ' + type + '">')
            .append('<span class="ux-toast-ico">' + (icons[type] || "i") + "</span>")
            .append('<span class="ux-toast-msg"></span>');
        $t.find(".ux-toast-msg").text(msg);
        $w.append($t);
        if (duration > 0) {
            setTimeout(function () {
                $t.css({ opacity: 0, transform: "translateY(-10px)", transition: "all .25s" });
                setTimeout(function () { $t.remove(); }, 260);
            }, duration);
        }
        return $t;
    }
    win.uxToast = uxToast;

    /* ---------- 全站提示 3 秒自动消失 ---------- */
    var AUTO_MS = 3000;
    var ALERT_SELECTOR = ".alert, .uc-alert, .au-alert, .ud-alert";

    function autoDismiss($el) {
        if (!$el || !$el.length || $el.data("uxAutoDismiss")) return;
        $el.data("uxAutoDismiss", true);
        win.setTimeout(function () {
            if (!$.contains(document, $el[0])) return;
            $el.stop(true, true).animate({ opacity: 0 }, 350, function () {
                $el.slideUp(180, function () { $el.remove(); });
            });
        }, AUTO_MS);
    }

    function initAutoDismissAlerts() {
        $(ALERT_SELECTOR).each(function () { autoDismiss($(this)); });
        if (win.MutationObserver) {
            var mo = new win.MutationObserver(function (mutations) {
                mutations.forEach(function (m) {
                    $(m.addedNodes).each(function () {
                        var $node = $(this);
                        if ($node.is(ALERT_SELECTOR)) autoDismiss($node);
                        $node.find(ALERT_SELECTOR).each(function () { autoDismiss($(this)); });
                    });
                });
            });
            mo.observe(document.body, { childList: true, subtree: true });
        }
    }

    // layer.msg 默认 3 秒，这里统一包装为 3 秒
    if (win.layer && typeof win.layer.msg === "function") {
        var layerMsg = win.layer.msg;
        win.layer.msg = function (content, options, callback) {
            if (typeof options === "function") { callback = options; options = {}; }
            options = options || {};
            options.time = AUTO_MS;
            return layerMsg.call(win.layer, content, options, callback);
        };
    }
    // 原生 alert 也改为可自动消失的统一提示
    win.alert = function (msg) { uxToast(msg, "warn"); };

    /* ---------- 返回顶部 ---------- */
    function initBackToTop() {
        if ($(".ux-top").length) return;
        var $btn = $('<button type="button" class="ux-top" title="返回顶部" aria-label="返回顶部">↑</button>');
        $("body").append($btn);
        $(win).on("scroll", function () {
            if ($(win).scrollTop() > 320) $btn.addClass("show");
            else $btn.removeClass("show");
        });
        $btn.on("click", function () {
            $("html, body").animate({ scrollTop: 0 }, 380);
        });
    }

    /* ---------- 进入视口淡入 ---------- */
    function initReveal() {
        var $els = $(".ux-reveal");
        if (!$els.length) return;
        if (!("IntersectionObserver" in win)) {
            $els.addClass("in");
            return;
        }
        var io = new IntersectionObserver(function (entries) {
            entries.forEach(function (e) {
                if (e.isIntersecting) {
                    $(e.target).addClass("in");
                    io.unobserve(e.target);
                }
            });
        }, { threshold: 0.08 });
        $els.each(function () { io.observe(this); });
    }

    $(function () {
        initBackToTop();
        initReveal();
        initAutoDismissAlerts();
    });
})(window, jQuery);
