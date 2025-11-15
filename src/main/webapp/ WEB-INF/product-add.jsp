<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page pageEncoding="UTF-8" %>

<h2>Thêm sản phẩm mới</h2>

<form:form action="/products/save" modelAttribute="product" method="post">
    Tên sản phẩm: <form:input path="name" /><br/>
    Giá: <form:input path="price" /><br/>
    <button type="submit">Lưu</button>
</form:form>
