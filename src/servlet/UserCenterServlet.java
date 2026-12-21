package servlet;

import model.User;
import service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/** 个人中心首页：展示账号资料与订单概览 */
@WebServlet(name = "user_center", urlPatterns = "/user_center")
public class UserCenterServlet extends HttpServlet {
    private UserService uService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User sessionUser = (User) session.getAttribute("user");
        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/user_login.jsp?redirect="
                    + java.net.URLEncoder.encode(request.getRequestURI(), "UTF-8"));
            return;
        }
        // 从数据库刷新，避免其他页面改过资料后这里仍显示旧 Session 副本
        User fresh = uService.getUserById(sessionUser.getId());
        if (fresh != null) {
            sessionUser = fresh;
            session.setAttribute("user", fresh);
        }
        UserCenterSupport.render(request, response, sessionUser, null, null, null);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
