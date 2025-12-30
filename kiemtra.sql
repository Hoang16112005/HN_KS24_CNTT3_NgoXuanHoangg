create database modulemanage;
use modulemanage;

create table student (
	student_id int primary key auto_increment,
    student_name varchar(20),
    student_email varchar(255),
    student_phone varchar(10)
);

create table course (
	course_id int primary key auto_increment,
    course_name varchar(20),
    course_credit int check (course_credit > 0)
);

create table enrollment (
	student_id int,
	course_id int,
	primary key (student_id,course_id),
	foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    grade decimal(3,2) default 0
);

insert into student(student_name, student_email, student_phone)
value 
('Xuân Hoàng', 'nxh16112005@gmail.com', '0917758758'),
('Hoàng Xuân Ngô', 'nxh20051611@gmail.com', '0917123456'),
('Nguyễn Tiến Thành', 'nguyentienthanh@gmail.com', '0123456789'),
('Bàng Trọng Tú', 'bangtrongtu@gmail.com', '0987654321'),
('Bánh Trong Tủ', 'banhtrongtu@gmail.com', '1611200522');

insert into course (course_name, course_credit)
value
('Lập trình C++', '4'),
('Lập trình Python', '1'),
('Lập trình Java', '3'),
('Lập trình Javascript', '5'),
('Lập trình Web', '2');

insert into enrollment(student_id, course_id, grade)
value 
(1, 1, 9),
(2, 3, 8),
(3, 4, 9);

update enrollment
set grade = 9.0
where student_id = 2 and course_id = 3;

select student_name, student_email, student_phone
from student;

delete from course where course_id = 101;
-- 0 row affected vì không có khóa học có id 101 trong bảng
