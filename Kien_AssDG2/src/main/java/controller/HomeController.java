package controller;

// Import chính xác địa chỉ package ngắn gọn mới
import dao.VideoDao;
import entity.Video;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/home")
public class HomeController extends HttpServlet {
    private VideoDao videoDao = new VideoDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Lấy danh sách video từ database truyền sang JSP
        List<Video> list = videoDao.findTop6();
        request.setAttribute("videos", list);
        
        // Chuyển hướng sang giao diện trang chủ
        request.getRequestDispatcher("/views/user/index.jsp").forward(request, response);
    }
}