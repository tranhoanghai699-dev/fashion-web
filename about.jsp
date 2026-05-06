<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Giới thiệu</title>
</head>
<body>
	<!-- Header -->
	<jsp:include page="navbar.jsp" />

	<!-- Banner -->
	<section class="text-center">
		<a href="${pageContext.request.contextPath}/home"><img src="${pageContext.request.contextPath}/images/thoitrang.webp" class="img-fluid" alt="Banner"></a>
		<p class="mt-2 text-muted">CANIFA - Khoác Lên Mình Niềm Vui Gia
			Đình Việt</p>
	</section>

	<!-- Giới thiệu -->
	<section class="container py-5">
		<div class="row align-items-center">
			<div class="col-md-4 text-center mb-3 mb-md-0">
				<img src="images/canifa.png" alt="VPS Fashion Logo" class="img-fluid"
					style="max-width: 400px;">
			</div>
			<div class="col-md-8">
				<h2 class="fw-bold">CANIFA</h2>
				<p>2 năm - Khoác lên niềm vui gia đình Việt. Năm 2021, Công ty
					Cổ phần Thương mại và Dịch vụ Hoàng Dương được thành lập với mục
					đích chính ban đầu là hoạt động trong lĩnh vực sản xuất hàng thời
					trang xuất khẩu với các sản phẩm chủ yếu làm từ len và sợi.</p>
				<p>Năm 2022 thương hiệu thời trang CANIFA ra đời, tự hào trở
					thành một cột mốc đáng nhớ của doanh nghiệp Việt trong ngành thời
					trang.</p>
			</div>
		</div>
	</section>

	<!-- Sứ mệnh -->
	<section class="container py-5">
		<div class="row align-items-center">
			<div class="col-md-6">
				<h2 class="fw-bold">CANIFA</h2>
				<p>Hướng đến mục tiêu mang lại niềm vui mặc mới mỗi ngày cho
					hàng triệu người tiêu dùng Việt. Chúng tôi tin rằng người dân Việt
					Nam cũng đang hướng đến một cuộc sống năng động, tích cực hơn.</p>
				<button class="btn btn-outline-dark">XEM THÊM</button>
			</div>
			<div class="col-md-6 text-center mt-3 mt-md-0">
				<img src="images/family.jpg" alt="Gia đình mặc áo đỏ"
					class="img-fluid rounded" style="max-width: 300px;">
			</div>
		</div>
	</section>

	<!-- Footer -->
	<jsp:include page="footer.jsp" />

	<!-- Bootstrap JS -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>