<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Quản lý Sản phẩm</title>
	<link rel="stylesheet" href="css/form_style.css">
	<script>
        // Hàm kiểm tra dữ liệu trước khi gửi form
        function kiemTraNhapLieu() {
    		let id = document.getElementById("idsp").value.trim();
		    let ten = document.getElementById("tensp").value.trim();
		    let hangsx = document.getElementById("hangsx").value.trim();
		    let gia = document.getElementById("gia").value.trim();
		    let soluong = document.getElementById("soluong").value.trim();
		    let mota = document.getElementById("mota").value.trim();
		    let hinhanh = document.getElementById("hinhanh").value.trim();

            // --- Kiểm tra độ dài ---
            if (id.length == 0 || id.length > 10) {
                alert("Mã sản phẩm phải có từ 1 đến 10 ký tự!");
                document.getElementById("idsp").focus();
                return false;
            }

            if (ten.length == 0 || ten.length > 30) {
                alert("Tên sản phẩm phải có từ 1 đến 30 ký tự!");
                document.getElementById("tensp").focus();
                return false;
            }

            if (hangsx.length == 0 || hangsx.length > 50) {
                alert("Tên hãng sản xuất phải có từ 1 đến 50 ký tự!");
                document.getElementById("hangsx").focus();
                return false;
            }

            // --- Kiểm tra giá ---
            if (gia == "" || isNaN(gia) || gia <= 0) {
                alert("Giá phải là số dương!");
                document.getElementById("gia").focus();
                return false;
            }

            // --- Kiểm tra số lượng ---
                if (soluong == "" || isNaN(soluong) || soluong <= 0) {
                alert("Số lượng phải lớn hơn 0!");
                document.getElementById("soluong").focus();
                return false;
            }

            // --- Nếu mọi thứ hợp lệ ---
            return true;
        }
    </script>
</head>
<body>
	<h2>QUẢN LÝ DỮ LIỆU SẢN PHẨM</h2>

	<form action="ProductServlet" method="post" onsubmit="return kiemTraNhapLieu();">
		<label for="idsp">Mã Sản Phẩm:</label><br> 
		<input type="text" id="idsp" name="idsp" placeholder="Nhập mã sản phẩm (tối đa 10 ký tự)" required><br><br> 
		
		<label for="tensp">Tên Sản Phẩm:</label><br> 
		<input type="text" id="tensp" name="tensp" placeholder="Nhập tên sản phẩm (tối đa 30 ký tự)" required><br><br> 
		
		<label for="hangsx">Hãng Sản Xuất:</label><br>
		<input type="text" id="hangsx" name="hangsx" placeholder="Nhập tên hãng sản xuất (tối đa 50 ký tự)" required><br><br> 
		
		<label for="gia">Giá:</label><br> 
		<input type="number" id="gia" name="gia" placeholder="Nhập giá sách" required><br><br> 
		
		<label for="soluong">Số lượng:</label><br> 
		<input type="number" id="soluong" name="soluong" placeholder="Nhập số lượng" required><br> 
		<small>Ghi chú: Số lượng phải lớn hơn 0</small><br><br>
		
		<label for="mota">Mô tả:</label><br> 
		<input type="text" id="mota" name="mota" placeholder="Nhập mô tả chi tiết sản phẩm" required><br><br> 
		
		<label for="hinhanh">Hình Ảnh:</label><br> 
		<input type="text" id="hinhanh" name="hinhanh" placeholder="Nhập đường dẫn hình ảnh" required><br><br> 
		
		<button type="submit" name="action" value="add">Thêm mới</button>
    	<button type="submit" name="action" value="update">Cập nhật</button>
    	<button type="submit" name="action" value="delete">Xoá</button>
		<input type="reset" value="Nhập lại">
		
		<div class="text-center mt-4">
    		<a href="${pageContext.request.contextPath}/home" class="btn btn-outline-primary">
        		<i class="bi bi-arrow-left-circle"></i> Quay lại trang chủ
    		</a>
		</div>
		
	</form>
</body>
</html>