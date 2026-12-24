USE airlinebookingdb;

SELECT * FROM Bookings;

SELECT *
FROM Seats
WHERE seat_id NOT IN (
    SELECT seat_id FROM Bookings
);

INSERT INTO Bookings
(passenger_name, flight_id, seat_id, fare)
VALUES
('Arun', 101, 3, 7000.00),
('Priya', 101, 4, 5000.00),
('Rahul', 101, 5, 7000.00),
('Divya', 102, 6, 6000.00),
('Kiran', 102, 7, 8000.00),
('Meena', 102, 8, 6000.00);


SELECT
    passenger_name,
    flight_id,
    fare,
    RANK() OVER (
        PARTITION BY flight_id
        ORDER BY fare DESC
    ) AS fare_rank,
    DENSE_RANK() OVER (
        PARTITION BY flight_id
        ORDER BY fare DESC
    ) AS dense_fare_rank
FROM Bookings;


