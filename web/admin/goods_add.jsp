<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>新增商品 - 后台管理</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
    <script src="${ctx}/js/jquery.min.js"></script>
    <script src="${ctx}/js/bootstrap.min.js"></script>
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container admin-page">
    <div class="admin-heading">
        <div>
            <h1>新增商品</h1>
            <p>填写商品信息与上传图片，发布到前台货架</p>
        </div>
        <div class="admin-actions">
            <a href="${ctx}/admin/goods_manage" class="btn btn-outline">‹ 返回列表</a>
        </div>
    </div>

    <c:if test="${not empty msg}">
        <div class="alert alert-danger">${msg}</div>
    </c:if>

    <form action="${ctx}/admin/goods_add" method="post" enctype="multipart/form-data">
        <div class="panel panel-cocoa">
            <div class="panel-heading">基本信息</div>
            <div class="panel-body">
                <div class="row">
                    <div class="col-sm-6 form-group">
                        <label>商品名称 <em style="color:#d1544c;font-style:normal">*</em></label>
                        <input type="text" class="form-control" name="name" placeholder="请输入商品名称" required="required">
                    </div>
                    <div class="col-sm-3 form-group">
                        <label>价格（元）</label>
                        <input type="text" class="form-control" name="price" placeholder="如 128">
                    </div>
                    <div class="col-sm-3 form-group">
                        <label>库存（件）</label>
                        <input type="text" class="form-control" name="stock" placeholder="如 99">
                    </div>
                </div>
                <div class="row">
                    <div class="col-sm-6 form-group">
                        <label>所属分类</label>
                        <select class="form-control" name="typeid">
                            <c:forEach items="${typeList}" var="t">
                                <option value="${t.id}">${t.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                <div class="form-group">
                    <label>商品介绍</label>
                    <textarea class="form-control" name="intro" rows="3" placeholder="一句话介绍这款商品"></textarea>
                </div>
            </div>
        </div>

        <div class="panel panel-cocoa">
            <div class="panel-heading">商品图片（推荐尺寸 500 × 500）</div>
            <div class="panel-body">
                <div class="row">
                    <div class="col-sm-4 form-group">
                        <label>封面图片 *</label>
                        <input type="file" name="cover" required="required">
                    </div>
                    <div class="col-sm-4 form-group">
                        <label>详细图片 1</label>
                        <input type="file" name="image1">
                    </div>
                    <div class="col-sm-4 form-group">
                        <label>详细图片 2</label>
                        <input type="file" name="image2">
                    </div>
                </div>
            </div>
        </div>

        <div style="margin-bottom:40px">
            <button type="submit" class="btn btn-cocoa btn-lg">提交保存</button>
            <a href="${ctx}/admin/goods_manage" class="btn btn-outline btn-lg">取消</a>
        </div>
    </form>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
