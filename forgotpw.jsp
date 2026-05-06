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
            <h1>Quên mật khẩu</h1>

            <p style="font-size:14px; color:#555;">
                Nhập địa chỉ email hoặc tên tài khoản của bạn để khôi phục mật khẩu.
            </p>

            <!-- Nhập email hoặc username -->
            <input type="text" name="email" placeholder="Email hoặc Tên tài khoản" required><br>

            <!-- Nút gửi yêu cầu -->
            <button type="submit">Gửi yêu cầu đặt lại</button>

            <br><br>
            <!-- Link quay lại -->
            <a href="login.jsp">Quay lại trang đăng nhập</a><br>
            <a href="${pageContext.request.contextPath}/home">Về trang chủ</a>
        </form>
    </div>

	<footer></footer>
</body>
</html>