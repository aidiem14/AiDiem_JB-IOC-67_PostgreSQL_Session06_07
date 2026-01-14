create table department (
	id serial primary key,
	name varchar(50)
);

create table employee (
	id serial primary key,
	full_name varchar(100),
	department_id int,
	salary numeric(10,2)
);

insert into department (name) values
('Kế Toán'), ('Nhân sự'), ('Marketing'), ('IT');

insert into department (name) values
('Phát triển'), ('Luật');

insert into employee (full_name, department_id, salary) values
('Dương Thanh Thảo', 1, 10000000),
('Đặng Thùy Dương', 1, 8000000),
('Trần Thu Dương', 1, 9000000),
('Dặng Ngọc Thịnh', 2, 11000000),
('Đinh Trần Quốc Mạnh', 2, 12000000),
('Vũ Trọng Kha', 2, 13000000),
('Vũ Ngọc Thảo', 3, 15000000),
('Nguyễn Thị Bình', 3, 14000000),
('Lại Ngọc Thanh', 3, 10500000),
('Mai Văn Tâm', 4, 20000000),
('Dương Đình Tú', 4, 25000000),
('Vũ Quang Hạnh', 4, 18000000);

-- Liệt kê danh sách nhân viên cùng tên phòng ban của họ
select e.full_name, d.name
from employee e join department d on e.department_id = d.id;

-- Tính lương trung bình của từng phòng ban
select d.name as department_name, round(avg(e.salary),2) as avg_salary
from employee e join department d on e.department_id = d.id
group by department_name;

-- Hiển thị các phòng ban có lương trung bình > 10 triệu
select d.name as "Tên Phòng Ban", round(avg(e.salary),2) as "Lương Trung Bình"
from department d join employee e on d.id = e.department_id
group by "Tên Phòng Ban"
having round(avg(e.salary),2) > 10000000;

-- Liệt kê phòng ban không có nhân viên nào
select d.name from department d
left join employee e on d.id = e.department_id
where e.id is null;
