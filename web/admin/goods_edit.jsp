<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>修改商品 - 后台管理</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container admin-page">
    <div class="admin-heading">
        <div>
            <h1>修改商品</h1>
            <p>编辑商品信息（ID：${g.id}），保存后立即在前台生效</p>
        </div>
        <div class="admin-actions">
            <a href="${ctx}/admin/goods_manage" class="btn btn-outline">‹ 返回列表</a>
        </div>
    </div>

    <form action="${ctx}/admin/goods_edit" method="post">
        <input type="hidden" name="id" value="${g.id}">
        <input type="hidden" name="cover" value="${g.cover}">
        <input type="hidden" name="image1" value="${g.image1}">
        <input type="hidden" name="image2" value="${g.image2}">
        <div class="panel panel-cocoa">
            <div class="panel-heading">基本信息</div>
            <div class="panel-body">
                <div class="row">
                    <div class="col-sm-6 form-group">
                        <label>商品名称 <em style="color:#d1544c;font-style:normal">*</em></label>
                        <input type="text" class="form-control" name="name" value="${g.name}" required="required">
                    </div>
                    <div class="col-sm-3 form-group">
                        <label>价格（元）</label>
                        <input type="text" class="form-control" name="price" value="${g.price}">
                    </div>
                    <div class="col-sm-3 form-group">
                        <label>库存（件）</label>
                        <input type="text" class="form-control" name="stock" value="${g.stock}">
                    </div>
                </div>
                <div class="row">
                    <div class="col-sm-6 form-group">
                        <label>所属分类</label>
                        <select class="form-control" name="typeid">
                            <c:forEach items="${typeList}" var="t">
                                <option value="${t.id}" ${t.id == g.typeid ? 'selected' : ''}>${t.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                <div class="form-group">
                    <label>商品介绍</label>
                    <textarea class="form-control" name="intro" rows="3">${g.intro}</textarea>
                </div>
            </div>
        </div>
        <div style="margin-bottom:40px">
            <button type="submit" class="btn btn-cocoa btn-lg">保存修改</button>
            <a href="${ctx}/admin/goods_manage" class="btn btn-outline btn-lg">取消</a>
        </div>
    </form>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
