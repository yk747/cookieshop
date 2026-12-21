package servlet;

import model.Page;
import model.Type;
import service.GoodsService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "goods_list", urlPatterns = "/goods_list")
public class GoodsListServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int typeid = parseType(request.getParameter("typeid"));
        // 进阶层-类别一：page / pageSize 由请求参数传入（兼容旧的 pageNumber）
        int page = request.getParameter("page") != null
                ? parse(request.getParameter("page"), 1) : parse(request.getParameter("pageNumber"), 1);
        int pageSize = parse(request.getParameter("pageSize"), 8);
        if (pageSize < 1 || pageSize > 50) {
            pageSize = 8;
        }

        Type t = typeid == 0 ? null : tService.selectTypeNameByID(typeid);
        Page p = gService.selectPageByTypeID(typeid, page, pageSize);

        request.setAttribute("t", t);
        request.setAttribute("p", p);
        request.setAttribute("id", String.valueOf(typeid));
        request.setAttribute("typeList", tService.selectTypeList());
        request.getRequestDispatcher("/goods_list.jsp").forward(request, response);
    }

    private int parseType(String value) {
        if (value == null) {
            return 0;
        }
        try {
            return Integer.parseInt(value);
        } catch (NumberFormatException e) {
            return 0;
        }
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
