CREATE TABLE users (
    user_id TEXT,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id TEXT,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT
);

CREATE TABLE booking_commercials (
    id TEXT,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity REAL
);

CREATE TABLE items (
    item_id TEXT,
    item_name TEXT,
    item_rate REAL
);
INSERT INTO users VALUES 
('u1','John','9999999999','john@gmail.com','Address1'),
('u2','Sam','8888888888','sam@gmail.com','Address2'),
('u3','Ravi','7777777777','ravi@gmail.com','Address3'),
('u4','Anil','6666666666','anil@gmail.com','Address4'),
('u5','Priya','5555555555','priya@gmail.com','Address5'),
('u6','Kiran','4444444444','kiran@gmail.com','Address6'),
('u7','Sneha','3333333333','sneha@gmail.com','Address7'),
('u8','Arjun','2222222222','arjun@gmail.com','Address8'),
('u9','Meena','1111111111','meena@gmail.com','Address9'),
('u10','Rahul','0000000000','rahul@gmail.com','Address10');

INSERT INTO bookings VALUES
('b1','2021-11-10','r1','u1'),
('b2','2021-11-15','r2','u1'),
('b3','2021-10-10','r3','u2'),
('b4','2021-11-20','r4','u3'),
('b5','2021-09-25','r5','u4'),
('b6','2021-10-05','r6','u5'),
('b7','2021-11-01','r7','u6'),
('b8','2021-11-18','r8','u7'),
('b9','2021-10-22','r9','u8'),
('b10','2021-11-25','r10','u9');

INSERT INTO items VALUES
('i1','Paratha',20),
('i2','Curry',100),
('i3','Rice',50),
('i4','Paneer',150),
('i5','Roti',10),
('i6','Dal',80),
('i7','Chicken',200),
('i8','Fish',180),
('i9','Juice',60),
('i10','Tea',20);

INSERT INTO booking_commercials VALUES
('c1','b1','bill1','2021-11-10','i1',2),
('c2','b1','bill1','2021-11-10','i2',1),
('c3','b2','bill2','2021-11-15','i2',5),
('c4','b3','bill3','2021-10-10','i1',10),
('c5','b4','bill4','2021-11-20','i3',3),
('c6','b5','bill5','2021-09-25','i4',2),
('c7','b6','bill6','2021-10-05','i5',10),
('c8','b7','bill7','2021-11-01','i6',4),
('c9','b8','bill8','2021-11-18','i7',2),
('c10','b9','bill9','2021-10-22','i8',1),
('c11','b3','bill10','2021-10-15','i7',10); 