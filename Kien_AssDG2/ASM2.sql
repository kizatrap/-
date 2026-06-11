-- 1. Tạo Cơ Sở Dữ Liệu có tên OE_Entertainment
CREATE DATABASE OE_Entertainment;
GO
USE OE_Entertainment;
GO

-- 2. Tạo Bảng Người dùng (User)
CREATE TABLE [User] (
    Id VARCHAR(50) PRIMARY KEY,
    Password VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Fullname NVARCHAR(100) NOT NULL,
    Admin BIT NOT NULL DEFAULT 0
);

-- 3. Tạo Bảng Video/Tiểu phẩm (Video)
CREATE TABLE Video (
    Id VARCHAR(50) PRIMARY KEY,
    Title NVARCHAR(255) NOT NULL,
    Poster VARCHAR(255),
    Views INT NOT NULL DEFAULT 0,
    Description NVARCHAR(MAX),
    Active BIT NOT NULL DEFAULT 1
);

-- 4. Tạo Bảng Yêu thích (Favorite) - Thiết lập khóa ngoại liên kết với User và Video
CREATE TABLE Favorite (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserId VARCHAR(50) FOREIGN KEY REFERENCES [User](Id) ON DELETE CASCADE,
    VideoId VARCHAR(50) FOREIGN KEY REFERENCES Video(Id) ON DELETE CASCADE,
    LikeDate DATE NOT NULL DEFAULT GETDATE(),
    CONSTRAINT UNIQUE_User_Video UNIQUE(UserId, VideoId)
);

-- 5. Tạo Bảng Chia sẻ thông tin (Share)
CREATE TABLE Share (
    Id BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserId VARCHAR(50) FOREIGN KEY REFERENCES [User](Id),
    VideoId VARCHAR(50) FOREIGN KEY REFERENCES Video(Id) ON DELETE CASCADE,
    Emails VARCHAR(MAX) NOT NULL, -- Chứa danh sách các email nhận link chia sẻ
    ShareDate DATE NOT NULL DEFAULT GETDATE()
);
GO

-- =======================================================
-- ĐOẠN SCRIPT CHÈN DỮ LIỆU MẪU (MOCK DATA) ĐỂ CHẠY THỬ
-- =======================================================

-- Chèn tài khoản mẫu (Mật khẩu đều là 123456)
INSERT INTO [User] (Id, Password, Email, Fullname, Admin) VALUES 
('duyngu12', '	', 'duy@gmail.com', N'Nguyễn Khánh Duy', 1), -- Tài khoản admin
('user01', '123456', 'user01@gmail.com', N'Người Dùng Thử 1', 0);

-- Chèn 6 video/tiểu phẩm mẫu để hiển thị lên Trang chủ
INSERT INTO Video (Id, Title, Poster, Views, Description, Active) VALUES
('V01', N'Tiểu Phẩm Hài: Kén Rể Ngày Tết', 'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?w=500', 1520, N'Một tiểu phẩm hài vô cùng đặc sắc về chủ đề kén rể đầu năm.', 1),
('V02', N'Hài Kịch: Chuyện Công Sở Đời Thường', 'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500', 980, N'Những tình huống dở khóc dở cười chốn văn phòng làm việc.', 1),
('V03', N'Gặp Nhau Cuối Tuần: Thầy Bói Xem Voi', 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500', 2450, N'Tiểu phẩm hài châm biếm sâu sắc về các hủ tục lạc hậu.', 1),
('V04', N'Hài Dân Gian: Trạng Quỳnh Sơ Tán', 'https://images.unsplash.com/photo-1505686994434-e3cc5abf1330?w=500', 610, N'Giai thoại trạng Quỳnh được phóng tác thành tiểu phẩm hài hước.', 1),
('V05', N'Trích Đoạn: Chuyện Gia Đình Cuối Năm', 'https://images.unsplash.com/photo-1574267432553-4b4628081c31?w=500', 1890, N'Tình cảm gia đình ấm áp pha lẫn những trích đoạn hài hước vui nhộn.', 1),
('V06', N'Hài Tết: Chuyến Xe Ngày Cuối Năm', 'https://images.unsplash.com/photo-1478720143033-6a972678aa30?w=500', 3100, N'Hành trình về quê ăn tết đầy ắp tiếng cười và niềm vui.', 1);

UPDATE Video SET poster = 'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500' WHERE id = 'V001'; -- Thay id tương ứng của bạn
UPDATE Video SET poster = 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500' WHERE id = 'V002';
UPDATE Video SET poster = 'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?w=500' WHERE id = 'V003';