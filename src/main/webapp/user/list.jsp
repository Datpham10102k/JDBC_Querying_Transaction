<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Danh sách người dùng</title>
</head>
<body>
<h1>Danh sách người dùng</h1>

<!-- Form tìm kiếm theo country -->
<form action="users" method="get">
    <input type="hidden" name="action" value="search">
    <label>Nhập quốc gia: </label>
    <input type="text" name="country" placeholder="Nhập tên quốc gia">
    <input type="submit" value="Tìm kiếm">
</form>

<!-- Nút sắp xếp theo tên -->
<form action="users" method="get">
    <input type="hidden" name="action" value="sort">
    <input type="submit" value="Sắp xếp theo tên">
</form>

<!-- Nút thêm người dùng mới -->
<form action="users" method="get">
    <input type="hidden" name="action" value="create">
    <input type="submit" value="Thêm người dùng mới">
</form>

<!-- Bảng danh sách user -->
<table border="1" cellpadding="5" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Tên</th>
        <th>Email</th>
        <th>Quốc gia</th>
        <th>Hành động</th>
    </tr>

    <c:forEach var="user" items="${listUser}">
        <tr>
            <td>${user.id}</td>
            <td>${user.name}</td>
            <td>${user.email}</td>
            <td>${user.country}</td>
            <td>
                <a href="users?action=edit&id=${user.id}">Sửa</a> |
                <a href="users?action=delete&id=${user.id}"
                   onclick="return confirm('Bạn có chắc muốn xóa người dùng này không?');">
                    Xóa
                </a>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
