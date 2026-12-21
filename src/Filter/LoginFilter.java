package Filter;

import model.User;
import service.UserService;
import util.TokenUtils;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;

/**
 * 访问控制 Filter：
 * 1) 管理员专属路径（后台页面、商品增删改查接口、文件上传下载、后台 Ajax）——未登录跳转登录页，已登录非管理员拒绝访问；
 * 2) 仅需登录路径（提交订单）——未登录跳转登录页；
 * 3) 其余前台资源（浏览商品、加入/查看购物车等）——游客可自由访问。
 * 登录成功后按 redirect 参数回到原页面。
 */
public class LoginFilter implements Filter {
    private UserService userService = new UserService();

    @Override
    public void init(FilterConfig config) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
            throws ServletException, IOException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) resp;
        String path = request.getRequestURI().substring(request.getContextPath().length());
        User user = (User) request.getSession().getAttribute("user");

        // 管理员锁定或删除账号后，已登录会话立即失效并提示
        if (user != null) {
            User latest = userService.getUserById(user.getId());
            if (latest == null || latest.isIslocked()) {
                HttpSession session = request.getSession();
                session.removeAttribute("user");
                clearRememberCookie(response, request.getContextPath());
                response.sendRedirect(request.getContextPath() + "/user_login.jsp?locked=1");
                return;
            }
        }

        // 1) 管理员专属：未登录跳登录，已登录非管理员拒绝
        if (isAdminOnly(path)) {
            if (user == null) {
                redirectToLogin(request, response);
                return;
            }
            if (!user.isIsadmin()) {
                deny(request, response, path);
                return;
            }
            chain.doFilter(req, resp);
            return;
        }

        // 2) 仅需登录（游客可加购/查看购物车，但下单必须登录）
        if (isLoginRequired(path) && user == null) {
            redirectToLogin(request, response);
            return;
        }

        chain.doFilter(req, resp);
    }

    /** 仅管理员可访问：后台页面、商品增删改查、文件上传下载、后台 Ajax 接口 */
    private boolean isAdminOnly(String path) {
        return path.startsWith("/admin/")
                || path.equals("/api/goods/search")
                || path.equals("/api/goods/delete")
                || path.equals("/file_download");
    }

    /** 仅需登录：提交订单、个人中心及资料/密码更新、删除退款记录 */
    private boolean isLoginRequired(String path) {
        return path.equals("/order_submit")
                || path.equals("/user_center")
                || path.equals("/user_profile_update")
                || path.equals("/user_password_update")
                || path.equals("/user_order_delete");
    }

    /** 账号被锁定/删除时清除记住我 Cookie */
    private void clearRememberCookie(HttpServletResponse response, String ctx) {
        Cookie cookie = new Cookie(TokenUtils.COOKIE_NAME, "");
        cookie.setMaxAge(0);
        cookie.setPath(ctx == null || ctx.isEmpty() ? "/" : ctx);
        cookie.setHttpOnly(true);
        response.addCookie(cookie);
    }

    /** 未登录：跳转到登录页并携带回跳地址 */
    private void redirectToLogin(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String query = request.getQueryString();
        String target = request.getRequestURI() + (query == null ? "" : "?" + query);
        response.sendRedirect(request.getContextPath() + "/user_login.jsp?redirect="
                + URLEncoder.encode(target, "UTF-8"));
    }

    /** 已登录但非管理员：Ajax 返回 JSON 错误，页面请求返回无权限提示页 */
    private void deny(HttpServletRequest request, HttpServletResponse response, String path)
            throws IOException {
        boolean ajax = "XMLHttpRequest".equals(request.getHeader("X-Requested-With"))
                || path.startsWith("/api/");
        response.setStatus(HttpServletResponse.SC_FORBIDDEN);
        if (ajax) {
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().print("{\"ok\":false,\"msg\":\"无权限：仅管理员可执行此操作\"}");
            return;
        }
        response.setContentType("text/html;charset=UTF-8");
        String ctx = request.getContextPath();
        response.getWriter().print(
                "<!DOCTYPE html><html lang=\"zh-CN\"><head><meta charset=\"UTF-8\">"
                + "<title>无访问权限</title>"
                + "<style>body{font-family:'Microsoft YaHei','PingFang SC',sans-serif;background:#faf9f7;color:#684029;"
                + "display:flex;align-items:center;justify-content:center;min-height:100vh;margin:0}"
                + ".box{max-width:460px;text-align:center;padding:40px;background:#fff;border:1px solid #eae5df;border-radius:2px}"
                + ".box .ico{font-size:52px}.box h2{font-weight:400;letter-spacing:3px;margin:14px 0 10px}"
                + ".box p{color:#9a9a9a;font-size:13px;line-height:1.8;margin-bottom:26px}"
                + ".box a{display:inline-block;background:#684029;color:#fff;padding:11px 28px;text-decoration:none;letter-spacing:2px;font-size:13px}"
                + "</style></head><body><div class=\"box\">"
                + "<div class=\"ico\">&#128274;</div>"
                + "<h2>无访问权限</h2>"
                + "<p>抱歉，商品管理、增删改查与文件上传下载仅对管理员开放。<br>请使用管理员账号登录后再试。</p>"
                + "<a href=\"" + ctx + "/index.jsp\">返回蛋糕工坊首页</a>"
                + "</div></body></html>");
    }

    @Override
    public void destroy() {
    }
}
