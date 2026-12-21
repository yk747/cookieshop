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

@WebServlet(name = "goods_search", urlPatterns = "/goods_search")
public class GoodsSearchServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        // 进阶层-类别一：page / pageSize 由请求参数传入（兼容旧的 pageNumber）
        int page = request.getParameter("page") != null
                ? parse(request.getParameter("page"), 1) : parse(request.getParameter("pageNumber"), 1);
        int pageSize = parse(request.getParameter("pageSize"), 8);
        if (pageSize < 1 || pageSize > 50) {
            pageSize = 8;
        }

        Page p = gService.getSearchGoodsPage(keyword, page, pageSize);
        request.setAttribute("p", p);
        // 链接中使用 URL 编码后的关键字；页面展示用 ${param.keyword}（容器已解码）
        request.setAttribute("keyword", URLEncoder.encode(keyword, "UTF-8"));
        request.setAttribute("typeList", tService.selectTypeList());
        request.getRequestDispatcher("/goods_search.jsp").forward(request, response);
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
