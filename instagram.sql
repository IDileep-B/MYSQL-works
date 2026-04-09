show databases;
show databases;
use instagramDB;

create table users(
	user_id int primary key ,
	username varchar(50) unique,
	email varchar(50),
	password varchar(50) not null,
	bio text,
	createdat datetime default current_timestamp

);

insert into users
value(1,'saaketh12','saaketh','saaketh@gmail.com','s@123','987226543210','content creator','2026-04-17 11:52:54');


insert into users values
(2,'dileep02','dileep','dileep@gmail.com','d@123','9876543210','analyst','2026-04-17 11:58:54'),
(3,'ravi05','ravi','ravi@gmail.com','r@123','9876543210','raw data ','2026-04-17 11:42:54'),
(4,'thomasshalby08','thomas','thomas@gmail.com','t@123','9876543210','singer','2026-04-17 01:52:54'),
(5,'alice66','alice','alice@gmail.com','a@123','9876543210','ruler','2026-04-17 09:52:54');

    alter table users
    rename to user_data;
    

select * from users;



create table posts(
	post_id int primary key,
	user_id int not null,
    caption text,
    imageURL varchar(255) not null,
    likescount int default 0,
    createdat timestamp default current_timestamp,
    foreign key (user_id) references users(user_id)
    );
    
create table comments(
	commentID int primary key,
    post_id int not null,
    user_id int not null,
    commentText varchar(255) not null,
    createdAt datetime default current_timestamp,
    foreign key (post_id) references posts(post_id),
    foreign key (user_id) references users(user_id)
    );
    
create table likes(
	like_id int primary key,
    post_id int not null,
    user_id int not null,
    likedAt datetime default current_timestamp,
    foreign key (post_id) references posts(post_id),
    foreign key (user_id) references users(user_id)
    );
    