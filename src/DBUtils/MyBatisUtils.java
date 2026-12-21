package DBUtils;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import java.io.IOException;
import java.io.InputStream;

/** MyBatis 会话工厂（挑战层：Goods 模块 DAO 基于 MyBatis 实现） */
public class MyBatisUtils {
    private static final SqlSessionFactory FACTORY;

    static {
        try {
            InputStream in = Resources.getResourceAsStream("mybatis-config.xml");
            FACTORY = new SqlSessionFactoryBuilder().build(in);
            in.close();
        } catch (IOException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static SqlSessionFactory getFactory() {
        return FACTORY;
    }

    /** 自动提交，适用于查询/单条更新 */
    public static SqlSession openSession() {
        return FACTORY.openSession(true);
    }
}
