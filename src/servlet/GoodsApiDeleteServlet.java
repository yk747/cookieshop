package servlet;

import service.GoodsService;
import util.JsonUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 进阶层-类别五：Ajax 无刷新删除。
 * 返回 {"success":true,"msg":"删除成功"}，前端解析后动态移除表格行。
 */
@WebServlet(name = "goods_api_delete", urlPatterns = "/api/goods/delete")
public class GoodsApiDeleteServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            if (id <= 0) {
                throw new IllegalArgumentException();
            }
            gService.delete(id);
            response.getWriter().print(JsonUtils.result(true, "删除成功"));
        } catch (Exception e) {
            response.getWriter().print(JsonUtils.result(false, "删除失败，参数错误"));
        }
    }
}
