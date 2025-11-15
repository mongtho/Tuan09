<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Danh sách sản phẩm</title></head>
<body>

<h2>Danh sách sản phẩm</h2>

<table border="1" width="100%">
    <tr>
        <th>ID</th>
        <th>Tên</th>
        <th>Giá</th>
        <th>Chức năng</th>
    </tr>

    <c:forEach var="p" items="${products}">
        <tr>
            <td>${p.id}</td>
            <td>${p.name}</td>
            <td>${p.price}</td>
            <td>
                <a href="/products/edit/${p.id}">Sửa</a> |
                <a href="/products/delete/${p.id}">Xóa</a>
            </td>
        </tr>
    </c:forEach>

</table>

</body>
</html>
