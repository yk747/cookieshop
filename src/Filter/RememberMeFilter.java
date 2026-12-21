package Filter;

import model.User;
import service.UserService;
import util.OnlineUserManager;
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

/**
 * 进阶层-类别二：Session 失效但存在 rememberMe Cookie 时，校验令牌并自动登录。
 */
public class RememberMeFilter implements Filter {

    private UserService userService = new UserService();

    @Override
    public void init(FilterConfig config) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
            throws ServletException, IOException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            Cookie[] cookies = request.getCookies();
            if (cookies != null) {
                for (Cookie cookie : cookies) {
                    if (TokenUtils.COOKIE_NAME.equals(cookie.getName())) {
                        String[] parts = TokenUtils.parseCookieValue(cookie.getValue());
                        if (parts != null) {
                            User user = userService.getUserByUsername(parts[0]);
                            if (user != null && user.isIslocked()) {
                                // 锁定账号禁止自动登录，并清除记住我令牌
                                clearRememberCookie((HttpServletResponse) resp, request.getContextPath());
                            } else if (TokenUtils.verify(user, parts[1])) {
                                OnlineUserManager.add(session, user);
                            }
                        }
                        break;
                    }
                }
            }
        }
        chain.doFilter(req, resp);
    }

    /** 清除记住我 Cookie，避免锁定账号反复触发自动登录 */
    private void clearRememberCookie(HttpServletResponse response, String ctx) {
        Cookie cookie = new Cookie(TokenUtils.COOKIE_NAME, "");
        cookie.setMaxAge(0);
        cookie.setPath(ctx == null || ctx.isEmpty() ? "/" : ctx);
        cookie.setHttpOnly(true);
        response.addCookie(cookie);
    }

    @Override
    public void destroy() {
    }
}
