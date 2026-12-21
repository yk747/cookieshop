package service;

import dao.TypeDao;
import model.Type;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TypeService {
    private TypeDao tDao = new TypeDao();

    public Type selectTypeNameByID(int id) {
        Type t = null;
        try {
            t = tDao.selectTypeNameByID(id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return t;
    }

    public List<Type> selectTypeList() {
        List<Type> list = new ArrayList<Type>();
        try {
            list = tDao.selectAllType();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
