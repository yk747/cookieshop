package servlet;

import model.Goods;
import model.Page;
import service.GoodsService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "goods_detail", urlPatterns = "/goods_detail")
public class GoodsDetailServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = 0;
        if (request.getParameter("id") != null) {
            id = Integer.parseInt(request.getParameter("id"));
        }
        Goods g = gService.getGoodsById(id);
        if (g == null) {
            request.setAttribute("msg", "商品不存在或已下架！");
            request.getRequestDispatcher("/goods_list.jsp").forward(request, response);
            return;
        }
        request.setAttribute("g", g);
        request.setAttribute("typeList", tService.selectTypeList());
        // 猜你喜欢：同分类商品，排除自身，最多 4 件；不足时用精选补齐
        List<Goods> related = new ArrayList<Goods>();
        try {
            Page sameType = gService.getGoodsPage(g.getTypeid(), null, 1, 8);
            if (sameType != null && sameType.getList() != null) {
                for (Object obj : sameType.getList()) {
                    Goods item = (Goods) obj;
                    if (item.getId() != g.getId()) related.add(item);
                    if (related.size() >= 4) break;
                }
            }
            if (related.size() < 4) {
                List<Goods> extra = gService.selectFeature(8);
                for (Goods item : extra) {
                    if (related.size() >= 4) break;
                    boolean dup = item.getId() == g.getId();
                    for (Goods r : related) if (r.getId() == item.getId()) dup = true;
                    if (!dup) related.add(item);
                }
            }
        } catch (Exception ignore) { }
        request.setAttribute("related", related);
        request.getRequestDispatcher("/goods_detail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
