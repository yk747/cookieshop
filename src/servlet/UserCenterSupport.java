package servlet;

import model.Order;
import model.User;
import service.OrderService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/** 个人中心页面数据装载：展示表单、错误提示与订单概览共用 */
final class UserCenterSupport {
    private UserCenterSupport() {
    }

    static void render(HttpServletRequest request, HttpServletResponse response,
                       User sessionUser, User formUser, String error, String msg)
            throws ServletException, IOException {
        User account = formUser != null ? formUser : sessionUser;
        request.setAttribute("accountUser", account);
        request.setAttribute("formMode", formUser != null);
        if (error != null) {
            request.setAttribute("centerError", error);
        }
        if (msg != null) {
            request.setAttribute("centerMsg", msg);
        }
        request.setAttribute("typeList", new TypeService().selectTypeList());

        OrderService orderService = new OrderService();
        int userId = sessionUser == null ? 0 : sessionUser.getId();
        request.setAttribute("orderCount", orderService.countOrdersByUser(userId));
        float total = orderService.sumOrdersByUser(userId);
        request.setAttribute("orderTotal", total);
        request.setAttribute("orderTotalText", String.format(java.util.Locale.CHINA, "%.2f", total));
        List<Order> recent = orderService.recentOrdersByUser(userId, 6);
        request.setAttribute("recentOrders", recent == null ? java.util.Collections.<Order>emptyList() : recent);

        List<Order> refunds = orderService.refundOrdersByUser(userId, 5);
        request.setAttribute("refundOrders", refunds == null ? java.util.Collections.<Order>emptyList() : refunds);
        request.setAttribute("refundCount", orderService.countRefundsByUser(userId));
        float refundTotal = orderService.sumRefundsByUser(userId);
        request.setAttribute("refundTotalText", String.format(java.util.Locale.CHINA, "%.2f", refundTotal));

        request.getRequestDispatcher("/user_center.jsp").forward(request, response);
    }
}
