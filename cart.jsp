<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Giỏ hàng</title>
	<!-- CSS External -->
	<link rel="stylesheet" href="style.css">

	<!-- Bootstrap CSS -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

	<!-- Bootstrap Icons -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>
	<!-- Header -->
	<jsp:include page="navbar.jsp" />

	<!-- DANH MỤC SẢN PHẨM -->
	<div class="container mt-5" id="danhmuc">
		<div class="row">
			<!-- Cột trái: sản phẩm -->
			<div class="col-lg-9">
				<h2>Danh Mục Sản Phẩm</h2>
				<div class="row g-3">
					<!-- Sản phẩm 1-->
					<div class="col-md-4">
						<div class="card product-card">
							<img src="images/AoPhongNu1.webp" alt="Áo phông unisex">
							<div class="card-body text-center">
								<p class="product-name">Áo Phông 1</p>
								<p class="fw-bold text-danger">229.000 đ</p>
							</div>
						</div>
					</div>

					<!-- Sản phẩm 2-->
					<div class="col-md-4">
						<div class="card product-card">
							<img src="images/AoPhongNu4.jpg" alt="Áo phông unisex">
							<div class="card-body text-center">
								<p class="product-name">Áo Phông 2</p>
								<p class="fw-bold text-danger">299.000 đ</p>
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- Cột phải: Giỏ hàng -->
			<div class="col-lg-3">
				<div class="cart-box p-3 border rounded shadow-sm bg-white">
					<h5>Giỏ hàng</h5>
					<p class="text-success small">Mua thêm 370.000 đ để được
						freeship</p>

					<div class="d-flex align-items-center mb-3">
						<img src="images/AoPhongNu1.webp" class="me-2 rounded"
							alt="Áo phông unisex"
							style="width: 80px; height: 90px; object-fit: cover;">
						<div class="flex-grow-1">
							<p class="mb-1 fw-semibold">Áo phông 1</p>
							<p class="fw-bold mb-1 text-danger">229.000 đ</p>
							<select class="form-select form-select-sm mb-2">
								<option>Size S</option>
								<option>Size M</option>
								<option>Size L</option>
							</select>
							<div class="d-flex align-items-center">
								<button class="btn btn-outline-secondary btn-sm">-</button>
								<input type="text" value="1"
									class="form-control form-control-sm mx-1 text-center"
									style="width: 50px;">
								<button class="btn btn-outline-secondary btn-sm">+</button>
							</div>
						</div>
					</div>

					<hr>
					<p class="fw-bold">Tạm tính: 229.000 đ</p>
					<button class="btn btn-danger w-100 fw-bold">
						<a href="checkout.jsp" style="text-decoration: none; color: white;">Thanh
							toán</a>
					</button>

				</div>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<jsp:include page="footer.jsp" />

	<!-- Bootstrap JS -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>