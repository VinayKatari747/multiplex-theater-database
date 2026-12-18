CREATE DATABASE multiplex_db;
USE multiplex_db;

CREATE TABLE theater (
  theater_id INT AUTO_INCREMENT PRIMARY KEY,
  theater_name VARCHAR(50) NOT NULL,
  city VARCHAR(50) NOT NULL,
  address VARCHAR(100) NOT NULL,
  phone VARCHAR(20)
);

CREATE TABLE screens (
  screen_id INT AUTO_INCREMENT PRIMARY KEY,
  screen_name VARCHAR(50) NOT NULL,
  screen_type VARCHAR(20) NOT NULL,
  seating_capacity INT NOT NULL,
  screen_size_inches DECIMAL(6,2) NOT NULL,
  projector_model VARCHAR(50),
  theater_id INT NOT NULL,
  FOREIGN KEY (theater_id) REFERENCES theater(theater_id)
);

CREATE TABLE movies (
  movie_id INT AUTO_INCREMENT PRIMARY KEY,
  movie_name VARCHAR(100) NOT NULL,
  duration_minutes INT NOT NULL,
  movie_language VARCHAR(50) NOT NULL,
  genre VARCHAR(50),
  age_rating VARCHAR(10) NOT NULL,
  release_date DATE NOT NULL
);

CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email_id VARCHAR(100) UNIQUE,
  phone VARCHAR(20)
);

CREATE TABLE staff (
  staff_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  role VARCHAR(30) NOT NULL,
  salary DECIMAL(8,2) NOT NULL,
  hire_date DATE NOT NULL,
  theater_id INT NOT NULL,
  FOREIGN KEY (theater_id) REFERENCES theater(theater_id)
);

CREATE TABLE shows (
  show_id INT AUTO_INCREMENT PRIMARY KEY,
  movie_id INT NOT NULL,
  screen_id INT NOT NULL,
  show_date DATE NOT NULL,
  start_time TIME NOT NULL,
  ticket_price DECIMAL(6,2) NOT NULL,
  FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
  FOREIGN KEY (screen_id) REFERENCES screens(screen_id),
  UNIQUE (screen_id, show_date, start_time)
);

CREATE TABLE seats (
  seat_id INT AUTO_INCREMENT PRIMARY KEY,
  screen_id INT NOT NULL,
  row_label CHAR(1) NOT NULL,
  seat_number INT NOT NULL,
  seat_type VARCHAR(20) NOT NULL DEFAULT 'Regular',
  FOREIGN KEY (screen_id) REFERENCES screens(screen_id),
  UNIQUE (screen_id, row_label, seat_number)
);

CREATE TABLE bookings (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NULL,
  staff_id INT NULL,
  show_id INT NOT NULL,
  booking_datetime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  booking_channel VARCHAR(10) NOT NULL,
  booking_status VARCHAR(15) NOT NULL DEFAULT 'Confirmed',
  total_amount DECIMAL(8,2) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
  FOREIGN KEY (show_id) REFERENCES shows(show_id)
);

CREATE TABLE booking_seats (
  booking_seat_id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  show_id INT NOT NULL,
  seat_id INT NOT NULL,
  price_paid DECIMAL(6,2) NOT NULL,
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
  FOREIGN KEY (show_id) REFERENCES shows(show_id),
  FOREIGN KEY (seat_id) REFERENCES seats(seat_id),
  UNIQUE (show_id, seat_id)
);

CREATE TABLE payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  amount DECIMAL(8,2) NOT NULL,
  payment_method VARCHAR(20) NOT NULL,
  payment_date DATETIME NOT NULL,
  payment_status VARCHAR(10) NOT NULL,
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

CREATE TABLE refunds (
  refund_id INT AUTO_INCREMENT PRIMARY KEY,
  payment_id INT NOT NULL,
  refund_amount DECIMAL(8,2) NOT NULL,
  refund_date DATE,
  refund_reason VARCHAR(100) NOT NULL,
  refund_status VARCHAR(20) NOT NULL,
  FOREIGN KEY (payment_id) REFERENCES payments(payment_id)
);

INSERT INTO theater (theater_name, city, address, phone) VALUES
('Spreeblick Multiplex', 'Berlin', 'Alexanderstrasse 10, 10178 Berlin', '+49 30 5550100');

INSERT INTO screens (screen_name, screen_type, seating_capacity, screen_size_inches, projector_model, theater_id) VALUES
('Screen 1', 'Standard',    5, 400.00, 'Barco DP4K', 1),
('Screen 2', '3D',          5, 400.00, 'Christie CP2220', 1),
('Screen 3', 'Standard',    5, 380.00, 'NEC NC1100L', 1),
('Screen 4', 'Dolby Atmos', 5, 450.00, 'Barco DP4K', 1),
('Screen 5', 'VIP',         5, 300.00, 'Christie CP2220', 1);

INSERT INTO movies (movie_name, duration_minutes, movie_language, genre, age_rating, release_date) VALUES
('Avengers: Doomsday',  150, 'English', 'Action',   'FSK 12', '2026-12-18'),
('Dune: Part Three',    155, 'English', 'Sci-Fi',   'FSK 12', '2026-12-18'),
('Baahubali: The Epic', 224, 'Telugu',  'Action',   'FSK 12', '2025-10-31'),
('Das Boot',            149, 'German',  'Thriller', 'FSK 12', '1981-09-17'),
('Good Bye, Lenin!',    121, 'German',  'Comedy',   'FSK 6',  '2003-02-13');

INSERT INTO customers (first_name, last_name, email_id, phone) VALUES
('Lukas',  'Schneider', 'lukas.schneider@example.com', '+49 170 1234501'),
('Anna',   'Mueller',   'anna.mueller@example.com',    '+49 170 1234502'),
('Mehmet', 'Yilmaz',    'mehmet.yilmaz@example.com',   '+49 170 1234503'),
('Priya',  'Sharma',    'priya.sharma@example.com',    '+49 170 1234504'),
('Felix',  'Hoffmann',  'felix.hoffmann@example.com',  '+49 170 1234505');

INSERT INTO staff (first_name, last_name, role, salary, hire_date, theater_id) VALUES
('Maria',  'Keller',  'Manager',       4200.00, '2019-03-01', 1),
('Tobias', 'Richter', 'Projectionist', 3100.00, '2020-08-15', 1),
('Nina',   'Vogel',   'Cashier',       2600.00, '2022-06-15', 1),
('Emre',   'Demir',   'Cashier',       2600.00, '2023-01-10', 1),
('Clara',  'Neumann', 'Usher',         2300.00, '2024-09-01', 1);

INSERT INTO shows (movie_id, screen_id, show_date, start_time, ticket_price) VALUES
(3, 1, '2026-12-12', '18:00:00', 12.00),
(4, 2, '2026-12-12', '19:30:00', 11.50),
(5, 3, '2026-12-12', '20:00:00', 10.50),
(3, 4, '2026-12-13', '17:00:00', 14.00),
(4, 5, '2026-12-13', '20:30:00', 18.00),
(5, 3, '2026-12-13', '20:00:00', 10.50),
(1, 5, '2026-12-14', '20:30:00', 15.00);

INSERT INTO seats (screen_id, row_label, seat_number, seat_type) VALUES
(1,'A',1,'Regular'),(1,'A',2,'Regular'),(1,'A',3,'Regular'),(1,'A',4,'Regular'),(1,'A',5,'Regular'),
(2,'A',1,'Regular'),(2,'A',2,'Regular'),(2,'A',3,'Regular'),(2,'A',4,'Regular'),(2,'A',5,'Regular'),
(3,'A',1,'Regular'),(3,'A',2,'Regular'),(3,'A',3,'Regular'),(3,'A',4,'Regular'),(3,'A',5,'Regular'),
(4,'A',1,'Premium'),(4,'A',2,'Premium'),(4,'A',3,'Premium'),(4,'A',4,'Premium'),(4,'A',5,'Premium'),
(5,'A',1,'Recliner'),(5,'A',2,'Recliner'),(5,'A',3,'Recliner'),(5,'A',4,'Recliner'),(5,'A',5,'Recliner');

INSERT INTO bookings (customer_id, staff_id, show_id, booking_datetime, booking_channel, booking_status, total_amount) VALUES
(1,    NULL, 1, '2026-12-10 14:20:00', 'Online',  'Confirmed', 24.00),
(2,    NULL, 2, '2026-12-10 18:40:00', 'Online',  'Confirmed', 11.50),
(NULL, 3,    3, '2026-12-12 10:15:00', 'Counter', 'Confirmed', 10.50),
(3,    NULL, 4, '2026-12-11 12:10:00', 'Online',  'Cancelled', 28.00),
(4,    4,    5, '2026-12-11 16:30:00', 'Counter', 'Confirmed', 18.00),
(1,    NULL, 2, '2026-12-11 09:30:00', 'Online',  'Confirmed', 11.50),
(1,    4,    6, '2026-12-12 11:00:00', 'Counter', 'Confirmed', 21.00),
(2,    NULL, 4, '2026-12-12 15:45:00', 'Online',  'Confirmed', 14.00);

INSERT INTO booking_seats (booking_id, show_id, seat_id, price_paid) VALUES
(1, 1, 1,  12.00),
(1, 1, 2,  12.00),
(2, 2, 6,  11.50),
(3, 3, 11, 10.50),
(5, 5, 21, 18.00),
(6, 2, 7,  11.50),
(7, 6, 12, 10.50),
(7, 6, 13, 10.50),
(8, 4, 16, 14.00);

INSERT INTO payments (booking_id, amount, payment_method, payment_date, payment_status) VALUES
(1, 24.00, 'Card', '2026-12-10 14:21:00', 'Success'),
(2, 11.50, 'PayPal', '2026-12-10 18:41:00', 'Success'),
(3, 10.50, 'Cash', '2026-12-12 10:15:00', 'Success'),
(4, 28.00, 'Card', '2026-12-11 12:11:00', 'Success'),
(5, 18.00, 'Girocard', '2026-12-11 16:31:00', 'Success'),
(6, 11.50, 'Card', '2026-12-11 09:31:00', 'Success'),
(7, 21.00, 'Cash', '2026-12-12 11:00:00', 'Success'),
(8, 14.00, 'PayPal', '2026-12-12 15:46:00', 'Failed'),
(8, 14.00, 'Card', '2026-12-12 15:48:00', 'Success');

INSERT INTO refunds (payment_id, refund_amount, refund_date, refund_reason, refund_status) VALUES
(1, 6.00, NULL, 'Sound problem during the show (compensation, 1 of 2 tickets)', 'Pending Decision'),
(2, 5.00, '2026-12-12', 'Show started late, goodwill compensation', 'Approved'),
(3, 5.00, NULL, 'Projector issue in first 20 min (compensation)', 'In Progress'),
(4, 28.00, '2026-12-11', 'Customer cancelled due to illness (full refund)', 'Approved'),
(5, 9.00, NULL, 'Recliner malfunction (compensation)', 'In Progress');

-- Conditional filtering
-- Which German or Telugu shows after 18:00 cost less than 15 EUR from 13 December onward?
SELECT s.show_id, s.show_date, s.start_time, s.ticket_price, m.movie_name, m.movie_language
FROM shows AS s
INNER JOIN movies AS m ON m.movie_id = s.movie_id
WHERE m.movie_language IN ('German', 'Telugu') AND s.ticket_price < 15 AND s.start_time > '18:00:00' AND s.show_date >= '2026-12-13';

-- Which bookings were made online between 10 and 11 December and still have a pending or in-progress refund?
SELECT b.booking_id, b.booking_datetime, b.booking_channel, p.payment_id, p.payment_date, r.refund_reason,r.refund_status, r.refund_amount FROM bookings AS b
INNER JOIN payments AS p ON p.booking_id = b.booking_id
INNER JOIN refunds AS r ON r.payment_id = p.payment_id
WHERE b.booking_datetime BETWEEN '2026-12-10 00:00:00' AND '2026-12-11 23:59:59' AND b.booking_channel = 'Online' AND r.refund_status IN ('In Progress', 'Pending Decision');

-- Data Manipulation (update or delete) 
-- Raise the price of today's and future evening shows (after 19:00) by 1 EUR. Do tickets already sold keep their old price after evening shows go up by 1 EUR
SELECT s.show_id, s.movie_id, s.show_date, s.start_time, s.ticket_price 
FROM shows as S
WHERE s.start_time > '19:00' and s.show_date > '2026-12-12' ; 
UPDATE shows AS s SET s.ticket_price = s.ticket_price + 1 WHERE s.start_time > '19:00' and s.show_date > '2026-12-12' ; 
SELECT s.show_id, s.movie_id, s.show_date, s.start_time, s.ticket_price 
FROM shows as S
WHERE s.start_time > '19:00' and s.show_date > '2026-12-12' ; 

SELECT bs.booking_id, bs.show_id, bs.price_paid, s.ticket_price FROM booking_seats as bs
INNER JOIN shows as s on s.show_id = bs.show_id;

-- Approve all refunds that are "Pending Decision" and smaller than 10 EUR, and set today's date on them.
SELECT * FROM Refunds;
UPDATE refunds SET refund_status = 'Approved', refund_date = '2026-12-13' 
WHERE refund_amount < 10 AND refund_status = 'Pending Decision'; 
SELECT * FROM Refunds;


-- Delete all shows that have no bookings.
SELECT show_id, movie_id, screen_id, show_date
FROM shows
WHERE show_id NOT IN ( SELECT show_id FROM bookings);
DELETE FROM shows WHERE show_id NOT IN ( SELECT show_id FROM bookings );

-- Sorting and ordering
-- Show the full schedule sorted by date, then start time, with the movie name and screen name.
SELECT s.show_id, s.show_date, s.movie_id, m.movie_name, s.start_time, sc.screen_name
FROM shows as s
INNER JOIN movies  AS m  ON s.movie_id  = m.movie_id
INNER JOIN screens AS sc ON s.screen_id = sc.screen_id
ORDER BY s.show_date, s.start_time, m.movie_name ASC, sc.screen_name ASC;

-- Rank staff by role, then by salary within each role.
SELECT * FROM staff AS st ORDER BY st.role ASC, st.salary DESC;

-- Distinct
-- How many different movies has each customer watched?
SELECT c.customer_id, c.first_name, c.last_name, count(DISTINCT m.movie_id) as movies_watched 
FROM customers AS c
INNER JOIN bookings AS b ON c.customer_id = b.customer_id
INNER JOIN shows as s ON s.show_id = b.show_id
INNER JOIN movies as M on s.movie_id = m.movie_id
WHERE b.booking_status = 'Confirmed'
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Aggregation

-- What is the real net revenue: successful payments minus approved refunds?
SELECT (SELECT SUM(amount) FROM payments WHERE payment_status = 'Success') - (SELECT IFNULL(SUM(refund_amount), 0) FROM refunds WHERE refund_status='Approved') AS net_revenue;

-- What is the average booking value for Counter and for Online, and which channel is higher?
SELECT booking_channel, AVG(total_amount) AS average_booking_value FROM bookings 
WHERE booking_status = 'Confirmed'
GROUP BY booking_channel;


-- IF and CASE
-- Label each show Morning, Matinee, Evening or Late Night, then count how many tickets each time slot sold.
SELECT
CASE
  WHEN s.start_time < '12:00:00' THEN 'Morning'
  WHEN s.start_time < '16:00:00' THEN 'Matinee'
  WHEN s.start_time < '20:00:00' THEN 'Evening'
  ELSE 'Late Night'
END AS show_time, 
COUNT(bs.booking_seat_id) AS tickets_sold
FROM shows AS s
INNER JOIN bookings AS b ON b.show_id = s.show_id AND b.booking_status = 'Confirmed'
INNER JOIN booking_seats AS bs ON bs.booking_id = b.booking_id
GROUP BY show_time;

-- Label each refund "Full refund" or "Partial Refund" by comparing it with its payment amount.
SELECT r.refund_id, r.refund_amount, p.amount,
CASE
  WHEN r.refund_amount > p.amount  THEN 'INVALID: exceeds payment'
  WHEN r.refund_amount = p.amount  THEN 'Full refund'
  ELSE 'Partial Refund'
END AS refund_type
FROM refunds as r
INNER JOIN payments AS p ON p.payment_id = r.payment_id
WHERE r.refund_status = 'Approved';

-- Grouping
-- Which movies sold more than 2 tickets, with their revenue?
SELECT m.movie_id, m.movie_name, COUNT(bs.booking_seat_id) AS tickets_sold, SUM(bs.price_paid) AS revenue
FROM movies AS m
INNER JOIN shows AS s ON s.movie_id = m.movie_id
INNER JOIN booking_seats AS bs ON bs.show_id = s.show_id
INNER JOIN bookings AS b ON b.booking_id = bs.booking_id
WHERE b.booking_status = 'Confirmed'
GROUP BY m.movie_id, m.movie_name
HAVING COUNT(bs.booking_seat_id) > 2;

-- Which customers made more than one confirmed booking, and how much did each spend in total?
SELECT c.customer_id, c.first_name, c.last_name, COUNT(b.booking_id) AS confirmed_bookings, SUM(b.total_amount) AS total_spent
FROM customers AS c
INNER JOIN bookings AS b ON b.customer_id = c.customer_id
WHERE b.booking_status = 'Confirmed'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(b.booking_id) > 1;

-- Which payment method brings in the most money, counting only successful payments?
SELECT p.payment_method, SUM(p.amount) AS total_collected
FROM payments AS p
WHERE p.payment_status = 'Success'
GROUP BY p.payment_method
ORDER BY total_collected DESC;

-- Inner join
-- For every sold seat, show booking, customer, movie, screen, seat label and price paid.
SELECT bs.booking_id, c.first_name, m.movie_name, sc.screen_name, CONCAT(st.row_label, st.seat_number) AS seat_label, bs.price_paid
FROM booking_seats AS bs
INNER JOIN bookings AS b ON b.booking_id = bs.booking_id
INNER JOIN shows AS s ON s.show_id = b.show_id
LEFT JOIN customers as c ON c.customer_id = b.customer_id
INNER JOIN movies AS m ON m.movie_id = s.movie_id
INNER JOIN screens as sc on sc.screen_id = s.screen_id
INNER JOIN seats as st on st.seat_id = bs.seat_id;



-- Query 2: For every refund, show the customer, movie, amount paid and amount refunded.
SELECT r.refund_id, c.first_name, m.movie_name, p.amount, r.refund_amount
FROM refunds AS r
INNER JOIN payments as p ON p.payment_id = r.payment_id
INNER JOIN bookings as b ON b.booking_id = p.booking_id 
LEFT JOIN customers as c ON c.customer_id = b.customer_id
INNER JOIN shows as s on s.show_id = b.show_id
INNER JOIN movies as m on m.movie_id = s.movie_id;

-- Left and right join
-- List all movies with their number of shows and tickets sold, including movies with none.
SELECT m.movie_id, m.movie_name,
       COUNT(DISTINCT sh.show_id) AS number_of_shows,
       COUNT(bs.booking_seat_id) AS tickets_sold
FROM movies AS m
LEFT JOIN shows AS sh ON sh.movie_id = m.movie_id
LEFT JOIN booking_seats AS bs ON bs.show_id = sh.show_id
GROUP BY m.movie_id, m.movie_name
ORDER BY m.movie_id;

-- Q: How many confirmed bookings does each show have, including shows with none?
SELECT s.show_id, s.show_date, s.start_time, COUNT(b.booking_id) AS confirmed_bookings
FROM bookings AS b
RIGHT JOIN shows AS s ON s.show_id = b.show_id AND b.booking_status = 'Confirmed'
GROUP BY s.show_id, s.show_date, s.start_time
ORDER BY s.show_id;

-- Subqueries

-- Which customers have no bookings? 
SELECT c.customer_id, c.first_name, c.last_name
FROM customers AS c
WHERE c.customer_id NOT IN (
    SELECT b.customer_id
    FROM bookings AS b
    WHERE b.customer_id IS NOT NULL
);


-- Which movies earned more than the average movie revenue? 
WITH movie_revenue AS (
    SELECT m.movie_id, m.movie_name,
           COALESCE(SUM(CASE WHEN b.booking_status <> 'Cancelled' THEN bs.price_paid END), 0) AS revenue
    FROM movies AS m
    LEFT JOIN shows AS s           ON s.movie_id = m.movie_id
    LEFT JOIN booking_seats AS bs  ON bs.show_id = s.show_id
    LEFT JOIN bookings AS b        ON b.booking_id = bs.booking_id
    GROUP BY m.movie_id, m.movie_name
)
SELECT movie_name, revenue
FROM movie_revenue
WHERE revenue > (SELECT AVG(revenue) FROM movie_revenue);

-- Stored procedures
-- Book one seat for a show. If the show or seat is invalid, or the seat is taken, nothing is saved.
DELIMITER $$
CREATE PROCEDURE book_ticket(
    IN p_customer_id INT,
    IN p_staff_id INT,
    IN p_show_id INT,
    IN p_seat_id INT,
    IN p_channel VARCHAR(10),
    IN p_method VARCHAR(20)
)
BEGIN
    DECLARE v_show_count INT;
    DECLARE v_seat_match INT;
    DECLARE v_taken INT;
    DECLARE v_price DECIMAL(6,2);
    DECLARE v_booking_id INT;

    SELECT COUNT(*) INTO v_show_count
    FROM shows WHERE show_id = p_show_id;

    SELECT COUNT(*) INTO v_seat_match
    FROM shows AS sh
    INNER JOIN seats AS st ON st.screen_id = sh.screen_id
    WHERE sh.show_id = p_show_id AND st.seat_id = p_seat_id;

    SELECT COUNT(*) INTO v_taken
    FROM booking_seats
    WHERE show_id = p_show_id AND seat_id = p_seat_id;

    IF v_show_count = 0 THEN
        SELECT 'Show not found' AS message;
    ELSEIF v_seat_match = 0 THEN
        SELECT 'Seat does not belong to the screen of this show' AS message;
    ELSEIF v_taken > 0 THEN
        SELECT 'Seat is already taken for this show' AS message;
    ELSEIF (p_channel = 'Online' AND p_staff_id IS NOT NULL)
        OR (p_channel = 'Counter' AND p_staff_id IS NULL) THEN
        SELECT 'Channel and cashier do not match' AS message;
    ELSE
        SELECT ticket_price INTO v_price
        FROM shows WHERE show_id = p_show_id;

        INSERT INTO bookings (customer_id, staff_id, show_id, booking_channel, booking_status, total_amount)
        VALUES (p_customer_id, p_staff_id, p_show_id, p_channel, 'Confirmed', v_price);

        SET v_booking_id = LAST_INSERT_ID();

        INSERT INTO booking_seats (booking_id, show_id, seat_id, price_paid)
        VALUES (v_booking_id, p_show_id, p_seat_id, v_price);

        INSERT INTO payments (booking_id, amount, payment_method, payment_date, payment_status)
        VALUES (v_booking_id, v_price, p_method, NOW(), 'Success');

        SELECT 'Booking confirmed' AS message, v_booking_id AS booking_id, v_price AS amount;
    END IF;
END $$
DELIMITER ;

-- Cancel a booking by id: mark it cancelled, free the seats and refund the unrefunded balance. Handle "booking not found" and "already cancelled".
DELIMITER $$
CREATE PROCEDURE cancel_booking(IN p_booking_id INT)
BEGIN
    DECLARE v_exists INT;
    DECLARE v_cancelled INT;

    SELECT COUNT(*) INTO v_exists
    FROM bookings WHERE booking_id = p_booking_id;

    SELECT COUNT(*) INTO v_cancelled
    FROM bookings
    WHERE booking_id = p_booking_id AND booking_status = 'Cancelled';

    IF v_exists = 0 THEN
        SELECT 'Booking not found' AS message;
    ELSEIF v_cancelled > 0 THEN
        SELECT 'Booking is already cancelled' AS message;
    ELSE
        UPDATE bookings
        SET booking_status = 'Cancelled'
        WHERE booking_id = p_booking_id;

        DELETE FROM booking_seats
        WHERE booking_id = p_booking_id;

        INSERT INTO refunds (payment_id, refund_amount, refund_date, refund_reason, refund_status)
        SELECT p.payment_id,
               p.amount - (SELECT IFNULL(SUM(r.refund_amount), 0) FROM refunds AS r WHERE r.payment_id = p.payment_id),
               CURDATE(), 'Booking cancelled, unrefunded balance', 'Approved'
        FROM payments AS p
        WHERE p.booking_id = p_booking_id
          AND p.payment_status = 'Success'
          AND p.amount - (SELECT IFNULL(SUM(r.refund_amount), 0) FROM refunds AS r WHERE r.payment_id = p.payment_id) > 0;

        SELECT 'Booking cancelled and refunded' AS message, p_booking_id AS booking_id;
    END IF;
END $$
DELIMITER ;

-- Q: Can a refund be added without going over the amount paid?
DELIMITER $$
CREATE PROCEDURE add_refund(
    IN p_payment_id INT,
    IN p_amount DECIMAL(8,2),
    IN p_reason VARCHAR(100)
)
BEGIN
    DECLARE v_paid DECIMAL(8,2);
    DECLARE v_refunded DECIMAL(8,2);

    SELECT IFNULL(SUM(amount), 0) INTO v_paid
    FROM payments
    WHERE payment_id = p_payment_id AND payment_status = 'Success';

    SELECT IFNULL(SUM(refund_amount), 0) INTO v_refunded
    FROM refunds
    WHERE payment_id = p_payment_id;

    IF v_paid = 0 THEN
        SELECT 'Payment is missing or not successful' AS message;
    ELSEIF p_amount <= 0 THEN
        SELECT 'Refund amount must be positive' AS message;
    ELSEIF v_refunded + p_amount > v_paid THEN
        SELECT 'Refund would exceed the amount paid' AS message;
    ELSE
        INSERT INTO refunds (payment_id, refund_amount, refund_date, refund_reason, refund_status)
        VALUES (p_payment_id, p_amount, CURDATE(), p_reason, 'Approved');
        SELECT 'Refund added' AS message;
    END IF;
END $$
DELIMITER ;

-- Triggers
-- Q: How is every cancellation logged automatically?
CREATE TABLE booking_cancellation_log (
    log_id      INT AUTO_INCREMENT PRIMARY KEY,
    booking_id  INT NOT NULL,
    old_status  VARCHAR(15),
    new_status  VARCHAR(15),
    changed_at  DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$
CREATE TRIGGER trg_log_cancellation
AFTER UPDATE ON bookings
FOR EACH ROW
BEGIN
    IF NEW.booking_status = 'Cancelled' AND OLD.booking_status <> 'Cancelled' THEN
        INSERT INTO booking_cancellation_log (booking_id, old_status, new_status)
        VALUES (NEW.booking_id, OLD.booking_status, NEW.booking_status);
    END IF;
END $$
DELIMITER ;

-- Tests
CALL book_ticket(1, NULL, 3, 13, 'Online', 'Card'); 
CALL cancel_booking(1);
CALL add_refund(2, 100.00, 'Too large');
SELECT * FROM booking_cancellation_log;        

