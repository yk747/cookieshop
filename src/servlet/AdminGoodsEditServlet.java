package servlet;

import model.Goods;
import service.GoodsService;
import service.TypeService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/** 基础层 CRUD：商品修改（GET 显示表单，POST 保存更新） */
@WebServlet(name = "admin_goods_edit", urlPatterns = "/admin/goods_edit")
public class AdminGoodsEditServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();
    private TypeService tService = new TypeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id;
        try {
            id = Integer.parseInt(request.getParameter("id"));
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/admin/goods_manage");
            return;
        }
        Goods g = gService.getGoodsById(id);
        if (g == null) {
            response.sendRedirect(request.getContextPath() + "/admin/goods_manage");
            return;
        }
        request.setAttribute("g", g);
        request.setAttribute("typeList", tService.selectTypeList());
        request.getRequestDispatcher("/admin/goods_edit.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            Goods g = new Goods();
            g.setId(parseInt(request.getParameter("id"), 0));
            g.setName(request.getParameter("name"));
            g.setPrice(parseFloat(request.getParameter("price"), 0f));
            g.setStock(parseInt(request.getParameter("stock"), 0));
            g.setTypeid(parseInt(request.getParameter("typeid"), 0));
            g.setIntro(request.getParameter("intro"));
            g.setCover(request.getParameter("cover"));
            g.setImage1(request.getParameter("image1"));
            g.setImage2(request.getParameter("image2"));
            if (g.getId() <= 0 || g.getName() == null || g.getName().trim().isEmpty()) {
                throw new IllegalArgumentException();
            }
            gService.update(g);
            request.getSession().setAttribute("adminMsg", "商品修改成功");
        } catch (Exception e) {
            request.getSession().setAttribute("adminMsg", "商品修改失败，请检查填写内容");
        }
        response.sendRedirect(request.getContextPath() + "/admin/goods_manage");
    }

    private int parseInt(String value, int defaultValue) {
        try {
            return Integer.parseInt(value);
        } catch (Exception e) {
            return defaultValue;
        }
    }

    private float parseFloat(String value, float defaultValue) {
        try {
            return Float.parseFloat(value);
        } catch (Exception e) {
            return defaultValue;
        }
    }
}
