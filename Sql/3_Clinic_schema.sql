CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customers (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount INT,
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customers(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(100),
    amount INT,
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Clinics
INSERT INTO clinics VALUES
('C1','HealthCare Clinic','Hyderabad','Telangana','India'),
('C2','LifeCare Clinic','Hyderabad','Telangana','India'),
('C3','Wellness Center','Bangalore','Karnataka','India'),
('C4','Prime Clinic','Chennai','Tamil Nadu','India'),
('C5','Care Plus','Chennai','Tamil Nadu','India'),
('C6','City Health','Mumbai','Maharashtra','India');


-- Customers
INSERT INTO customers VALUES
('U1','John','9999999999'),
('U2','Alice','8888888888'),
('U3','Bob','7777777777'),
('U4','David','6666666666'),
('U5','Emma','5555555555'),
('U6','Noah','4444444444'),
('U7','Sophia','3333333333'),
('U8','Liam','2222222222'),
('U9','Olivia','1111111111'),
('U10','Ethan','1010101010');

-- Clinic Sales (different months + channels)
INSERT INTO clinic_sales VALUES
('O1','U1','C1',23000,'2021-10-05 10:00:00','online'),
('O2','U2','C1',38000,'2021-10-10 12:00:00','offline'),
('O3','U3','C2',40600,'2021-10-15 14:00:00','online'),
('O4','U1','C2',14500,'2021-11-05 09:00:00','offline'),
('O5','U4','C3',53000,'2021-11-10 11:00:00','online'),
('O6','U2','C3',22500,'2021-12-01 15:00:00','offline'),
('O7','U3','C1',39500,'2021-12-05 16:00:00','online'),
('O8','U5','C4',60900,'2021-10-08 10:00:00','online'),
('O9','U6','C5',20000,'2021-10-12 12:00:00','offline'),
('O10','U2','C6',7000,'2021-10-20 14:00:00','online'),

('O11','U3','C4',8000,'2021-11-10 09:00:00','offline'),
('O12','U4','C5',9500,'2021-11-15 11:00:00','online'),
('O13','U1','C6',10000,'2021-11-18 13:00:00','offline'),

('O14','U5','C4',5000,'2021-12-05 15:00:00','online'),
('O15','U6','C5',9500,'2021-12-10 16:00:00','offline'),
('O16','U3','C6',10000,'2021-12-12 17:00:00','online'),
('O17','U7','C1',4500,'2021-10-10 10:00:00','online'),
('O18','U8','C2',3200,'2021-10-11 11:00:00','offline'),
('O19','U9','C3',2800,'2021-10-12 12:00:00','online'),
('O20','U10','C4',5100,'2021-10-13 13:00:00','offline');

-- Expenses (monthly expenses per clinic)
INSERT INTO expenses VALUES
('E1','C1','Medicines',1600,'2021-10-06 08:00:00'),
('E2','C2','Equipment',1500,'2021-10-16 10:00:00'),
('E3','C3','Staff Salary',2000,'2021-11-11 09:00:00'),
('E4','C1','Maintenance',1200,'2021-11-06 07:00:00'),
('E5','C2','Supplies',1300,'2021-12-02 06:00:00'),
('E6','C3','Electricity',12000,'2021-12-03 05:00:00'),
('E7','C4','Staff',25500,'2021-10-09 08:00:00'),
('E8','C5','Equipment',1800,'2021-10-13 09:00:00'),
('E9','C6','Maintenance',3000,'2021-10-21 07:00:00'),

('E10','C4','Medicines',23000,'2021-11-11 08:00:00'),
('E11','C5','Salary',22100,'2021-11-16 09:00:00'),
('E12','C6','Electricity',2500,'2021-11-19 06:00:00'),

('E13','C4','Supplies',1800,'2021-12-06 08:00:00'),
('E14','C5','Maintenance',2000,'2021-12-11 09:00:00'),
('E15','C6','Staff',2700,'2021-12-13 05:00:00');