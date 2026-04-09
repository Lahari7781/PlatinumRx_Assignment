-- CLINICS TABLE
CREATE TABLE clinics (
    cid TEXT,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

-- CUSTOMER TABLE
CREATE TABLE customer (
    uid TEXT,
    name TEXT,
    mobile TEXT
);

-- CLINIC SALES TABLE
CREATE TABLE clinic_sales (
    oid TEXT,
    uid TEXT,
    cid TEXT,
    amount INT,
    datetime TEXT,
    sales_channel TEXT
);

-- EXPENSES TABLE
CREATE TABLE expenses (
    eid TEXT,
    cid TEXT,
    description TEXT,
    amount INT,
    datetime TEXT
);
-- INSERT INTO clinics
INSERT INTO clinics VALUES
('c1','ABC Clinic','Hyderabad','Telangana','India'),
('c2','XYZ Clinic','Hyderabad','Telangana','India'),
('c3','PQR Clinic','Chennai','Tamil Nadu','India'),
('c4','Care Clinic','Bangalore','Karnataka','India'),
('c5','Health Plus','Bangalore','Karnataka','India'),
('c6','Wellness Center','Mumbai','Maharashtra','India'),
('c7','City Clinic','Mumbai','Maharashtra','India'),
('c8','LifeCare','Delhi','Delhi','India'),
('c9','Medico','Delhi','Delhi','India'),
('c10','Apollo Mini','Chennai','Tamil Nadu','India');

-- INSERT INTO customer
INSERT INTO customer VALUES
('u1','John','9999999999'),
('u2','Sam','8888888888'),
('u3','Ravi','7777777777'),
('u4','Anil','6666666666'),
('u5','Priya','5555555555'),
('u6','Kiran','4444444444'),
('u7','Sneha','3333333333'),
('u8','Arjun','2222222222'),
('u9','Meena','1111111111'),
('u10','Rahul','0000000000');

-- INSERT INTO clinic_sales
INSERT INTO clinic_sales VALUES
('o1','u1','c1',2000,'2021-09-10','online'),
('o2','u2','c1',3000,'2021-09-12','offline'),
('o3','u1','c2',5000,'2021-09-15','online'),
('o4','u3','c3',4000,'2021-09-18','offline'),
('o5','u2','c2',2500,'2021-10-10','online'),
('o6','u4','c4',3500,'2021-09-11','offline'),
('o7','u5','c5',4500,'2021-09-20','online'),
('o8','u6','c6',6000,'2021-10-05','offline'),
('o9','u7','c7',7000,'2021-10-12','online'),
('o10','u8','c8',5500,'2021-09-25','offline');
-- INSERT INTO expenses
INSERT INTO expenses VALUES
('e1','c1','rent',1000,'2021-09-10'),
('e2','c1','salary',1500,'2021-09-12'),
('e3','c2','rent',2000,'2021-09-15'),
('e4','c3','salary',1000,'2021-09-18'),
('e5','c2','rent',1000,'2021-10-10'),
('e6','c4','salary',1200,'2021-09-11'),
('e7','c5','rent',1800,'2021-09-20'),
('e8','c6','salary',2500,'2021-10-05'),
('e9','c7','rent',3000,'2021-10-12'),
('e10','c8','salary',2000,'2021-09-25');