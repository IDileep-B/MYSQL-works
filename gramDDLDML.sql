CREATE DATABASE gramDB;
USE gramDB;
show tables;

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    Username VARCHAR(50) UNIQUE NOT NULL,
    FullName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password VARCHAR(20) NOT NULL,
    Bio TEXT,
    IsVerified BOOLEAN DEFAULT FALSE,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

select * from users;


INSERT INTO Users (UserID,Username, FullName, Email, Password)
VALUES
(1,'ajay', 'Ajay Varma', 'ajay@gmail.com', 'pass123'),
(2,'rahgu', 'Naga Rahgu', 'raghu@gmail.com', 'pass123'),
(3,'manikumar', 'Mani Kumar', 'manikumar@gmail.com', 'pass123'),
(4,'josnavi', 'Josnavi', 'josnavi@gmail.com', 'pass123'),
(5,'srilekha', 'Sri lekha', 'srilekha@gmail.com', 'pass123');



select * from users;

ALTER TABLE Users
ADD COLUMN PhoneNumber VARCHAR(15);

ALTER TABLE Users
MODIFY COLUMN FullName VARCHAR(150);

ALTER TABLE Users
CHANGE COLUMN Bio Biography TEXT;

ALTER TABLE UserInfo
DROP COLUMN PhoneNumber;

ALTER TABLE Users
RENAME TO UserInfo;

select * from UserInfo;

Drop TABLE UserInfo;

TRUNCATE TABLE UserInfo;

CREATE TABLE Posts (
    PostID INT PRIMARY KEY,
    UserID INT NOT NULL,
    Caption TEXT,
    ImageURL VARCHAR(255) NOT NULL,
    LikesCount INT DEFAULT 0,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Comments (
    CommentID INT PRIMARY KEY,
    PostID BIGINT NOT NULL,
    UserID INT NOT NULL,
    CommentText VARCHAR(255) NOT NULL,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (PostID) REFERENCES Posts(PostID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);


CREATE TABLE Likes (
    LikeID INT PRIMARY KEY,
    PostID BIGINT NOT NULL,
    UserID INT NOT NULL,
    LikedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (PostID) REFERENCES Posts(PostID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);


insert into users 
value(6,'keerthi','Keerthi','keerthi@gmail.com','k@123','Coder','1','2026-04-04 09:33:54');

insert into users values 
(7,'satwik','satwik','satwik@gmail.com','sw@123','Coder','0','2026-04-04 09:33:54'),
(8,'rajendra','rajendra','rajendra@gmail.com','R@123','Coder','1','2026-04-04 09:33:54'),
(9,'harsha','Harsha','harsha@gmail.com','Ha@123','Coder','0','2026-04-04 09:33:54'),
(10,'subhash','Subhash','subhash@gmail.com','Su@123','Coder','1','2026-04-04 09:33:54');

insert into users(userid,username,fullname,email,password)
value(11,'saiteja','Sai Teja','teja@gmail.com','s@123');

insert into users(userid,username,fullname,email,password) values
(12,'prasad','Prasad','prasad@gmail.com','pd@123'),
(13,'thanmai','Thanmai','thanmai@gmail.com','tm@123'),
(14,'mohan','Mohan Akhil','mohan@gmail.com','Ma@123');

select * from users;

UPDATE Users
SET Bio = 'Python Coder'
WHERE UserID = 12;

UPDATE Users
SET isverified = 1
WHERE UserID = 13;

update users
set password = 'Sai@124'
where email = 'teja@gmail.com';

UPDATE Users
SET IsVerified = True
WHERE  UserID= 2;

SET SQL_SAFE_UPDATES = 0;

select @@SQL_SAFE_UPDATES;

UPDATE Users
SET IsVerified = True;

UPDATE Users
SET Bio = 'Python Coders'
where bio='Coder';

DELETE FROM Users
WHERE UserID = 3;

DELETE FROM Users
WHERE email = 'satwik@gmail.com';

DELETE FROM Users
WHERE Bio = 'Python Coders';

select * from users;