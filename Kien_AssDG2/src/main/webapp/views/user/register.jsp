<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng Ký Tài Khoản</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light d-flex align-items-center" style="min-height: 100vh;">

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card shadow border-0 rounded-4">
                    <div class="card-body p-5">
                        <h2 class="text-center fw-bold text-dark mb-4">ĐĂNG KÝ</h2>
                        
                        <%-- Hiển thị thông báo lỗi nếu có --%>
                        <c:if test="${not empty message}">
                            <div class="alert alert-danger text-center py-2" role="alert">
                                ${message}
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/register" method="POST">
                            <div class="mb-3">
                                <label for="id" class="form-label fw-medium">Tên tài khoản (ID)</label>
                                <input type="text" class="form-control rounded-pill" id="id" name="id" required placeholder="Nhập tên tài khoản...">
                            </div>

                            <div class="mb-3">
                                <label for="password" class="form-label fw-medium">Mật khẩu</label>
                                <input type="password" class="form-control rounded-pill" id="password" name="password" required placeholder="Nhập mật khẩu...">
                            </div>

                            <div class="mb-3">
                                <label for="fullname" class="form-label fw-medium">Họ và tên</label>
                                <input type="text" class="form-control rounded-pill" id="fullname" name="fullname" required placeholder="Nhập họ và tên...">
                            </div>

                            <div class="mb-4">
                                <label for="email" class="form-label fw-medium">Địa chỉ Email</label>
                                <input type="email" class="form-control rounded-pill" id="email" name="email" required placeholder="Nhập email...">
                            </div>

                            <button type="submit" class="btn btn-warning w-100 fw-bold py-2 rounded-pill text-dark shadow-sm">
                                ĐĂNG KÝ
                            </button>
                        </form>

                        <div class="text-center mt-4">
                            <span class="text-muted">Đã có tài khoản?</span>
                            <a href="${pageContext.request.contextPath}/login" class="text-danger fw-semibold text-decoration-none ms-1">Đăng nhập ngay</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>