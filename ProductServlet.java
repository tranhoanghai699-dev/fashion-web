package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.ProductDAO;
import model.products;

@WebServlet("/ProductServlet")
public class ProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        ProductDAO dao = new ProductDAO();

        try (PrintWriter out = response.getWriter()) {
            if ("add".equals(action)) {
                products p = new products(
                        request.getParameter("idsp"),
                        request.getParameter("tensp"),
                        request.getParameter("hangsx"),
                        Float.parseFloat(request.getParameter("gia")),
                        Integer.parseInt(request.getParameter("soluong")),
                        request.getParameter("mota"),
                        request.getParameter("hinhanh"));
                if (dao.insert(p)) {
                    out.println("<h2>Thêm sản phẩm thành công!</h2>");
                } else {
                    out.println("<h3>Thêm sản phẩm thất bại!</h3>");
                }

            } else if ("update".equals(action)) {
                products p = new products(
                        request.getParameter("idsp"),
                        request.getParameter("tensp"),
                        request.getParameter("hangsx"),
                        Float.parseFloat(request.getParameter("gia")),
                        Integer.parseInt(request.getParameter("soluong")),
                        request.getParameter("mota"),
                        request.getParameter("hinhanh"));
                if (dao.update(p)) {
                    out.println("<h2>Cập nhật thành công!</h2>");
                } else {
                    out.println("<h3>Cập nhật thất bại!</h3>");
                }

            } else if ("delete".equals(action)) {
                if (dao.delete(request.getParameter("idsp"))) {
                    out.println("<h2>Xoá thành công!</h2>");
                } else {
                    out.println("<h3>Không thể xoá sản phẩm!</h3>");
                }
            }

            out.println("<a href='form.jsp'>Quay lại</a>");
        }
    }
}
