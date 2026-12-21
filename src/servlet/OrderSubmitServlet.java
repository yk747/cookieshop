package servlet;

import model.Order;
import model.User;
import service.OrderService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "order_submit", urlPatterns = "/order_submit")
public class OrderSubmitServlet extends HttpServlet {
    private OrderService orderService = new OrderService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User u = (User) request.getSession().getAttribute("user");
        if (u == null) {
            request.setAttribute("msg", "请先登录后再提交订单！");
            request.getRequestDispatcher("/user_login.jsp").forward(request, response);
            return;
        }
        Order o = (Order) request.getSession().getAttribute("order");
        if (o == null || o.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/goods_cart.jsp");
            return;
        }
        o.setUserId(u.getId());
        o.setName(u.getName());
        o.setPhone(u.getPhone());
        o.setAddress(u.getAddress());
        o.setDatetime(new java.util.Date());
        o.setStatus(1);
        o.setPaytype(1);

        int orderId = orderService.submit(o);
        if (orderId == 0) {
            request.setAttribute("msg", "订单提交失败，请稍后重试！");
            request.getRequestDispatcher("/goods_cart.jsp").forward(request, response);
            return;
        }
        request.setAttribute("orderId", orderId);
        request.setAttribute("total", Float.valueOf(o.getTotal()));
        request.setAttribute("typeList", tService.selectTypeList());
        request.getSession().removeAttribute("order");
        request.getRequestDispatcher("/order_success.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
