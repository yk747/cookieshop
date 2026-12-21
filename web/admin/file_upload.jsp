<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>文件上传下载 - 后台管理</title>
    <link rel="stylesheet" href="${ctx}/css/bootstrap.css">
    <link rel="stylesheet" href="${ctx}/css/app.css">
</head>
<body>
<jsp:include page="/header.jsp"/>
<div class="container admin-page">
    <div class="admin-heading">
        <div>
            <h1>文件上传与下载</h1>
            <p>上传文件到服务器，并从列表下载已上传的文件</p>
        </div>
        <div class="admin-actions">
            <a href="${ctx}/admin/goods_manage" class="btn btn-outline">‹ 返回商品管理</a>
        </div>
    </div>

    <c:if test="${not empty msg}">
        <div class="alert alert-info">${msg}</div>
    </c:if>

    <div class="panel panel-cocoa">
        <div class="panel-heading">单文件上传（最大 5MB，保存到服务器 /upload 目录）</div>
        <div class="panel-body">
            <form action="${ctx}/admin/file_upload" method="post" enctype="multipart/form-data">
                <div class="form-group" style="max-width:420px">
                    <input type="file" name="file" required="required">
                </div>
                <button type="submit" class="btn btn-cocoa">上传文件</button>
            </form>
        </div>
    </div>

    <div class="panel panel-cocoa">
        <div class="panel-heading">已上传文件（点击下载）</div>
        <div class="panel-body">
            <c:choose>
                <c:when test="${empty files}">
                    <p class="text-muted" style="margin:0">暂无上传文件</p>
                </c:when>
                <c:otherwise>
                    <ul class="list-unstyled" style="margin:0">
                        <c:forEach items="${files}" var="f">
                            <li style="padding:10px 4px;border-bottom:1px solid var(--line);display:flex;align-items:center">
                                <span style="color:var(--caramel);font-size:18px;margin-right:10px">▤</span>
                                <span style="flex:1">${f}</span>
                                <a href="${ctx}/file_download?name=${f}" class="btn btn-sm btn-outline">下载</a>
                            </li>
                        </c:forEach>
                    </ul>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>
<jsp:include page="/footer.jsp"/>
</body>
</html>
