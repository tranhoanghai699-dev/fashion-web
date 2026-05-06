<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="author" content="Trần Văn Đức">
    <meta name="keyword" content="html, index">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - Website thời trang</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <!-- CSS -->
    <link rel="stylesheet" href="index_styles.css">
</head>

<body>
    <!-- Header -->
    <jsp:include page="navbar.jsp" />

    <!-- Banner -->
    <section class="main">
        <a href="${pageContext.request.contextPath}/home"><img src="${pageContext.request.contextPath}/images/thoitrang.webp" class="img-fluid" alt="Banner"></a>

        <h3 class="mt-4 ms-3">DANH MỤC SẢN PHẨM</h3>

        <div class="container mt-4">
            <div class="row">
                <c:forEach var="p" items="${list}">
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="card text-center shadow-sm">
                            <!-- Hiển thị ảnh sản phẩm -->
                            <img src="${pageContext.request.contextPath}/images/${p.hinhanh}" 
                                 alt="${p.tensp}" class="img-fluid" 
                                 style="width:100%; height:auto;">

                            <div class="card-body">
                                <h6 class="card-title">${p.tensp}</h6>
								<p class="text-danger fw-bold">
                            		<fmt:formatNumber value="${p.gia}" type="number" groupingUsed="true"/> ₫
                        		</p>                                
                        		<a href="detail.jsp?id=${p.idsp}" class="btn btn-outline-dark btn-sm">Xem chi tiết</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <jsp:include page="footer.jsp" />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
