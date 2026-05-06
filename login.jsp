<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Form đăng nhập</title>
	<link rel="stylesheet" href="css/login_styles.css">
</head>
<body>
	<header></header>

	<div class="login-main">
		<form action="#" method="post" class="form">
			<h1>Đăng Nhập</h1>
			<input type="text" name="username" placeholder="Tên Tài Khoản"
				required><br> <input type="password" name="password"
				placeholder="Mật Khẩu" required><br>
			<br>
			<button type="submit">Đăng Nhập Ngay</button>
			<br> <a href="forgotpw.jsp">Quên Mật Khẩu?</a><br> <a
				href="register.jsp">Tạo Tài Khoản Ngay</a>
		</form>
		
		<!-- Link quay lại -->
		<a href="${pageContext.request.contextPath}/home">Quay lại trang chủ</a>
	</div>

	<footer></footer>
</body>
</html>