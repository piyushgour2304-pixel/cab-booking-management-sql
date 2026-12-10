
CREATE DATABASE ca_booking_project;
USE ca_booking_project;

-- 1. Customer table
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    registration_date DATE
);

-- 2. Driver table
CREATE TABLE driver (
    driver_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    license_no VARCHAR(50) UNIQUE
);

-- 3. Cab table
CREATE TABLE cab (
    cab_id INT PRIMARY KEY,
    vehicle_no VARCHAR(50) UNIQUE,
    cab_type VARCHAR(50),
    driver_id INT,
    FOREIGN KEY (driver_id)
        REFERENCES driver(driver_id)
);

-- 4. Booking table
CREATE TABLE booking (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    cab_id INT,
    driver_id INT,
    booking_time DATETIME,
    pickup_location VARCHAR(100),
    dropoff_location VARCHAR(100),
    status VARCHAR(60),
    cancellation_reason VARCHAR(100),

    FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),

    FOREIGN KEY (cab_id)
        REFERENCES cab(cab_id),

    FOREIGN KEY (driver_id)
        REFERENCES driver(driver_id)
);
CREATE TABLE TripDetails (
    trip_id INT PRIMARY KEY,
    booking_id INT,
    start_time DATETIME,
    end_time DATETIME,
    distance DECIMAL(10,2),
    fare DECIMAL(10,2),

    FOREIGN KEY (booking_id)
        REFERENCES booking(booking_id)
);


CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY,
    booking_id INT,
   
    rating decimal(2,1),
    comments VARCHAR(255),
    feedback_time DATETIME,

    FOREIGN KEY (booking_id)
        REFERENCES booking(booking_id)
);



INSERT INTO customer VALUES
  (1, 'Anjali Sharma', 'anjali.sharma@email.com', '2024-01-10'),
  (2, 'Rohit Verma', 'rohit.verma@email.com', '2024-01-15'),
  (3, 'Priya Singh', 'priya.singh@email.com', '2024-02-02'),
  (4, 'Amit Patel', 'amit.patel@email.com', '2024-02-12'),
  (5, 'Sneha Iyer', 'sneha.iyer@email.com', '2024-03-01');
 
  INSERT INTO driver VALUES
  (101, 'Sunil Kumar', '9000000001', 'DL202001'),
  (102, 'Seema Reddy', '9000000002', 'DL202002'),
  (103, 'Rajesh Yadav', '9000000003', 'DL202003'),
  (104, 'Rakesh Nair', '9000000004', 'DL202004'),
  (105, 'Meena Sharma', '9000000005', 'DL202005');
 
  INSERT INTO cab VALUES
  (201, 'MH01AB1234', 'Sedan', 101),
  (202, 'DL01BC2345', 'SUV', 102),
  (203, 'KA01DE3456', 'Sedan', 103),
  (204, 'GJ01FG4567', 'Hatchback', 104),
  (205, 'TN01HI5678', 'SUV', 105);
 
INSERT INTO booking VALUES
  (301, 1, 201, 101, '2025-07-28 09:00:00', 'Connaught Place', 'Airport', 'Completed', NULL),
  (302, 2, 202, 102, '2025-07-29 13:30:00', 'MG Road', 'Cyber City', 'Cancelled', 'Changed plans'),
  (303, 3, 202, 102, '2025-07-29 18:00:00', 'Home', 'Market', 'Completed', NULL),
  (304, 5, 203, 103, '2025-07-30 09:45:00', 'Powai', 'Thane', 'Completed', NULL),
  (305, 4, 204, 104, '2025-07-30 11:00:00', 'Gandhinagar', 'Ahmedabad', 'Completed', NULL);


INSERT INTO TripDetails VALUES
  (401, 301, '2025-07-28 09:10:00', '2025-07-28 09:50:00', 18.5, 450.00),
  (402, 303, '2025-07-29 18:05:00', '2025-07-29 18:20:00', 4.2, 120.00),
  (403, 304, '2025-07-30 09:55:00', '2025-07-30 10:45:00', 22.0, 500.00),
  (404, 305, '2025-07-30 11:05:00', '2025-07-30 11:55:00', 25.7, 630.00);


INSERT INTO feedback VALUES
  (501, 301, 4.2, 'Smooth ride!', '2025-07-28 10:00:00'),
  (502, 303, 2.8, 'Driver was late', '2025-07-29 18:25:00'),
  (503, 304, 5.0, 'Excellent service', '2025-07-30 10:50:00'),
  (504, 305, 3.0, 'Cab was not clean', '2025-07-30 12:00:00');


select * from customer;
select * from driver;
select * from cab;
select * from booking;
select * from TripDetails;
select * from feedback;




-- select distinct c.customer_id ,c.name , b.status  from customer c 
-- inner join booking b
-- on c.customer_id = b.customer_id 
-- where b.status  = "Completed";


-- select * from feedback 
-- where rating < 4;

-- select sum(t.fare)  from TripDetails t 
-- inner join customer c;



--  For each pickup location, what is the average trip distance?

-- select b.pickup_location , avg(t.distance) from booking b 
-- inner join TripDetails t
-- on b.booking_id = t.booking_id 
-- group by b.pickup_location;

-- List all drivers' names and their assigned cab numbers.

-- select d.name , c.vehicle_no  from  driver d 
-- inner join booking b
-- on d.driver_id = b.driver_id 
-- inner join cab c
-- on c.cab_id =b.cab_id;

-- Which cab type has generated the highest revenue so far?
--  select c.cab_type ,sum(t.fare) as revenue from cab c
--  inner join booking b 
--  on b.cab_id = c.cab_id
--  inner join TripDetails t 
--  on b.booking_id = t.booking_id 
--  group by c.cab_type 
--  order by revenue desc 
--  limit 1
--  ;
 
 select * from TripDetails ;
select * from booking;

--  For each pickup location, what is the average trip distance?
   
     select  b.pickup_location ,avg(t.distance)  from booking b
     inner join TripDetails t 
     on t.booking_id = b.booking_id  
     group by b.pickup_location ;
     
     select * from TripDetails;
     
-- Which driver has received the lowest average feedback rating?
    select d.name , f.rating from  driver d
    inner join booking b
    on b.driver_id = d.driver_id
    inner join feedback f 
    on f.booking_id = b.booking_id
    order by f.rating asc
    limit 1
    ;
    select * from  feedback;
    select * from booking ;
    
    
-- Find all customers whose last booking was cancelled.
select c.name , b.status  from customer c
inner join booking b
on b.customer_id = c.customer_id 
where b.status = "Cancelled"  
and b.booking_time =
 (select max(b2.booking_time) from booking b2 
  where b2.customer_id = c.customer_id 
);

 select * from booking b;

-- List all completed bookings with customer name and cab type
 select c.name , c2.cab_type , b.status  from customer c 
 inner join booking b 
 on b.customer_id = c.customer_id 
 inner join cab c2 
 on c2.driver_id = b.driver_id 
 where b.status = "Completed";
 
 select *from customer;
 select * from cab;
 select * from booking;
 
-- Count total number of bookings for each status
  select count(*) , status from booking 
  group by status;


-- Find the driver who completed the highest number of trips

select d.name , b.status  ,count(*) from driver d 
inner join booking b
on b.driver_id = d.driver_id 
inner join TripDetails t 
on t.booking_id = b.booking_id
group by b.status ,d.name 
; 

select * from driver ;
select * from TripDetails;
select * from booking;

-- Find average fare per cab type

select c.cab_type , avg(t.fare) from cab c
inner join booking b
on   b.cab_id = c.cab_id 
inner join TripDetails t
on t.booking_id = b.booking_id 
group by c.cab_type;

select * from TripDetails;
select * from booking;

select * from cab;
-- List customers who have never cancelled a booking

select c.name , b.status  from customer c
inner  join booking b 
on b.customer_id = c.customer_id 
where b.status != "Cancelled"
 ;
select * from booking b;

