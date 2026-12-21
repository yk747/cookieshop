package service;

import dao.GoodsDao;
import model.Goods;
import model.Page;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class GoodsService {
    private GoodsDao gDao = new GoodsDao();
    private static final int DEFAULT_PAGE_SIZE = 8;

    /** 按分类分页：page / pageSize 来自请求参数 */
    public Page selectPageByTypeID(int typeid, int page, int pageSize) {
        try {
            int totalCount = gDao.selectGoodsCountByTypeID(typeid);
            List<Goods> list = gDao.selectGoodsByTypeID(typeid, offset(page, pageSize), pageSize);
            return buildPage(list, page, pageSize, totalCount);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return buildPage(new ArrayList<Goods>(), page, pageSize, 0);
    }

    public Page selectPageByTypeID(int typeid, int page) {
        return selectPageByTypeID(typeid, page, DEFAULT_PAGE_SIZE);
    }

    /** 按关键字分页 */
    public Page getSearchGoodsPage(String keyword, int page, int pageSize) {
        try {
            int totalCount = gDao.selectGoodsCountByKeyword(keyword);
            List<Goods> list = gDao.selectGoodsByKeyword(keyword, offset(page, pageSize), pageSize);
            return buildPage(list, page, pageSize, totalCount);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return buildPage(new ArrayList<Goods>(), page, pageSize, 0);
    }

    public Page getSearchGoodsPage(String keyword, int page) {
        return getSearchGoodsPage(keyword, page, DEFAULT_PAGE_SIZE);
    }

    /** MyBatis 动态查询：分类 + 关键字组合过滤（挑战层演示） */
    public Page getGoodsPage(Integer typeid, String keyword, int page, int pageSize) {
        String kw = (keyword == null || keyword.trim().isEmpty()) ? null : keyword.trim();
        Integer type = (typeid == null || typeid <= 0) ? null : typeid;
        int totalCount = gDao.countByCondition(type, kw);
        List<Goods> list = gDao.selectByCondition(type, kw, offset(page, pageSize), pageSize);
        return buildPage(list, page, pageSize, totalCount);
    }

    private int offset(int page, int pageSize) {
        int p = page < 1 ? 1 : page;
        int s = pageSize < 1 ? DEFAULT_PAGE_SIZE : pageSize;
        return (p - 1) * s;
    }

    private Page buildPage(List<Goods> list, int page, int pageSize, int totalCount) {
        Page p = new Page();
        p.setPageSize(pageSize);
        p.setTotalCount(totalCount);
        p.setTotalPage((int) Math.ceil(totalCount * 1.0 / p.getPageSize()));
        int current = page < 1 ? 1 : page;
        if (p.getTotalPage() > 0 && current > p.getTotalPage()) {
            current = p.getTotalPage();
        }
        p.setPage(current);
        p.setList(list);
        return p;
    }

    public Goods getGoodsById(int id) {
        try {
            return gDao.selectGoodsById(id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /** 首页精选：取最新的若干商品 */
    public List<Goods> selectFeature(int size) {
        return gDao.selectByCondition(null, null, 0, size);
    }

    /** 首页推荐位：type=1 热销，type=3 新品；不足时以最新商品补齐 */
    public List<Goods> selectRecommend(int type, int size) {
        try {
            List<Goods> list = gDao.selectRecommend(type, 0, size);
            if (list.size() < size) {
                List<Goods> extra = gDao.selectByCondition(null, null, 0, size);
                for (Goods g : extra) {
                    if (list.size() >= size) {
                        break;
                    }
                    boolean exists = false;
                    for (Goods cur : list) {
                        if (cur.getId() == g.getId()) {
                            exists = true;
                            break;
                        }
                    }
                    if (!exists) {
                        list.add(g);
                    }
                }
            }
            return list;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return new ArrayList<Goods>();
    }

    public void insert(Goods g) {
        try {
            gDao.insert(g);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void update(Goods g) {
        try {
            gDao.update(g);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateStock(int id, int stock) {
        try {
            gDao.updateStock(id, stock);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void delete(int id) {
        try {
            gDao.delete(id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
