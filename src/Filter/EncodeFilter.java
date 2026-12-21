package Filter;

import util.OnlineUserManager;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;

/**
 * 进阶层-类别四：全站统一 UTF-8 编码，并把在线人数放入 request 域，
 * JSP 中可直接通过 ${onlineCount} 显示。web.xml 中配置为拦截 /*。
 */
public class EncodeFilter implements Filter {

    @Override
    public void init(FilterConfig config) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        HttpServletRequest request = (HttpServletRequest) req;
        int onlineCount = OnlineUserManager.getCount();
        request.setAttribute("onlineCount", onlineCount);
        request.getServletContext().setAttribute("onlineCount", onlineCount);
        chain.doFilter(req, resp);
    }

    @Override
    public void destroy() {
    }
}
