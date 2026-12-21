package servlet;

import model.User;
import service.UserService;
import util.TokenUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/** 个人中心：修改登录密码，成功后同步刷新“记住我”令牌 */
@WebServlet(name = "user_password_update", urlPatterns = "/user_password_update")
public class UserPasswordUpdateServlet extends HttpServlet {
    private UserService uService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/user_center");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User sessionUser = (User) request.getSession().getAttribute("user");
        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/user_login.jsp");
            return;
        }
        String oldPwd = request.getParameter("oldPassword");
        String newPwd = request.getParameter("newPassword");
        String confirmPwd = request.getParameter("confirmPassword");
        String error = uService.changePassword(sessionUser, oldPwd, newPwd, confirmPwd);
        if (error != null) {
            UserCenterSupport.render(request, response, sessionUser, null, error, null);
            return;
        }
        refreshRememberMe(request, response, sessionUser);
        response.sendRedirect(request.getContextPath() + "/user_center?pwdUpdated=1");
    }

    private void refreshRememberMe(HttpServletRequest request, HttpServletResponse response, User user) {
        Cookie[] cookies = request.getCookies();
        if (cookies == null) {
            return;
        }
        boolean exists = false;
        for (Cookie c : cookies) {
            if (TokenUtils.COOKIE_NAME.equals(c.getName())) {
                exists = true;
                break;
            }
        }
        if (!exists) {
            return;
        }
        Cookie cookie = new Cookie(TokenUtils.COOKIE_NAME, TokenUtils.buildCookieValue(user));
        String ctx = request.getContextPath();
        cookie.setPath(ctx == null || ctx.isEmpty() ? "/" : ctx);
        cookie.setMaxAge(TokenUtils.COOKIE_MAX_AGE);
        cookie.setHttpOnly(true);
        response.addCookie(cookie);
    }
}
