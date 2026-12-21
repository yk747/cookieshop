package model;

import java.util.ArrayList;
import java.util.List;

/**
 * 通用分页模型：page / pageSize 由请求参数传入，offset 由两者计算得到。
 * 兼容旧 JSP 中的 pageNumber 属性名。
 */
public class Page {
    private int page = 1;
    private int pageSize = 8;
    private int totalPage = 1;
    private int totalCount = 0;
    private List<?> list = new ArrayList<Object>();

    public int getPage() {
        return page;
    }

    public void setPage(int page) {
        this.page = page < 1 ? 1 : page;
    }

    /** 兼容旧代码 */
    public int getPageNumber() {
        return page;
    }

    /** 兼容旧代码 */
    public void setPageNumber(int pageNumber) {
        setPage(pageNumber);
    }

    public int getPageSize() {
        return pageSize;
    }

    public void setPageSize(int pageSize) {
        this.pageSize = pageSize < 1 ? 8 : pageSize;
    }

    /** SQL LIMIT 的起始位置：offset = (page - 1) * pageSize */
    public int getOffset() {
        return (page - 1) * pageSize;
    }

    public int getTotalPage() {
        return totalPage;
    }

    public void setTotalPage(int totalPage) {
        this.totalPage = totalPage < 1 ? 1 : totalPage;
    }

    public int getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(int totalCount) {
        this.totalCount = totalCount < 0 ? 0 : totalCount;
    }

    public List<?> getList() {
        return list;
    }

    public void setList(List<?> list) {
        this.list = list == null ? new ArrayList<Object>() : list;
    }

    public boolean isHasPrevious() {
        return page > 1;
    }

    public boolean isHasNext() {
        return page < totalPage;
    }

    /** 当前页第一条记录序号，无记录时为 0 */
    public int getFrom() {
        return totalCount == 0 ? 0 : (page - 1) * pageSize + 1;
    }

    /** 当前页最后一条记录序号 */
    public int getTo() {
        return Math.min(page * pageSize, totalCount);
    }
}
