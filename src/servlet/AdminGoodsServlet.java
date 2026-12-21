package servlet;

import model.Page;
import service.GoodsService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;

/** 基础层 CRUD：后台商品列表页（查询入口），同时作为 MyBatis 动态查询的演示入口 */
@WebServlet(name = "admin_goods_manage", urlPatterns = "/admin/goods_manage")
public class AdminGoodsServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String typeidStr = request.getParameter("typeid");
        Integer typeid = null;
        try {
            if (typeidStr != null && !typeidStr.isEmpty()) {
                typeid = Integer.parseInt(typeidStr);
            }
        } catch (NumberFormatException ignored) {
        }
        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        int page = parseInt(request.getParameter("page"), 1);
        int pageSize = parseInt(request.getParameter("pageSize"), 8);
        if (pageSize < 1 || pageSize > 50) {
            pageSize = 8;
        }

        Page p = gService.getGoodsPage(typeid, keyword, page, pageSize);
        request.setAttribute("p", p);
        request.setAttribute("typeid", typeid == null ? 0 : typeid);
        request.setAttribute("keyword", keyword);
        request.setAttribute("encodedKeyword", URLEncoder.encode(keyword, "UTF-8"));
        request.setAttribute("typeList", tService.selectTypeList());
        request.getRequestDispatcher("/admin/goods_manage.jsp").forward(request, response);
    }

    private int parseInt(String value, int defaultValue) {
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
