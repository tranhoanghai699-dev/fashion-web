package dao;

import java.sql.*;
import java.util.*;
import model.products;

public class ProductDAO {

    // Kết nối đến MySQL
    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/Web_thoitrang";
        String user = "root";
        String pass = "26082005";
        return DriverManager.getConnection(url, user, pass);
    }

    // Thêm sản phẩm
    public boolean insert(products p) {
        String sql = "INSERT INTO products (idsp, tensp, hangsx, gia, soluong, mota, hinhanh) VALUES (?,?,?,?,?,?,?)";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getIdsp());
            ps.setString(2, p.getTensp());
            ps.setString(3, p.getHangsx());
            ps.setFloat(4, p.getGia());
            ps.setInt(5, p.getSoluong());
            ps.setString(6, p.getMota());
            ps.setString(7, p.getHinhanh());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Lấy toàn bộ sản phẩm
    public List<products> getAll() {
        List<products> list = new ArrayList<>();
        String sql = "SELECT * FROM products";
        try (Connection conn = getConnection(); Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new products(
                    rs.getString("idsp"),
                    rs.getString("tensp"),
                    rs.getString("hangsx"),
                    rs.getFloat("gia"),
                    rs.getInt("soluong"),
                    rs.getString("mota"),
                    rs.getString("hinhanh")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Cập nhật sản phẩm
    public boolean update(products p) {
        String sql = "UPDATE products SET tensp=?, hangsx=?, gia=?, soluong=?, mota=?, hinhanh=? WHERE idsp=?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getTensp());
            ps.setString(2, p.getHangsx());
            ps.setFloat(3, p.getGia());
            ps.setInt(4, p.getSoluong());
            ps.setString(5, p.getMota());
            ps.setString(6, p.getHinhanh());
            ps.setString(7, p.getIdsp());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Xoá sản phẩm
    public boolean delete(String idsp) {
        String sql = "DELETE FROM products WHERE idsp=?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idsp);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Hàm lấy mã sản phẩm
    public products getById(String idsp) {
        String sql = "SELECT * FROM products WHERE idsp=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idsp);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new products(
                    rs.getString("idsp"),
                    rs.getString("tensp"),
                    rs.getString("hangsx"),
                    rs.getFloat("gia"),
                    rs.getInt("soluong"),
                    rs.getString("mota"),
                    rs.getString("hinhanh")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

}
