create database ASSJAVA4;
-- Tạo bảng User
CREATE TABLE Users (
    Id VARCHAR(50) PRIMARY KEY,
    Password VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Fullname NVARCHAR(100),
    Admin BIT
);

-- Tạo bảng Video
CREATE TABLE Video (
    Id VARCHAR(50) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    Poster NVARCHAR(255),
    Views INT DEFAULT 0,
    Description NVARCHAR(200),
    Active BIT
);

-- Tạo bảng Favorite
CREATE TABLE Favorite (
    Id VARCHAR(50) PRIMARY KEY,
    UserId VARCHAR(50) NOT NULL ,
    VideoId VARCHAR(50) NOT NULL ,
    LikeDate DATE,
    UNIQUE (UserId, VideoId),
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (VideoId) REFERENCES Video(Id)
);

-- Tạo bảng Share
CREATE TABLE Share (
    Id VARCHAR(50) PRIMARY KEY ,
    UserId VARCHAR(50) NOT NULL,
    VideoId VARCHAR(50) NOT NULL,
    Emails  VARCHAR(100),
    ShareDate DATE,
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (VideoId) REFERENCES Video(Id)
);
select
        v1_0.Title,
        count_big(s1_0.id),
        max(s1_0.ShareDate),
        min(s1_0.ShareDate) 
    from
        Share s1_0 
    join
        Video v1_0 
            on v1_0.Id=s1_0.VideoId 
    group by
        v1_0.Title 
    order by
        count_big(s1_0.id) desc

		SELECT * FROM Video order by views desc
INSERT INTO Users(Id, Password, Email, Fullname, Admin) VALUES
('duy123', 'pass123', 'duy@example.com', N'Duy Nguyễn', 1),
('mai456', 'pass456', 'mai@example.com', N'Mai Trần', 0),
('khoa789', 'pass789', 'khoa@example.com', N'Khoa Lê', 0),
('anh001', 'pass001', 'anh@example.com', N'Anh Phạm', 1),
('linh002', 'pass002', 'linh@example.com', N'Linh Võ', 0);

INSERT INTO Video (Id, Title, Poster, Views, Description, Active) VALUES
('vid006', N'Hướng dẫn python cơ bản', 'python.jpg', 1000, N'Video học lập trình python cho người mới bắt đầu', 0),
('vid002', N'Tutorial Spring Boot', 'spring.jpg', 950, N'Hướng dẫn xây dựng ứng dụng web với Spring Boot', 1),
('vid003', N'JPA và Hibernate', 'jpa.jpg', 800, N'Giải thích chi tiết về ORM trong Java', 1),
('vid004', N'Java Collection Framework', 'collection.jpg', 500, N'Tổng quan về các cấu trúc dữ liệu trong Java', 1),
('vid005', N'Xử lý ngoại lệ trong Java', 'exception.jpg', 300, N'Cách sử dụng try-catch và custom exception', 0);

INSERT INTO Favorite (id,UserId, VideoId, LikeDate) VALUES
('1','duy123', 'vid001', '2025-11-01'),
('2','mai456', 'vid002', '2025-11-02'),
('3','khoa789', 'vid003', '2025-11-03'),
('4','duy123', 'vid004', '2025-11-04'),
('5','linh002', 'vid002', '2025-12-08');

INSERT INTO Share (id,UserId, VideoId, Emails, ShareDate) VALUES
('1','duy123', 'vid001', 'friend1@example.com', '2025-11-01'),
('2','mai456', 'vid002', 'friend2@example.com', '2025-11-02'),
('3','khoa789', 'vid003', 'friend3@example.com', '2025-11-03'),
('4','anh001', 'vid004', 'friend4@example.com', '2025-11-04'),
('5','linh002', 'vid005', 'friend5@example.com', '2025-11-05');

SELECT u FROM User u WHERE u.id = :id OR u.email = :email
SELECT v FROM Video v WHERE v.title LIKE :keyword

select o.video, count(o)from Favorite o group by o.video order by count(o) desc
SELECT v FROM Video v WHERE v.id NOT IN (SELECT f.video.id FROM Favorite f)
SELECT s.video FROM Share s WHERE YEAR(s.sharedAt) = 2024 ORDER BY s.sharedAt DESC
SELECT s.video.title, COUNT(s),MIN(s.sharedAt),MAX(s.sharedAt) FROM Share s GROUP BY s.video.title ORDER BY COUNT(s) DESC
select * from share

select
        v1_0.Id,
        v1_0.Active,
        v1_0.Description,
        v1_0.Poster,
        v1_0.Title,
        v1_0.Views,
        f1_0.VideoId,
        f1_0.id,
        f1_0.LikeDate,
        u1_0.Id,
        u1_0.Admin,
        u1_0.Email,
        u1_0.Fullname,
        u1_0.Password 
    from
        Video v1_0 
    left join
        Favorite f1_0 
            on v1_0.Id=f1_0.VideoId 
    left join
        Users u1_0 
            on u1_0.Id=f1_0.UserId 
    where
        v1_0.Id='duy123'

		SELECT * FROM Favorite 