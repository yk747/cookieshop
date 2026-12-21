package servlet;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.UUID;

/**
 * 进阶层-类别六：单文件上传。
 * 保存到服务器 /upload 目录，并在页面列出已上传文件供下载。
 */
@WebServlet(name = "file_upload", urlPatterns = "/admin/file_upload")
public class FileUploadServlet extends HttpServlet {
    private static final long MAX_SIZE = 5L * 1024 * 1024; // 5MB

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("files", listFiles());
        request.getRequestDispatcher("/admin/file_upload.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String msg;
        if (!ServletFileUpload.isMultipartContent(request)) {
            msg = "请以 multipart/form-data 表单上传文件";
        } else {
            DiskFileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);
            upload.setHeaderEncoding("UTF-8");
            upload.setSizeMax(MAX_SIZE);
            try {
                List<FileItem> items = upload.parseRequest(request);
                msg = "请选择要上传的文件";
                for (FileItem item : items) {
                    if (item.isFormField()) {
                        continue;
                    }
                    // 只取文件名，防止路径穿越；单文件上传，取第一个有效文件
                    String original = new File(item.getName()).getName();
                    if (original.isEmpty() || !original.contains(".") || item.getSize() <= 0) {
                        continue;
                    }
                    String ext = original.substring(original.lastIndexOf("."));
                    String savedName = UUID.randomUUID().toString().replace("-", "") + ext;
                    File dir = new File(getServletContext().getRealPath("/upload"));
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    item.write(new File(dir, savedName));
                    msg = "上传成功：" + original + "（服务器文件名：" + savedName + "）";
                    break;
                }
            } catch (Exception e) {
                msg = "上传失败：" + e.getMessage();
            }
        }
        request.setAttribute("msg", msg);
        request.setAttribute("files", listFiles());
        request.getRequestDispatcher("/admin/file_upload.jsp").forward(request, response);
    }

    private List<String> listFiles() {
        List<String> names = new ArrayList<String>();
        File dir = new File(getServletContext().getRealPath("/upload"));
        if (dir.exists() && dir.isDirectory()) {
            File[] files = dir.listFiles();
            if (files != null) {
                for (File f : files) {
                    if (f.isFile()) {
                        names.add(f.getName());
                    }
                }
            }
        }
        Collections.sort(names);
        return names;
    }
}
