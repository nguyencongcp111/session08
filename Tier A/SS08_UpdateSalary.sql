CREATE TABLE employees (
emp_id SERIAL PRIMARY KEY,
emp_name VARCHAR(100),
job_level INT,
salary NUMERIC
);

INSERT INTO employees (emp_name, job_level, salary) VALUES
('Nguyễn Văn An', 1, 12000000),
('Trần Thị Bình', 2, 18500000),
('Lê Hoàng Cường', 3, 35000000),
('Phạm Minh Đức', 1, 12500000),
('Đặng Thu Hà', 2, 19000000),
('Vũ Hải Nam', 1, 11000000),
('Hoàng Thị Lan', 3, 40000000),
('Bùi Văn Khánh', 2, 21000000),
('Ngô Thanh Tâm', 1, 13000000),
('Lý Gia Hân', 2, 22500000);

select * from employees;

-- Tạo Procedure adjust_salary(p_emp_id INT, OUT p_new_salary NUMERIC) để:
-- Nhận emp_id của nhân viên
-- Cập nhật lương theo quy tắc trên
-- Trả về p_new_salary (lương mới) sau khi cập nhật
create or replace procedure adjust_salary(p_emp_id INT, INOUT p_new_salary NUMERIC)
language plpgsql
as $$
begin
	update employees set salary = salary * case
	when job_level = 1 then  1.05
	when job_level = 2 then  1.1
	when job_level = 3 then  1.15
	else 1
	end
	where emp_id = p_emp_id
	returning salary into p_new_salary;
	raise notice 'Nhân viên % được cập nhật lương. Lương hiện tại: %', p_emp_id, p_new_salary;
	end;
$$;

    call adjust_salary (7, p_new_salary);
	select p_new_salary;

	-- hoặc

	call adjust_salary (7,0);
