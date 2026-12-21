package dao;

import DBUtils.MyBatisUtils;
import mapper.GoodsMapper;
import model.Goods;
import org.apache.ibatis.session.SqlSession;

import java.sql.SQLException;
import java.util.List;

/**
 * 挑战层：商品 DAO 已从 JDBC/DBUtils 完全重构为 MyBatis。
 * 对外保留原有方法签名，Service 层无需改动；底层全部委托给 GoodsMapper。
 */
public class GoodsDao {

    private GoodsMapper mapper(SqlSession session) {
        return session.getMapper(GoodsMapper.class);
    }

    public List<Goods> selectGoodsByTypeID(int typeid, int start, int size) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).selectByCondition(typeid, null, start, size);
        } finally {
            session.close();
        }
    }

    public int selectGoodsCountByTypeID(int typeid) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).countByCondition(typeid, null);
        } finally {
            session.close();
        }
    }

    public List<Goods> selectGoodsByKeyword(String keyword, int start, int size) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).selectByCondition(0, keyword, start, size);
        } finally {
            session.close();
        }
    }

    public int selectGoodsCountByKeyword(String keyword) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).countByCondition(0, keyword);
        } finally {
            session.close();
        }
    }

    /** 使用 MyBatis 动态查询，同时按分类与关键字过滤 */
    public List<Goods> selectByCondition(Integer typeid, String keyword, int start, int size) {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).selectByCondition(typeid, keyword, start, size);
        } finally {
            session.close();
        }
    }

    public int countByCondition(Integer typeid, String keyword) {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).countByCondition(typeid, keyword);
        } finally {
            session.close();
        }
    }

    public List<Goods> selectRecommend(int type, int start, int size) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).selectRecommend(type, start, size);
        } finally {
            session.close();
        }
    }

    public Goods selectGoodsById(int id) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            return mapper(session).selectById(id);
        } finally {
            session.close();
        }
    }

    public void insert(Goods g) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            mapper(session).insert(g);
        } finally {
            session.close();
        }
    }

    public void update(Goods g) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            mapper(session).update(g);
        } finally {
            session.close();
        }
    }

    public void updateStock(int id, int stock) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            mapper(session).updateStock(id, stock);
        } finally {
            session.close();
        }
    }

    public void delete(int id) throws SQLException {
        SqlSession session = MyBatisUtils.openSession();
        try {
            mapper(session).delete(id);
        } finally {
            session.close();
        }
    }
}
