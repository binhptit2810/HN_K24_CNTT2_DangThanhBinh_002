-- tạo và sử dụng database
create database hackathon;
use hackathon;

-- tạo bảng Customers
create table Customers(
	customer_id VARCHAR(10) primary key,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL
);

-- tạo bảng InsuranceAgents
create table InsuranceAgents(
	agent_id VARCHAR(10) primary key,
    full_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    years_of_experience INT CHECK(years_of_experience >= 0),
    commission_rate DECIMAL(5, 2) CHECK(commission_rate >= 0)
);
-- tạo bảng Policies
create table Policies(
	policy_id INT auto_increment primary key,
    customer_id varchar(10),
    agent_id VARCHAR(10),
    start_date timestamp not null,
    end_date TIMESTAMP NOT NULL,
    status ENUM ('Active', 'Expired','Cancelled'),
    FOREIGN KEY (customer_id) references Customers(customer_id),
    foreign key(agent_id) references InsuranceAgents(agent_id)
);
-- tạo bảng ClaimPayments
create table ClaimPayments(
		payment_id INT auto_increment primary key,
        policy_id int,
        payment_method VARCHAR(50) NOT NULL,
        payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        amount DECIMAL(15, 2) check(amount >=0),
        foreign key (policy_id) references Policies(policy_id)
);

-- thêm dữ liệu vào bảng
insert into Customers
values('C001','Nguyen Van An','0912345678','Hanoi, Vietnam'),
('C002','Tran Thi Binh','0923456789','Ho Chi Minh, Vietnam'),
('C003','Le Minh Chau','0934567890','Da Nang, Vietnam'),
('C004','Pham Hoang Duc','0945678901','Can Tho, Vietnam'),
('C005','Vu Thi Hoa','0956789012','Hai Phong, Vietnam');

insert into InsuranceAgents
values('A001','Nguyen Van Minh','Mien Bac',10,5.50),
('A002','Tran Thi Lan','Mien Nam',15,7.00),
('A003','Le Hoang Nam','Mien Trung',8,4.50),
('A004','Pham Quang Huy','Mien Tay',20,8.00),
('A005','Vu Thi Mai','Mien Bac',5,3.50);

insert into Policies
values(1,'C001','A001','2024-01-01 08:00:00','2025-01-01 08:00:00','Active'),
(2,'C002','A002','2024-02-01 09:30:00','2025-02-01 09:30:00','Expired'),
(3,'C003','A003','2023-03-02 10:00:00','2024-03-02 10:00:00','Active'),
(4,'C004','A004','2024-05-02 14:00:00','2025-05-02 14:00:00','Cancelled'),
(5,'C005','A005','2024-06-03 15:30:00','2025-06-03 15:30:00','Cancelled');

insert into ClaimPayments
values(1,1,'Bank Transfer','2024-05-01 08:45:00',5000000.00),
(2,2,'Bank Transfer','2024-06-01 10:00:00',7500000.00),
(3,4,'Cash','2024-08-02 15:00:00',2000000.00),
(4,1,'Bank Transfer','2024-09-04 11:00:00',3000000.00),
(5,3,'Credit Card','2023-10-05 14:00:00',1500000.00);

-- Viết câu lệnh thay đổi địa chỉ của khách hàng có customer_id = 'C002' thành "District 1, Ho Chi Minh City".
update Customers set address = 'District1, Ho Chi Minh City' where customer_id = 'C002' ;


-- Thay đổi trạng thái nhân viên:. Nhân viên có mã A001 đạt thành tích tốt, hãy tăng years_of_experience thêm 2 năm và tăng commission_rate thêm 1.5%.
update InsuranceAgents set years_of_experience = years_of_experience + 2 ,commission_rate =commission_rate  + 1.5 where agent_id = 'A001';

-- Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các hợp đồng trong bảng Policiescó trạng thái là "Cancelled" và ngày bắt đầu trước ngày "2024-06-15".
delete from Policies where status = 'Cancelled' and start_date < '2024-06-15';

-- PHẦN 2 truy vấn dữ liệu cơ bản

-- Liệt kê danh sách các nhân viên bảo hiểm gồm: agent_id, full_name, region có số năm kinh nghiệm (years_of_experience) trên 8 năm.
select agent_id, full_name,region from InsuranceAgents where years_of_experience > 8;

-- Lấy thông tin customer_id, full_name, phone của những khách hàng có tên chứa từ khóa "Nguyen".
select customer_id, full_name, phone from Customers where full_name like '%Nguyen%';

-- Hiển thị danh sách tất cả các hợp đồng gồm: policy_id, start_date, status, sắp xếp theo ngày bắt đầu (start_date) giảm dần.
select policy_id, start_date, status from Policies order by (start_date) desc;

-- Lấy thông tin 3 bản ghi đầu tiên trong bảng ClaimPayments có phương thức thanh toán là 'Bank Transfer'.
select * from ClaimPayments where payment_method = 'Bank Transfer' limit 3;

-- Hiển thị thông tin gồm mã nhân viên (agent_id) và tên nhân viên (full_name) từ bảng InsuranceAgents, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (LIMIT và OFFSET).
select agent_id,full_name from InsuranceAgents limit 3 offset 2;

-- PHẦN 3 Truy vấn nâng cao 

-- 13 Tính tổng tiền bồi thường (SUM(amount)) theo từng phương thức thanh toán (payment_method). Kết quả hiển thị 2 cột: payment_method và Total_Payout.
select p.payment_method ,sum(amount) as  Total_Payout from ClaimPayments p group by p.payment_method;

-- 15 Lấy thông tin chi tiết các nhân viên (agent_id, full_name, commission_rate) có mức hoa hồng cao hơn mức hoa hồng trung bình của tất cả các nhân viên.
select agent_id, full_name, commission_rate
from InsuranceAgents 
where commission_rate > (
	select avg(commission_rate) from InsuranceAgents
);


