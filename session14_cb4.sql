drop database session13_lt04;
create database session13_lt04;
use session13_lt04;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    available_seats INT NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO students (student_name) VALUES ('Nguyễn Văn An'), ('Trần Thị Ba');

INSERT INTO courses (course_name, available_seats) VALUES 
('Lập trình C', 25), 
('Cơ sở dữ liệu', 22);



Delimiter //
CREATE procedure register_course(in p_student_name varchar(50), in p_course_name varchar(100))
begin
	declare cr_student_id int;
    declare cr_course_id int;
    
	select course_id into cr_course_id from courses where course_name like p_course_name;
    select student_id into cr_student_id from students where student_name like p_student_name;
	start transaction;
    
	if not exists (select 1 from courses where course_name = p_course_name) then
        signal sqlstate '45000'
            set message_text = 'không có khóa học này';
    end if;

    if not exists (select 1 from students where student_name = p_student_name) then
        signal sqlstate '45000'
            set message_text = 'không có sinh viên này';
    end if;

    
     insert into enrollments  (student_id,course_id) values (cr_student_id,cr_course_id);
   
    
    update courses set available_seats = available_seats - 1 where course_name like p_course_name;
    commit;
end //

-- số có tên user
call register_course('Nguyễn Văn hưng', 'Lập trình C');

-- số có tên course
call register_course('Nguyễn Văn A', 'Lập trình A');


-- số không dư đủ
call register_course('Nguyễn Văn An', 'Lập trình C');

