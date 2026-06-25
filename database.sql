-- DROP TABLES (safe order)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS matches;
DROP TABLE IF EXISTS users;

-- CREATE USERS
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100)
);

-- CREATE MATCHES
CREATE TABLE matches (
    match_id INT PRIMARY KEY,
    fixture VARCHAR(100),
    tournament VARCHAR(100),
    match_status VARCHAR(50),
    base_ticket_price INT
);

-- CREATE BOOKINGS
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    match_id INT REFERENCES matches(match_id),
    seat_number VARCHAR(20),
    payment_status VARCHAR(50),
    total_cost INT
);

-- INSERT USERS
INSERT INTO users VALUES
(1,'Tanvir Rahman','tanvir@mail.com'),
(2,'Asif Haque','asif@mail.com'),
(3,'Sajjad Rahman','sajjad@mail.com'),
(4,'Jannat Ara','jannat@mail.com');

-- INSERT MATCHES
INSERT INTO matches VALUES
(101,'Real Madrid vs Barcelona','Champions League','Available',150),
(102,'Man City vs Liverpool','Premier League','Available',120),
(103,'Bayern Munich vs PSG','Champions League','Available',130),
(104,'Inter Milan vs Napoli','Serie A','Completed',100);

-- INSERT BOOKINGS
INSERT INTO bookings VALUES
(501,1,101,'A1','Paid',150),
(502,1,102,'A2','Paid',120),
(503,2,101,'B1','Paid',150),
(504,2,101,'B2',NULL,150),
(505,3,102,'C1','Paid',120);