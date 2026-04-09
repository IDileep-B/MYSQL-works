create database codegnan;
use codegnan;

CREATE TABLE Students (
    stu_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(30) NOT NULL,
    course VARCHAR(30),
    phoneno VARCHAR(15),
    address VARCHAR(50),
    parent_name VARCHAR(30),
    parent_phno VARCHAR(15),
    attendance DECIMAL(3,2),   
    job_applied INT,           
    exam_reports TEXT
);
alter table students
modify  attendance int;
insert into students values
(1,'saaketh','saaketh@gmail.com','s@123','PFS','9876543210','xxxxx','abc','8765432190',100,3,'Good'),
(2,'Dileep','Dileep@gmail.com','d@123','PFS','9876543210','xxxxx','abc','8765432190',100,3,'better'),
(3,'Ravindra','ravi@gmail.com','r@123','PFS','9876543210','xxxxx','abc','8765432190',100,3,'need improvement'),
(4,'Abid','abid@gmail.com','a@123','PFS','9876543210','xxxxx','abc','8765432190',100,3,'practice well'),
(5,'Beast','beast@gmail.com','b@123','PFS','9876543210','xxxxx','abc','8765432190',100,3,'well coding');

select * from students;

create view  trainer_view as
select name,email,course,attendance,exam_reports from students;

create view program_manager as
select name,email,course,phoneno,parent_name,parent_phno,attendance from students;

create view placements_view as
select stu_id, name,email,course,attendance,job_applied,exam_reports from students;

select * from trainer_view;
select * from program_manager;
select * from placements_view;

