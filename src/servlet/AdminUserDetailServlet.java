package servlet;

import model.AdminUserView;
import service.AdminUserService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/** 后台：普通会员详情，展示资料、订单与所购商品 */
@WebServlet(name = "admin_user_detail", urlPatterns = "/admin/user_detail")
public class AdminUserDetailServlet extends HttpServlet {
    private AdminUserService uService = new AdminUserService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id;
        try {
            id = Integer.parseInt(request.getParameter("id"));
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/admin/user_manage");
            return;
        }
        AdminUserView user = uService.getUserDetail(id);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/admin/user_manage");
            return;
        }
        request.setAttribute("detailUser", user);
        request.setAttribute("orders", uService.getUserOrders(id, 30));
        request.setAttribute("purchases", uService.getUserPurchases(id, 100));
        request.setAttribute("typeList", tService.selectTypeList());
        request.getRequestDispatcher("/admin/user_detail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
