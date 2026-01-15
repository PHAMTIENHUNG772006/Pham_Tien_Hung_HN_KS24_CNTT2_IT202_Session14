drop database session14_bt01;
create database session14_bt01;
use session14_bt01;



create table users (
	user_id int primary key auto_increment,
    username varchar(50) unique not null,
    post_count int default 0
);

create table posts (
  post_id int primary key auto_increment,
  user_id int not null,
  content text not null,
  created_at datetime default current_timestamp,
  constraint posts_fk_users foreign key (user_id) references users(user_id)
) ;


INSERT INTO users (username) VALUES
('alice'),
('bob');



delimiter //
create procedure sp_create_post(in p_user_id int , in p_content  text)
begin 

	if not exists (select 1 from users where user_id = p_user_id) then
        signal sqlstate '45000'
            set message_text = 'không có thông tin người dùng này';
    rollback;
    end if;

	if trim(p_content) = '' or p_content is null then
        signal sqlstate '45000'
            set message_text = 'Nội dung không được phép rỗng/null';
    rollback;
    end if;
    
    insert into posts (user_id,content) value (p_user_id,p_content);
	 
	update users
    set post_count = post_count + 1 
    where user_id = p_user_id;
	commit;
end //
    
-- nội dung rỗng
call sp_create_post(1,'');
-- user không tồn tại
call sp_create_post(3,'bài viết của user không tồn tại ');
-- thành công
call sp_create_post(1,'bài viết của user không tồn tại ');



















