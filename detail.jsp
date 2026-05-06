<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ProductDAO, model.products" %>

<%
    // Lấy ID sản phẩm được chọn từ URL
    String id = request.getParameter("id");

    // Tạo đối tượng DAO để lấy dữ liệu
    ProductDAO dao = new ProductDAO();

    // Gọi hàm lấy sản phẩm theo ID
    products p = dao.getById(id);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <!-- Thanh điều hướng -->
    <jsp:include page="navbar.jsp"/>

    <div class="container mt-5">
        <h3>Chi tiết sản phẩm</h3>

        <% if (p != null) { %>
            <div class="card p-3" style="width: 22rem;">
                <img src="images/<%=p.getHinhanh()%>" class="img-fluid" alt="<%=p.getTensp()%>">
                <h5 class="mt-3"><%=p.getTensp()%></h5>
                <p><b>Hãng:</b> <%=p.getHangsx()%></p>
                <p><b>Mô tả:</b> <%=p.getMota()%></p>
                <p><b>Giá:</b> <%=p.getGia()%> VND</p>

                <!-- Nút quay lại -->
                <a href="${pageContext.request.contextPath}/home" class="btn btn-dark btn-sm">← Quay lại</a>
            </div>
        <% } else { %>
            <p class="text-danger">Không tìm thấy sản phẩm!</p>
        <% } %>
    </div>

    <!-- Footer -->
    <jsp:include page="footer.jsp"/>
</body>
</html>
