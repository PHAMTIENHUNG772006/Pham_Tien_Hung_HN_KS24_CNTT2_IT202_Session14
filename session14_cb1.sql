drop database session13_lt01;
create database session13_lt01;
use session13_lt01;

create table accounts (
	account_id int primary key auto_increment,
    account_name varchar(255) not null,
    balance decimal(10,2)
);

INSERT INTO accounts (account_name, balance) VALUES 

('Nguyễn Văn An', 1000.00),

('Trần Thị Bảy', 500.00);


Delimiter //
CREATE procedure transaction_money_account(in from_account  int, in to_account  int, in amount  decimal(10,2))
begin
	start transaction;
    if (select balance from accounts where account_id = from_account) < amount  then
		signal sqlstate '45000' set message_text = 'Tiền trong tài khoản không đủ';
    rollback;
    end if;
    
    update accounts set balance = balance - amount where account_id = from_account;
    update accounts set balance = balance + amount where account_id = to_account;
   
    commit;
end //


call transaction_money_account(1,2, 200);