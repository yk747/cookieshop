package servlet;

import model.AdminUserView;
import model.User;
import service.AdminUserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/** 后台：管理员对普通会员的资料编辑、锁定、取消订单、密码重置与删除 */
@WebServlet(name = "admin_user_update", urlPatterns = "/admin/user_update")
public class AdminUserUpdateServlet extends HttpServlet {
    private AdminUserService uService = new AdminUserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/user_manage");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String action = request.getParameter("action");
        int id = parseId(request.getParameter("id"));
        String ctx = request.getContextPath();
        if (id <= 0) {
            session.setAttribute("adminUserError", "用户编号无效");
            response.sendRedirect(ctx + "/admin/user_manage");
            return;
        }

        if ("lock".equals(action)) {
            User admin = (User) session.getAttribute("user");
            String adminPassword = request.getParameter("adminPassword");
            if (admin == null || !uService.verifyAdminPassword(admin.getId(), adminPassword)) {
                session.setAttribute("adminUserError", "管理员登录密码不正确，锁定操作已取消");
                response.sendRedirect(ctx + "/admin/user_detail?id=" + id);
                return;
            }
            boolean locked = "1".equals(request.getParameter("locked"));
            boolean ok = uService.updateLocked(id, locked);
            session.setAttribute(ok ? "adminUserMsg" : "adminUserError",
                    ok ? (locked ? "账号已锁定，该会员将无法登录" : "账号已解除锁定，可以正常登录")
                       : "操作失败：只能管理普通会员");
            response.sendRedirect(ctx + "/admin/user_detail?id=" + id);
            return;
        }

        if ("cancel_order".equals(action)) {
            int orderId = parseId(request.getParameter("orderId"));
            boolean ok = orderId > 0 && uService.cancelUserOrder(orderId, id);
            session.setAttribute(ok ? "adminUserMsg" : "adminUserError",
                    ok ? "订单已取消，库存已回补，退款已记录并通知用户" : "取消失败：订单不存在或状态不允许取消");
            response.sendRedirect(ctx + "/admin/user_detail?id=" + id);
            return;
        }

        if ("delete_canceled_order".equals(action)) {
            int orderId = parseId(request.getParameter("orderId"));
            boolean ok = orderId > 0 && uService.deleteCanceledOrder(orderId, id);
            session.setAttribute(ok ? "adminUserMsg" : "adminUserError",
                    ok ? "已取消的订单 #" + orderId + " 及明细已删除" : "删除失败：订单不存在或只允许删除已取消的订单");
            response.sendRedirect(ctx + "/admin/user_detail?id=" + id);
            return;
        }

        if ("delete".equals(action)) {
            boolean ok = uService.deleteUser(id);
            session.setAttribute(ok ? "adminUserMsg" : "adminUserError",
                    ok ? "会员及历史订单已删除" : "删除失败：只能删除普通会员，请稍后重试");
            response.sendRedirect(ctx + "/admin/user_manage");
            return;
        }

        if ("validate".equals(action)) {
            boolean validate = "1".equals(request.getParameter("validate"));
            boolean ok = uService.updateValidate(id, validate);
            session.setAttribute(ok ? "adminUserMsg" : "adminUserError",
                    ok ? (validate ? "已标记为已验证" : "已取消验证标记") : "操作失败：只能管理普通会员");
            response.sendRedirect(ctx + "/admin/user_detail?id=" + id);
            return;
        }

        if ("password".equals(action)) {
            String error = uService.resetPassword(id, request.getParameter("password"), request.getParameter("confirm"));
            session.setAttribute(error == null ? "adminUserMsg" : "adminUserError",
                    error == null ? "登录密码已重置" : error);
            response.sendRedirect(ctx + "/admin/user_detail?id=" + id);
            return;
        }

        AdminUserView current = uService.getUserDetail(id);
        if (current == null) {
            session.setAttribute("adminUserError", "会员不存在");
            response.sendRedirect(ctx + "/admin/user_manage");
            return;
        }
        User update = new User();
        update.setId(id);
        update.setEmail(request.getParameter("email"));
        update.setName(request.getParameter("name"));
        update.setPhone(request.getParameter("phone"));
        update.setAddress(request.getParameter("address"));
        update.setIsvalidate(current.isIsvalidate());
        update.setIsadmin(false);
        String error = uService.updateUser(update);
        session.setAttribute(error == null ? "adminUserMsg" : "adminUserError",
                error == null ? "会员资料已保存" : error);
        response.sendRedirect(ctx + "/admin/user_detail?id=" + id);
    }

    private int parseId(String value) {
        try {
            return Integer.parseInt(value);
        } catch (Exception e) {
            return 0;
        }
    }
}
