<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Form đăng ký</title>
	<link rel="stylesheet" href="css/styledangki.css">
</head>
<body>
	<header></header>
	
	<div class="register-main">
		<hr>
		<form action="#" method="post" class="form">
			<h1>Đăng Ký</h1>
			<input type="text" name="username" placeholder="Nhập tên tài khoản" required><br> 
			<input type="email" name="email" placeholder="Nhập email" required><br> 
			<input type="password" name="password" placeholder="Nhập mật khẩu" required><br>
			<button type="submit" class="register_button">Đăng Ký Ngay</button>
		</form>
		
		<!-- Link quay lại -->
		<a href="login.jsp">Quay lại trang đăng nhập</a><br>
		<a href="${pageContext.request.contextPath}/home">Quay lại trang chủ</a>
	</div>
	
	<footer></footer>	
</body>
</html>