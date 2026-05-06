package model;

//Lớp products đóng vai trò bean (hay entity) lưu trữ 
//dữ liệu để truyền giữa các phương thức 
public class products {
	private String idsp;
	private String tensp;
	private String hangsx;
	private float gia;
	private int soluong;
	private String mota;
	private String hinhanh;

	public products(String idsp, String tensp, String hangsx, float gia, int soluong, String mota, String hinhanh) {
		this.idsp = idsp;
		this.tensp = tensp;
		this.hangsx = hangsx;
		this.gia = gia;
		this.soluong = soluong;
		this.mota = mota;
		this.hinhanh = hinhanh;
	}

	public String getIdsp() {
		return idsp;
	}

	public void setIdsp(String idsp) {
		this.idsp = idsp;
	}

	public String getTensp() {
		return tensp;
	}

	public void setTensp(String tensp) {
		this.tensp = tensp;
	}

	public String getHangsx() {
		return hangsx;
	}

	public void setHangsx(String hangsx) {
		this.hangsx = hangsx;
	}

	public float getGia() {
		return gia;
	}

	public void setGia(float gia) {
		this.gia = gia;
	}

	public int getSoluong() {
		return soluong;
	}

	public void setSoluong(int soluong) {
		this.soluong = soluong;
	}

	public String getMota() {
		return mota;
	}

	public void setMota(String mota) {
		this.mota = mota;
	}

	public String getHinhanh() {
		return hinhanh;
	}

	public void setHinhanh(String hinhanh) {
		this.hinhanh = hinhanh;
	}
}
