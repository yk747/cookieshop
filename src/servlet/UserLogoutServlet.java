package servlet;

import util.OnlineUserManager;
import util.TokenUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "user_logout", urlPatterns = "/user_logout")
public class UserLogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        OnlineUserManager.remove(session);
        session.invalidate();

        Cookie cookie = new Cookie(TokenUtils.COOKIE_NAME, "");
        cookie.setMaxAge(0);
        String ctx = request.getContextPath();
        cookie.setPath(ctx == null || ctx.isEmpty() ? "/" : ctx);
        response.addCookie(cookie);

        // 退出登录后回到“蛋糕工坊”首页
        response.sendRedirect(ctx + "/index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
