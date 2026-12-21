USE airlinebookingdb;

START TRANSACTION;

SELECT seat_status
FROM Seats
WHERE seat_id = 1
AND flight_id = 101
FOR UPDATE;

INSERT INTO Bookings
(passenger_name, flight_id, seat_id, fare)
VALUES
('Charu', 101, 1, 5000.00);

UPDATE Seats
SET seat_status = 'Booked'
WHERE seat_id = 1
AND flight_id = 101;

COMMIT;

ROLLBACK;

SELECT * FROM Seats;
SELECT * FROM Bookings;

INSERT INTO Bookings
(passenger_name, flight_id, seat_id, fare)
VALUES
('Rahul', 101, 1, 5000.00);

SELECT * FROM Seats;

SELECT * FROM Bookings;

