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

/** 个人中心：保存个人资料；成功后刷新 Session 中的用户对象与“记住我”令牌 */
@WebServlet(name = "user_profile_update", urlPatterns = "/user_profile_update")
public class UserProfileUpdateServlet extends HttpServlet {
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

        User form = new User();
        form.setId(sessionUser.getId());
        form.setUsername(request.getParameter("username"));
        form.setEmail(request.getParameter("email"));
        form.setName(request.getParameter("name"));
        form.setPhone(request.getParameter("phone"));
        form.setAddress(request.getParameter("address"));
        form.setPassword(sessionUser.getPassword());
        form.setIsadmin(sessionUser.isIsadmin());
        form.setIsvalidate(sessionUser.isIsvalidate());

        String error = uService.validateProfile(form);
        if (error == null && !uService.updateProfile(form)) {
            error = "保存失败，请稍后重试";
        }
        if (error != null) {
            UserCenterSupport.render(request, response, sessionUser, form, error, null);
            return;
        }

        User updated = uService.getUserById(form.getId());
        request.getSession().setAttribute("user", updated == null ? form : updated);
        refreshRememberMe(request, response, updated == null ? form : updated);
        response.sendRedirect(request.getContextPath() + "/user_center?updated=1");
    }

    /** 用户名变更会使旧令牌失效，若浏览器保留“记住我”则同步刷新 */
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
