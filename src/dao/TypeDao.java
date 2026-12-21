package dao;

import DBUtils.DataSourceUtils;
import model.Type;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanHandler;
import org.apache.commons.dbutils.handlers.BeanListHandler;

import java.sql.SQLException;
import java.util.List;

public class TypeDao {

    public Type selectTypeNameByID(int id) throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from `type` where id=?";
        return r.query(sql, new BeanHandler<Type>(Type.class), id);
    }

    public List<Type> selectAllType() throws SQLException {
        QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
        String sql = "select * from `type` order by id asc";
        return r.query(sql, new BeanListHandler<Type>(Type.class));
    }
}
