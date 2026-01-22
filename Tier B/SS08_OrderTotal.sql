CREATE TABLE order_detail (
id SERIAL PRIMARY KEY,
order_id INT,
product_name VARCHAR(100),
quantity INT,
unit_price NUMERIC
);

INSERT INTO order_detail (order_id, product_name, quantity, unit_price) VALUES
(101, 'Chuột không dây Logitech', 2, 250000),
(101, 'Bàn phím cơ AKKO', 1, 1200000),
(102, 'Tai nghe Sony WH-1000XM4', 1, 6500000),
(103, 'Lót chuột cỡ lớn', 3, 150000),
(103, 'Cáp sạc USB-C', 5, 80000),
(104, 'Màn hình Dell UltraSharp', 2, 5800000),
(105, 'Loa Bluetooth Marshall', 1, 4200000),
(105, 'Pin dự phòng Anker', 2, 950000),
(106, 'Ổ cứng SSD Samsung 1TB', 1, 2300000),
(106, 'Ram Kingston 16GB', 2, 1100000);

-- Viết một Stored Procedure có tên calculate_order_total(order_id_input INT, OUT total NUMERIC)
-- Tham số order_id_input: mã đơn hàng cần tính
-- Tham số total: tổng giá trị đơn hàng
-- Trong Procedure:
-- Viết câu lệnh tính tổng tiền theo order_id
create or replace procedure calculate_order_total 
(
order_id_input INT,
INOUT total NUMERIC
)

language plpgsql
as $$
begin
	select sum(unit_price*quantity) into total from order_detail
	where order_id = order_id_input;
end; $$;
DO $$
declare
	total numeric;
BEGIN
    call calculate_order_total (105, total);
	RAISE NOTICE 'Đơn hàng có tổng tiền là %', total;
END
$$;