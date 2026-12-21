package listener;

import util.OnlineUserManager;

import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

/**
 * 进阶层-类别四：监听 Session 创建与销毁，维护在线用户集合。
 * sessionCreated 时初始化在线人数，sessionDestroyed 时移除用户。
 */
public class OnlineUserListener implements HttpSessionListener {

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        se.getSession().getServletContext().setAttribute("onlineCount", OnlineUserManager.getCount());
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        OnlineUserManager.remove(se.getSession());
    }
}
