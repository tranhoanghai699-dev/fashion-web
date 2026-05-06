<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Khai báo sử dụng thư viện thẻ tiện ích -->
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
	<meta charset="utf-8">
	<title>Thanh điều hướng các trang</title>
	<meta name="viewport" content="width=device-width, initial-scale=1">

	<!-- Bootstrap CSS -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

	<!-- Bootstrap Icons -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>
	<header id="navbar">
		<!-- Navbar trên chứa logo + Nút chức năng -->
		<nav class="navbar navbar-expand-sm bg-light navbar-light">
			<div class="container-fluid">
				<!-- Logo -->
				<a class="navbar-brand" href="${pageContext.request.contextPath}/home"> 
					<img src="images/canifa.png" alt="Logo" style="width: 100px;">
				</a>

				<!-- Tìm kiếm -->
				<form class="d-flex mx-auto w-50">
					<input class="form-control me-2" type="search" placeholder="Tìm kiếm">
					<button class="btn btn-outline-secondary" type="submit">
						<i class="bi bi-search"></i>
					</button>
				</form>
				
				<!-- Nút tài khoản đăng nhập/đăng ký và giỏ hàng-->
			    <ul class="navbar-nav ms-auto">
			    	<!-- Nút Chức năng Thêm, Sửa, Xoá -->
			    	<li class="nav-item">
			    		<a href="form.jsp" class="nav-link d-flex align-items-center">
			    			<i class="bi bi-database-fill" style="font-size: 1.5rem;"></i>
			    			<span class="ms-1">Chức năng CRUD</span>
			    		</a>
			    	</li>
			    
			    	<!-- Nút tài khoản -->
			    	<li class="nav-item">
			    		<a href="login.jsp" class="nav-link d-flex align-items-center">
			    			<i class="bi bi-person-circle" style="font-size: 1.5rem;"></i>
			    			<span class="ms-1">Tài khoản</span>
			    		</a>
			    	</li>

			    	<!-- Nút giỏ hàng -->
			    	<li class="nav-item position-relative">
        				<a class="nav-link d-flex align-items-center" href="cart.jsp">
			            	<i class="bi bi-bag" style="font-size: 1.5rem;"></i>
			            	<span class="ms-1">Giỏ hàng</span>
				        </a>
				    </li>
			    </ul>
			</div>
		</nav>

		<!-- Navbar dưới chứa danh mục sản phẩm -->
		<nav class="navbar navbar-expand-sm navbar-dark bg-dark sticky-top">
			<div class="container-fluid">
				<!-- Nút thu gọn khi màn hình nhỏ -->
				<button class="navbar-toggler" type="button"
					data-bs-toggle="collapse" data-bs-target="#mainMenu">
					<span class="navbar-toggler-icon"></span>
				</button>

				<!-- Danh mục mennu -->
				<div class="collapse navbar-collapse justify-content-center"
					id="mainMenu">
					<ul class="navbar-nav">
						<li class="nav-item"><a class="nav-link text-white" href="#">ĐỒ
								NAM</a></li>
						<li class="nav-item"><a class="nav-link text-white" href="#">ĐỒ
								NỮ</a></li>
						<li class="nav-item"><a class="nav-link text-white" href="#">ĐỒ
								BÉ TRAI</a></li>
						<li class="nav-item"><a class="nav-link text-white" href="#">ĐỒ
								BÉ GÁI</a></li>
						<li class="nav-item"><a class="nav-link text-white" href="#">SẢN
								PHẨM MỚI</a></li>
						<li class="nav-item"><a class="nav-link text-white"
							href="${pageContext.request.contextPath}/home">DANH MỤC SẢN PHẨM</a></li>
						<li class="nav-item"><a class="nav-link text-white"
							href="about.jsp">GIỚI THIỆU</a></li>
					</ul>
				</div>
			</div>
		</nav>
	</header>

	<!-- Bootstrap JS -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>