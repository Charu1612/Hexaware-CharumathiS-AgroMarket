USE airlinebookingdb;

SELECT * FROM Bookings;

WITH PassengerRanking AS
(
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

    FROM Bookings
)

SELECT *
FROM PassengerRanking;

WITH PassengerRanking AS
(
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

    FROM Bookings
)

SELECT
    passenger_name,
    flight_id,
    fare,
    fare_rank,
    dense_fare_rank,

    SUM(fare) OVER (
        PARTITION BY flight_id
        ORDER BY fare DESC, passenger_name
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_revenue

FROM PassengerRanking
ORDER BY flight_id, fare DESC, passenger_name;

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


SELECT * FROM Seats;

SELECT * FROM Bookings;

INSERT INTO Seats
(seat_id, flight_id, seat_number, seat_status)
VALUES
(6, 102, 'B3', 'Available'),
(7, 102, 'B4', 'Available'),
(8, 102, 'B5', 'Available'),
(9, 102, 'B6', 'Available');

INSERT INTO Bookings
(passenger_name, flight_id, seat_id, fare)
VALUES
('Arun', 101, 3, 7000.00),
('Priya', 101, 4, 5000.00),
('Rahul', 101, 5, 7000.00),
('Divya', 102, 6, 6000.00),
('Kiran', 102, 7, 8000.00),
('Meena', 102, 8, 6000.00);

