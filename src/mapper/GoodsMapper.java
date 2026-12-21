package mapper;

import model.Goods;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 挑战层：商品模块 Mapper 接口。
 * 全模块的 DAO 访问均通过本接口完成，不再使用 JDBC/DBUtils。
 */
public interface GoodsMapper {

    /** 动态查询：typeid 与 keyword 均可为空，由 XML 中的 <where>/<if> 拼接 */
    List<Goods> selectByCondition(@Param("typeid") Integer typeid,
                                  @Param("keyword") String keyword,
                                  @Param("offset") int offset,
                                  @Param("size") int size);

    int countByCondition(@Param("typeid") Integer typeid,
                         @Param("keyword") String keyword);

    Goods selectById(@Param("id") int id);

    int insert(Goods goods);

    int update(Goods goods);

    int updateStock(@Param("id") int id, @Param("stock") int stock);

    int delete(@Param("id") int id);

    List<Goods> selectRecommend(@Param("type") int type,
                                @Param("offset") int offset,
                                @Param("size") int size);
}
