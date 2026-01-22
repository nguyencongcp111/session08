CREATE TABLE products (
id SERIAL PRIMARY KEY,
name VARCHAR(100),
price NUMERIC,
discount_percent INT
);

INSERT INTO products (name, price, discount_percent) VALUES
('iPhone 15 Pro', 28990000, 10),
('Samsung Galaxy S24', 22500000, 15),
('MacBook Air M2', 26000000, 5),
('Bàn phím cơ AKKO', 1500000, 20),
('Chuột Logitech G502', 1200000, 0),
('Tai nghe Sony WH-1000XM5', 8500000, 12),
('Màn hình Dell UltraSharp', 7200000, 8),
('Sạc dự phòng Anker', 850000, 25),
('Loa Bluetooth Marshall', 5500000, 0),
('Đèn bàn học chống cận', 450000, 30);

select * from products;

drop table products;

CREATE OR REPLACE PROCEDURE calculate_discount(
    p_id INT, 
    INOUT p_final_price NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_price NUMERIC;
    v_discount INT;
BEGIN
    SELECT price, discount_percent 
    INTO v_price, v_discount
    FROM products 
    WHERE id = p_id;

    IF v_discount > 50 THEN
        v_discount := 50;
    END IF;

    p_final_price := v_price - (v_price * v_discount / 100);
END;
$$;

call calculate_discount (10, 0);

alter table products rename column price to final_price;