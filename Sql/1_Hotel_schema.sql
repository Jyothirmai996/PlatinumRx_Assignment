CREATE TABLE users (
    user_id VARCHAR(50),
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50),
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);

CREATE TABLE items (
    item_id VARCHAR(50),
    item_name VARCHAR(100),
    item_rate INT
);

CREATE TABLE booking_commercials (
    id VARCHAR(50),
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity FLOAT
);
-- More users
INSERT INTO users VALUES
('U1','John','9999999999','john@mail.com','ABC Street'),
('U2','Alice','8888888888','alice@mail.com','XYZ Street'),
('U3','Bob','7777777777','bob@mail.com','LMN Street');

-- More bookings (different months)
INSERT INTO bookings VALUES
('B1','2021-11-10 10:00:00','R1','U1'),
('B2','2021-10-05 09:00:00','R2','U2'),
('B3','2021-10-15 14:00:00','R3','U3'),
('B4','2021-11-20 18:00:00','R2','U2'),
('B5','2021-12-01 12:00:00','R1','U3');

-- More items
INSERT INTO items VALUES
('I1','Paratha',50),
('I2','Veg Curry',280),
('I3','Fried Rice',120),
('I4','Familypack chicken Biryani',1500);


-- More booking commercials (important for bills)
INSERT INTO booking_commercials VALUES
('C1','B1','BL1','2021-11-10 12:00:00','I1',2),
('C2','B1','BL1','2021-11-10 12:00:00','I2',1),

('C3','B2','BL2','2021-10-05 11:00:00','I2',5),
('C4','B2','BL2','2021-10-05 11:00:00','I3',2),

('C5','B3','BL3','2021-10-15 15:00:00','I1',10),
('C6','B3','BL3','2021-10-15 15:00:00','I4',3),

('C7','B4','BL4','2021-11-20 19:00:00','I3',4),
('C8','B4','BL4','2021-11-20 19:00:00','I4',2),

('C9','B5','BL5','2021-10-01 13:00:00','I2',6),
('C10','B5','BL5','2021-10-01 13:00:00','I1',8);