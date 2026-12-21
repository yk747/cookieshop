package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URLEncoder;

/** 进阶层-类别六：文件下载（支持中文文件名，校验路径穿越） */
@WebServlet(name = "file_download", urlPatterns = "/file_download")
public class FileDownloadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        if (name == null || name.trim().isEmpty() || name.contains("..")
                || !name.equals(new File(name).getName())) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "非法的文件名");
            return;
        }

        File file = new File(getServletContext().getRealPath("/upload"), name);
        if (!file.exists() || !file.isFile()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "文件不存在");
            return;
        }

        String mime = getServletContext().getMimeType(name);
        response.setContentType(mime == null ? "application/octet-stream" : mime);
        response.setHeader("Content-Disposition", "attachment; filename=\"" + name
                + "\"; filename*=UTF-8''" + URLEncoder.encode(name, "UTF-8"));
        response.setContentLengthLong(file.length());

        InputStream in = new FileInputStream(file);
        OutputStream out = response.getOutputStream();
        try {
            byte[] buffer = new byte[8192];
            int len;
            while ((len = in.read(buffer)) != -1) {
                out.write(buffer, 0, len);
            }
        } finally {
            in.close();
            out.close();
        }
    }
}
