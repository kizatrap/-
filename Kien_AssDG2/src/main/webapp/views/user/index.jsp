<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- Cấu hình taglib chuẩn JSTL dành riêng cho Jakarta EE 11 / Tomcat 11 --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Online Entertainment - Trang Chủ</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        /* CSS cố định kích thước khung ảnh, tránh vỡ giao diện */
        .card-img-container {
            height: 220px;
            overflow: hidden;
            background-color: #f0f0f0;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .card-img-top {
            width: 100%;
            height: 100%;
            object-fit: cover; /* Ép ảnh vừa khít khung hình ảnh gốc */
        }
    </style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-warning mb-4 shadow-sm">
        <div class="container">
            <a class="navbar-brand text-danger fw-bold fs-3" href="${pageContext.request.contextPath}/home">ONLINE ENTERTAINMENT</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link text-dark fw-semibold" href="${pageContext.request.contextPath}/favorites">MY FAVORITES</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <c:choose>
                        <c:when test="${empty sessionScope.currentUser}">
                            <li class="nav-item">
                                <a class="btn btn-outline-dark btn-sm rounded-pill px-3" href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item d-flex align-items-center">
                                <span class="navbar-text text-dark me-3 fw-medium">Chào, ${sessionScope.currentUser.fullname}</span>
                                <a class="btn btn-danger btn-sm rounded-pill px-3" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mb-5">
        <div class="row">
            <c:if test="${not empty videos}">
                <c:forEach var="item" items="${videos}">
                    <div class="col-md-4 mb-4">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-img-container">
                                <c:choose>
                                    <%-- Nếu chuỗi poster trống hoặc chứa tên file cục bộ bị lỗi (haitet.jpg), ép nạp trực tiếp ảnh Chuyến Xe Ngày Tết --%>
                                    <c:when test="${empty item.poster || item.poster == 'haitet.jpg' || !item.poster.startsWith('http')}">
                                        <img src="https://i.ytimg.com/vi/bYk6u6T0M8I/maxresdefault.jpg" 
                                             class="card-img-top" 
                                             alt="Chuyến Xe Ngày Tết">
                                    </c:when>
                                    <c:otherwise>
                                        <%-- Sử dụng sự kiện onerror: Nếu link từ DB chết, tự động thế bằng ảnh Chuyến Xe Ngày Tết lập tức --%>
                                        <img src="${item.poster}" 
                                             class="card-img-top" 
                                             alt="${item.title}"
                                             onerror="this.src='https://i.ytimg.com/vi/bYk6u6T0M8I/maxresdefault.jpg'">
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            
                            <div class="card-body">
                                <h5 class="card-title text-dark fw-bold text-truncate" title="${item.title}">
                                    ${item.title}
                                </h5>
                                <p class="card-text text-secondary mb-0">
                                    Lượt xem: <span class="badge bg-primary rounded-pill">${item.views}</span>
                                </p>
                            </div>
                            
                            <div class="card-footer bg-transparent border-top-0 d-flex justify-content-between pb-3 px-3">
                                <a href="${pageContext.request.contextPath}/like?id=${item.id}" class="btn btn-success btn-sm px-4 rounded-pill">Like</a>
                                <a href="${pageContext.request.contextPath}/share?id=${item.id}" class="btn text-white btn-sm px-4 rounded-pill" style="background-color: #ff7f27;">Share</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:if>
            
            <%-- Hiển thị thông báo nếu không tìm thấy dữ liệu --%>
            <c:if test="${empty videos}">
                <div class="col-12 text-center text-muted mt-5">
                    <h5 class="fw-light">Không có tiểu phẩm nào để hiển thị.</h5>
                </div>
            </c:if>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>