package servlet;

import model.Page;
import model.AdminUserView;
import service.AdminUserService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;

/** 后台：普通会员管理列表，支持搜索与分页 */
@WebServlet(name = "admin_user_manage", urlPatterns = "/admin/user_manage")
public class AdminUserServlet extends HttpServlet {
    private AdminUserService uService = new AdminUserService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        int page = parse(request.getParameter("page"), 1);
        int pageSize = parse(request.getParameter("pageSize"), 8);
        if (pageSize < 1 || pageSize > 50) {
            pageSize = 8;
        }
        Page p = uService.getUserPage(keyword, page, pageSize);

        request.setAttribute("p", p);
        request.setAttribute("keyword", keyword);
        request.setAttribute("encodedKeyword", URLEncoder.encode(keyword, "UTF-8"));
        request.setAttribute("normalUserCount", uService.getNormalUserCount());
        request.setAttribute("lockedUserCount", uService.getLockedUserCount());
        request.setAttribute("orderCount", uService.getOrderCount());
        request.setAttribute("totalSpend", uService.getTotalSpend());
        request.setAttribute("totalSpendText", String.format(java.util.Locale.CHINA, "%.2f", uService.getTotalSpend()));
        request.setAttribute("typeList", tService.selectTypeList());
        request.getRequestDispatcher("/admin/user_manage.jsp").forward(request, response);
    }

    private int parse(String value, int defaultValue) {
        try {
            int n = Integer.parseInt(value);
            return n < 1 ? defaultValue : n;
        } catch (Exception e) {
            return defaultValue;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
