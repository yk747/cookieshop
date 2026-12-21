package servlet;

import model.Goods;
import model.Type;
import service.GoodsService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 商业首页：聚合分类导航、热销推荐、新品上架与精选商品。
 */
@WebServlet(name = "home", urlPatterns = "/home")
public class HomeServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Type> typeList = tService.selectTypeList();
        List<Goods> hotList = gService.selectRecommend(1, 8);
        List<Goods> newList = gService.selectRecommend(3, 8);
        List<Goods> featureList = gService.selectFeature(8);

        request.setAttribute("typeList", typeList);
        request.setAttribute("hotList", hotList);
        request.setAttribute("newList", newList);
        request.setAttribute("featureList", featureList);
        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
