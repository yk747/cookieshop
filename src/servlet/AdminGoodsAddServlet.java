package servlet;

import model.Goods;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import service.GoodsService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Date;
import java.util.List;
import java.util.UUID;

/** 基础层 CRUD：新增商品（含商品图片上传，进阶层-类别六的应用） */
@WebServlet(name = "admin_goods_add", urlPatterns = "/admin/goods_add")
public class AdminGoodsAddServlet extends HttpServlet {
    private GoodsService gService = new GoodsService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("typeList", new service.TypeService().selectTypeList());
        request.getRequestDispatcher("/admin/goods_add.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        upload.setHeaderEncoding("UTF-8");
        upload.setSizeMax(5L * 1024 * 1024);
        try {
            List<FileItem> list = upload.parseRequest(request);
            Goods g = new Goods();
            for (FileItem item : list) {
                if (item.isFormField()) {
                    switch (item.getFieldName()) {
                        case "name":
                            g.setName(item.getString("UTF-8"));
                            break;
                        case "price":
                            try {
                                g.setPrice(Float.parseFloat(item.getString("UTF-8")));
                            } catch (Exception ignored) {
                            }
                            break;
                        case "intro":
                            g.setIntro(item.getString("UTF-8"));
                            break;
                        case "stock":
                            try {
                                g.setStock(Integer.parseInt(item.getString("UTF-8")));
                            } catch (Exception ignored) {
                            }
                            break;
                        case "typeid":
                            try {
                                g.setTypeid(Integer.parseInt(item.getString("UTF-8")));
                            } catch (Exception ignored) {
                            }
                            break;
                        default:
                            break;
                    }
                } else if (item.getSize() > 0) {
                    // 只取扩展名，文件名用时间戳 + UUID，避免同名覆盖与非法文件名
                    String original = new File(item.getName()).getName();
                    String ext = original.contains(".")
                            ? original.substring(original.lastIndexOf(".")) : "";
                    String fileName = "/" + new Date().getTime() + "-" + UUID.randomUUID().toString().substring(0, 6) + ext;

                    File dir = new File(this.getServletContext().getRealPath("/picture"));
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    String path = dir.getAbsolutePath() + fileName;

                    InputStream in = item.getInputStream();
                    FileOutputStream out = new FileOutputStream(path);
                    byte[] buffer = new byte[1024];
                    int len;
                    while ((len = in.read(buffer)) > 0) {
                        out.write(buffer, 0, len);
                    }
                    in.close();
                    out.close();

                    switch (item.getFieldName()) {
                        case "cover":
                            g.setCover("/picture" + fileName);
                            break;
                        case "image1":
                            g.setImage1("/picture" + fileName);
                            break;
                        case "image2":
                            g.setImage2("/picture" + fileName);
                            break;
                        default:
                            break;
                    }
                }
            }
            if (g.getName() == null || g.getName().trim().isEmpty()) {
                throw new IllegalArgumentException("商品名称不能为空");
            }
            gService.insert(g);
            response.sendRedirect(request.getContextPath() + "/admin/goods_manage");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("msg", "商品添加失败：" + e.getMessage());
            request.setAttribute("typeList", new service.TypeService().selectTypeList());
            request.getRequestDispatcher("/admin/goods_add.jsp").forward(request, response);
        }
    }
}
