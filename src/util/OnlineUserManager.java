package util;

import model.User;

import javax.servlet.http.HttpSession;
import java.util.Collection;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/** 进阶层-类别四：application 域在线用户集合（线程安全） */
public class OnlineUserManager {
    private static final Map<String, User> ONLINE = new ConcurrentHashMap<String, User>();

    public static void add(HttpSession session, User user) {
        if (session == null || user == null) {
            return;
        }
        ONLINE.put(session.getId(), user);
        session.setAttribute("user", user);
        session.getServletContext().setAttribute("onlineCount", ONLINE.size());
    }

    public static void remove(HttpSession session) {
        if (session == null) {
            return;
        }
        ONLINE.remove(session.getId());
        session.getServletContext().setAttribute("onlineCount", ONLINE.size());
    }

    public static int getCount() {
        return ONLINE.size();
    }

    public static Collection<User> getUsers() {
        return ONLINE.values();
    }
}
