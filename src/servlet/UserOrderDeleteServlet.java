package servlet;

import model.User;
import service.OrderService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/** 个人中心：用户删除（隐藏）已取消的订单记录 */
@WebServlet(name = "user_order_delete", urlPatterns = "/user_order_delete")
public class UserOrderDeleteServlet extends HttpServlet {
    private OrderService orderService = new OrderService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/user_login.jsp");
            return;
        }
        String idText = request.getParameter("orderId");
        boolean ok = false;
        try {
            int orderId = Integer.parseInt(idText);
            ok = orderService.hideCanceledOrder(orderId, user.getId());
        } catch (NumberFormatException ignored) {
        }
        response.sendRedirect(request.getContextPath() + "/user_center?deleted=" + (ok ? "1" : "0"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }
}
