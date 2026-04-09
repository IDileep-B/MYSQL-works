create database instaDB;
show databases;
use instaDB;

create table users(
	user_id int primary key ,
	username varchar(50) unique,
	full_name varchar(50), 
	email varchar(50),
	password varchar(50) not null,
	phone_number varchar(15),
	bio text,
	createdat datetime default current_timestamp
 );
 
 
 insert into users
 value(1,'saaketh12','Saaketh','saaketh@gmail.com','s@123','9876543210','','2026-04-17 11:32:54');
 
 insert into users(user_id,username,full_name,email,password)
 value(6,'srinidhi','Sri nidhi','sri@gmail,com','sri@123');
  
insert into users values
(2,'nikhil1','Nikhil','nikil@gmail.com','nik@123','9876543210','','2026-04-17 11:52:54'),
(3,'praveen3','Praveen','praveen@gmail.com','pra@123','9876543210','Coder','2026-04-17 11:36:54'),
(4,'sapnil789','Sapnil','sapnil@gmail.com','sap@123','9876543210','','2026-04-17 11:34:54'),
(5,'shamukh14','Shanmukh','shanmukh@gmail.com','sha@123','9876543210','','2026-04-17 11:52:54');


ALTER TABLE Users
ADD COLUMN isVerified boolean;

ALTER TABLE Users
MODIFY COLUMN phone_number varchar(20) ;

ALTER TABLE Users
CHANGE COLUMN isVerified verify_status boolean;

ALTER TABLE Users
DROP COLUMN verify_status;

ALTER TABLE Users
RENAME TO user_data;

select * from user_data;
 
 CREATE TABLE Posts (
    PostID INT PRIMARY KEY,
    User_ID INT NOT NULL,
    Caption TEXT,
    ImageURL VARCHAR(255) NOT NULL,
    LikesCount INT DEFAULT 0,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (User_ID) REFERENCES Users(User_id)
);

CREATE TABLE Comments (
    CommentID INT PRIMARY KEY,
    PostID INT NOT NULL,
    User_ID INT NOT NULL,
    CommentText VARCHAR(255) NOT NULL,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (PostID) REFERENCES Posts(PostID),
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID)
);


CREATE TABLE Likes (
    LikeID INT PRIMARY KEY,
    PostID INT NOT NULL,
    UserID INT NOT NULL,
    LikedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (PostID) REFERENCES Posts(PostID),
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID)
);

show tables;

select * from users;

drop table users;

truncate table users;