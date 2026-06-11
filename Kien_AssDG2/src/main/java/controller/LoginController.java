package controller;

import entity.User;
import dao.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/user/login.jsp").forward(request, response);
    }

    // ĐÃ SỬA: Thay thế "post" lỗi bằng "doPost" chuẩn của Jakarta Servlet
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String id = request.getParameter("id");
        String password = request.getParameter("password");

        // Kiểm tra thông tin đăng nhập từ database
        User user = userDao.findById(id);
        if (user != null && user.getPassword().equals(password)) {
            request.getSession().setAttribute("currentUser", user);
            response.sendRedirect(request.getContextPath() + "/home");
        } else {
            request.setAttribute("message", "Sai tài khoản hoặc mật khẩu!");
            request.getRequestDispatcher("/views/user/login.jsp").forward(request, response);
        }
    }
}