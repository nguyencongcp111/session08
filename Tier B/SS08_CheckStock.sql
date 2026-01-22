CREATE TABLE inventory (
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100),
quantity INT
);

INSERT INTO inventory (product_name, quantity) VALUES
('Laptop Dell XPS 13', 15),
('Bàn phím cơ Logitech', 50),
('Chuột không dây Apple', 30),
('Màn hình Samsung 27 inch', 20),
('Tai nghe Sony WH-1000XM5', 12),
('Ổ cứng SSD 1TB', 100),
('Cáp sạc USB-C', 200),
('Loa Bluetooth Marshall', 8),
(' Webcam Logitech C922', 25),
('Túi chống sốc Laptop', 60);

select * from inventory


-- Viết một Procedure có tên check_stock(p_id INT, p_qty INT) để:
-- Kiểm tra xem sản phẩm có đủ hàng không
-- Nếu quantity < p_qty, in ra thông báo lỗi bằng RAISE EXCEPTION ‘Không đủ hàng trong kho’
create or replace procedure check_stock(p_id INT, p_qty INT)
language plpgsql
as $$
begin
	if exists (select product_id from inventory where p_id = product_id and quantity < p_qty) then
		raise notice 'Sản phẩm % không đủ hàng trong kho!', p_id;
	else 
		raise notice 'Sản phẩm % đủ hàng trong kho!', p_id;
	end if;
end; $$;

-- Đủ hàng
call check_stock (1, 1);

-- Không đủ hàng
call check_stock (8, 9);