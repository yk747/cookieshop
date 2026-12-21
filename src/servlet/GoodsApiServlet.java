package servlet;

import model.Goods;
import model.Page;
import service.GoodsService;
import util.JsonUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 进阶层-类别五：Ajax 关键字搜索。
 * 前端输入关键字后异步请求，后端返回 JSON 列表，无整页刷新。
 */
@WebServlet(name = "goods_api_search", urlPatterns = "/api/goods/search")
public class GoodsApiServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        int page = 1;
        int pageSize = 20;
        try {
            page = Math.max(1, Integer.parseInt(request.getParameter("page")));
        } catch (Exception ignored) {
        }
        try {
            pageSize = Math.min(50, Math.max(1, Integer.parseInt(request.getParameter("pageSize"))));
        } catch (Exception ignored) {
        }

        Page p = gService.getSearchGoodsPage(keyword, page, pageSize);
        StringBuilder json = new StringBuilder("[");
        boolean first = true;
        for (Object obj : p.getList()) {
            Goods g = (Goods) obj;
            if (!first) {
                json.append(',');
            }
            first = false;
            json.append("{\"id\":").append(g.getId())
                    .append(",\"name\":").append(JsonUtils.quote(g.getName()))
                    .append(",\"price\":").append(g.getPrice())
                    .append(",\"stock\":").append(g.getStock())
                    .append(",\"typeid\":").append(g.getTypeid())
                    .append(",\"cover\":").append(JsonUtils.quote(g.getCover() == null ? "" : g.getCover()))
                    .append('}');
        }
        json.append(']');

        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().print(json.toString());
    }
}
