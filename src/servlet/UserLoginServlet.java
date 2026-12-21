package servlet;

import model.User;
import service.UserService;
import util.OnlineUserManager;
import util.TokenUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "user_login", urlPatterns = "/user_login")
public class UserLoginServlet extends HttpServlet {
    private UserService uService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String ue = request.getParameter("ue");
        String password = request.getParameter("password");
        User user = uService.login(ue, password);
        if (user == null) {
            request.setAttribute("failMsg", "用户名，邮箱或者密码错误，请重新登录！");
            request.getRequestDispatcher("/user_login.jsp").forward(request, response);
            return;
        }
        if (user.isIslocked()) {
            request.setAttribute("failMsg", "账户已被锁定，请联系管理员解除锁定后再登录！");
            request.getRequestDispatcher("/user_login.jsp").forward(request, response);
            return;
        }

        OnlineUserManager.add(request.getSession(), user);

        // 进阶层-类别二：勾选“记住我”后写入 7 天有效的加密 Token Cookie
        String remember = request.getParameter("rememberme");
        boolean checked = "on".equals(remember) || "true".equals(remember) || "1".equals(remember);
        Cookie cookie = new Cookie(TokenUtils.COOKIE_NAME,
                checked ? TokenUtils.buildCookieValue(user) : "");
        cookie.setMaxAge(checked ? TokenUtils.COOKIE_MAX_AGE : 0);
        String ctx = request.getContextPath();
        cookie.setPath(ctx == null || ctx.isEmpty() ? "/" : ctx);
        cookie.setHttpOnly(true);
        response.addCookie(cookie);

        String redirect = request.getParameter("redirect");
        if (redirect != null && redirect.startsWith(ctx + "/") && !redirect.contains("user_login")) {
            response.sendRedirect(redirect);
        } else {
            // 直接登录时首先进入“蛋糕工坊”首页；受保护页面触发的登录仍按 redirect 回跳
            response.sendRedirect(ctx + "/index.jsp");
        }
    }
}
