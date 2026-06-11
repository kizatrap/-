package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import dao.UserDao;
import entity.User;

@WebServlet("/register")
public class RegisterController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Điều hướng người dùng sang trang giao diện đăng ký
        request.getRequestDispatcher("/views/user/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Lấy dữ liệu từ Form đăng ký gửi lên
        String id = request.getParameter("id");
        String password = request.getParameter("password");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");

        // 1. Kiểm tra xem tài khoản đã tồn tại trong DB chưa
        User existingUser = userDao.findById(id);
        if (existingUser != null) {
            request.setAttribute("message", "Tên tài khoản này đã tồn tại!");
            request.getRequestDispatcher("/views/user/register.jsp").forward(request, response);
            return;
        }

        // 2. Tạo đối tượng User mới để lưu vào Database
        User newUser = new User();
        newUser.setId(id);
        newUser.setPassword(password);
        newUser.setFullname(fullname);
        newUser.setEmail(email);
        newUser.setAdmin(false); // Mặc định tài khoản đăng ký mới là User thường

        try {
            // Gọi hàm tạo mới trong UserDao của Duy
            userDao.create(newUser); 
            
            // Đăng ký thành công thì chuyển hướng thẳng về trang đăng nhập
            response.sendRedirect(request.getContextPath() + "/login");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Đã xảy ra lỗi trong quá trình tạo tài khoản!");
            request.getRequestDispatcher("/views/user/register.jsp").forward(request, response);
        }
    }
}