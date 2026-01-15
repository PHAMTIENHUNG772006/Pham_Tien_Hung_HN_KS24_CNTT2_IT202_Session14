drop database session13_lt02;
create database session13_lt02;
use session13_lt02;


CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    price DECIMAL(10,2),
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10,2),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products (product_name, price, stock) VALUES
('Laptop Dell', 1500.00, 10),
('iPhone 13', 1200.00, 8),
('Samsung TV', 800.00, 5),
('AirPods Pro', 250.00, 20),
('MacBook Air', 1300.00, 7);




Delimiter //
CREATE procedure p_insert_order(in p_product_id int, in p_quantity int)
begin
	
    declare price_product decimal(10,2);
    select price into price_product from products where product_id = p_product_id;

	start transaction;
    if (select stock from products where product_id = p_product_id) < p_quantity  then
		signal sqlstate '45000' set message_text = 'Số lượng hàng tồn không đủ';
    rollback;
    end if;
    
    insert into orders (product_id,quantity,total_price) values (p_product_id,p_quantity,(p_quantity * price_product));
   
    update products set stock = stock - p_quantity where product_id = p_product_id;
   
    commit;
end //


call p_insert_order(1,2);


select * from products;
select * from orders;

