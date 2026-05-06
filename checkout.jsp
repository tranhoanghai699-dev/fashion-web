<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Thanh toán</title>
	<style>
		* {
	  			box-sizing: border-box;
			}
		img{
			width: 80px;
			height: 100px;
		}
		select{
			border: 2px solid lightBlue;
			width:100%;  padding: 16px;
		}
		.select{
			flex: 1;
		}
		.input-label{
			border: 2px solid lightBlue;
			width:100%;  padding: 16px;
		}
		button{
			border: 2px solid lightBlue; 
			color: lightBlue; 
			width: 100%; 
			height: 40px;
		}
	    h4, p {
	        margin: 0;
	        padding: 0;
	    }
	    .chung{
	    	display: flex; justify-content: space-between;
	    }
	
		.select{
			flex: 1;
		}
	</style>
</head>
<body>
	<!-- Header -->
	<jsp:include page="navbar.jsp" />

	<div style="padding: 20px;">
		<h4>&#128100 Đăng nhập/Đăng ký</h4>
		<div style="display: flex; justify-content: space-between;">
			<div>
				<p>Đăng nhập/Đăng ký để nhận ưu đãi giảm thành viên đến 20%</p>
				<div style="background-color: antiquewhite; width: 250px">
					<p>
						<span style="color: red;">Giảm 80k cho lần mua sắm đầu tiên</span>
					</p>
				</div>
			</div>
			<div>
				<button
					style="background-color: black; color: white; height: 40px; width: 200px;">
					<a href="login.jsp" style="text-decoration: none; color: white;">Đăng
						nhập/Đăng ký</a>
				</button>
			</div>
		</div>
		<div class="chung" style="width: 100%;">
			<div style="flex: 1">
				<hr>
			</div>
			<div style="padding: 0px 10px;">Hoặc</div>
			<div style="flex: 1">
				<hr>
			</div>
		</div>
		<br>
		<h4>Mua hàng không đăng nhập</h4>
		<br> <label for="name">Họ và tên</label><br> <input
			class="input-label" type="text" name="name" id="name"
			placeholder="Nhập họ tên"><br> <br> <label
			for="sdt">Số điện thoại</label><br> <input class="input-label"
			type="number" name="sdt" id="sdt"
			placeholder="Nhập số điện thoại nhận hàng"><br> <br>

		<div style="display: flex; width: 100%; gap: 10px;">
			<div class="select">
				<label for="tinh">Tỉnh/Thành phố</label> <select id="tinh"
					name="tinh">
					<option value>Tỉnh/Thành phố</option>
					<option value>Hà Nội</option>
					<option value>Hải Phòng</option>
					<option value>Hòa Bình</option>
				</select>
			</div>
			<div class="select">
				<label for="quan">Quận/Huyện</label> <select id="quan" name="quan">
					<option value>Quận/Huyện</option>
					<option value>.....</option>
					<option value>.....</option>
					<option value>.....</option>
				</select>
			</div>
			<div class="select">
				<label for="phuong">Phường/Xã</label> <select id="phuong"
					name="phuong">
					<option value>Quận/Huyện</option>
					<option value>.....</option>
					<option value>.....</option>
					<option value>.....</option>
				</select>
			</div>
		</div>
		<br> <label>Địa chỉ chi tiết</label><br> <input
			class="input-label" type="text" name="DCLK" id="DCLK"
			placeholder="Nhập địa chỉ chi tiết" style="width: 100%"><br>
		<br>
		<h4>&#9951 Phương thức vận chuyển</h4>
		<ul>
			<li style="opacity: 0.5;">Cập nhật thông tin giao hàng để xem
				chi phí và thời gian giao hàng</li>
		</ul>
		<br> <br>
		<h4>&#128196 Xuất hóa đơn điện tử</h4>
		<ul>
			<li style="opacity: 0.5;">Bạn muốn xuất hóa đơn điện tử? <strong>Nhập
					thông tin <a href="url">tại đây</a>
			</strong></li>
		</ul>
		<br> <br>
		<h4>Sản phẩm (4)</h4>
		<div class="chung">
			<div style="display: flex; gap: 10px;">
				<div>
					<img src="images/aocodo.webp">
				</div>
				<div style="opacity: 0.5; text-align: left;">
					<p>Áo phông unisex người lớn Cờ đỏ sao vàng</p>
					<p>5T667G77-SF788-L</p>
					<p>Đỏ SF788 | L</p>
				</div>
			</div>
			<div style="text-align: right;">
				<p>
					<span style="color: red;">-20%</span> <strike>199.000 đ</strike>
				</p>
				<p>
					<span style="color: red;">159.200 đ</span>
				</p>
			</div>
		</div>

		<br> <br>
		<div class="chung">
			<label for="ma"><strong>&#x1F39F Mã ưu đãi:</strong></label> <input
				type="text" name="ma" id="ma" placeholder="Nhập mã tại đây">
		</div>

		<h4>Chi tiết hóa đơn hàng</h4>
		<div style="display: flex; justify-content: space-between;">
			<div style="text-align: left;">
				<p>Giá đơn hàng</p>
				<p>Giảm giá trực tiếp</p>
				<p>Phí vận chuyển</p>
			</div>
			<div style="text-align: right">
				<p>796.000 đ</p>
				<p>
					<span style="color: red;">Tiết kiệm -159.200 đ</span>
				</p>
				<p>0 đ</p>
			</div>
		</div>
		<br>
		<h4>Tổng tiền thanh toán</h4>
		<div class="chung">
			<div style="text-align: left;">
				<p>(Đã bao gồm thuế VAT)</p>
			</div>
			<div style="text-align: right;">
				<p>636.800 đ</p>
				<p>
					<span style="color: red;">Tiết kiệm 159.200 đ</span>
				<p>
			</div>
		</div>
		<button onclick="Thanhtoan()"><a href="${pageContext.request.contextPath}/home">Thanh toán</a></button>
	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<!-- Footer -->
	<jsp:include page="footer.jsp" />
</body>
</html>