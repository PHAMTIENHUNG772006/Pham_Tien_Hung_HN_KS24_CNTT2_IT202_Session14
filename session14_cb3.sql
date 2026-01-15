drop database session13_lt03;
create database session13_lt03;
use session13_lt03;

CREATE TABLE company_funds (
    fund_id INT PRIMARY KEY AUTO_INCREMENT,
    balance DECIMAL(15,2) NOT NULL -- Số dư quỹ công ty
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,   -- Tên nhân viên
    salary DECIMAL(10,2) NOT NULL    -- Lương nhân viên
);

CREATE TABLE payroll (
    payroll_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,                      -- ID nhân viên (FK)
    salary DECIMAL(10,2) NOT NULL,   -- Lương được nhận
    pay_date DATE NOT NULL,          -- Ngày nhận lương
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);


INSERT INTO company_funds (balance) VALUES (50000.00);

INSERT INTO employees (emp_name, salary) VALUES
('Nguyễn Văn An', 5000.00),
('Trần Thị Bốn', 4000.00),
('Lê Văn Cường', 3500.00),
('Hoàng Thị Dung', 4500.00),
('Phạm Văn Em', 3800.00);



Delimiter //
CREATE procedure transaction_moneyforemployee(in p_emp_id  int, in p_salary decimal(10,2))
begin
	start transaction;
    if (select balance from company_funds where fund_id = 1) < 0  then
		signal sqlstate '45000' set message_text = 'Tiền trong tài khoản không đủ';
    rollback;
    end if;
    
     insert into payroll  (emp_id,salary,pay_date) values (p_emp_id,p_salary,now());
   
    
    update company_funds set balance = balance - p_salary where fund_id = 1;
    commit;
end //

-- số không dư đủ
call transaction_moneyforemployee(1, 20000000);

-- số dư đủ
call transaction_moneyforemployee(1, 20000);