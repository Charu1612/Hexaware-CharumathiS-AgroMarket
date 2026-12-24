USE airlinebookingdb;

UPDATE Seats
SET seat_status = 'Available'
WHERE seat_id = 2;

DELETE FROM Bookings
WHERE seat_id = 2;

SELECT * FROM Seats WHERE seat_id = 2;

SELECT CONNECTION_ID();

USE airlinebookingdb;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT *
FROM Seats
WHERE seat_id = 2
FOR UPDATE;

INSERT INTO Bookings
(passenger_name, flight_id, seat_id, fare)
VALUES
('Charu', 101, 2, 5000.00);

UPDATE Seats
SET seat_status = 'Booked'
WHERE seat_id = 2;

USE airlinebookingdb;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

UPDATE Seats
SET seat_status = 'Booked'
WHERE seat_id = 2
AND seat_status = 'Available';

COMMIT;

ROLLBACK;

SELECT * FROM Seats WHERE seat_id = 2;

SELECT * FROM Bookings WHERE seat_id = 2;

DELETE FROM Bookings
WHERE seat_id = 2;

UPDATE Seats
SET seat_status = 'Available'
WHERE seat_id = 2;

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;

START TRANSACTION;

SELECT *
FROM Seats
WHERE seat_id = 2
FOR UPDATE;

INSERT INTO Bookings
(passenger_name, flight_id, seat_id, fare)
VALUES
('Charu', 101, 2, 5000.00);

UPDATE Seats
SET seat_status = 'Booked'
WHERE seat_id = 2;

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;

START TRANSACTION;

UPDATE Seats
SET seat_status = 'Booked'
WHERE seat_id = 2
AND seat_status = 'Available';

COMMIT;

ROLLBACK;

SELECT * FROM Seats;

SELECT * FROM Bookings;


