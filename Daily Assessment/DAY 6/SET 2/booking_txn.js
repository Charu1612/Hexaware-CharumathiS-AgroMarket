
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017/?replicaSet=rs0";

const client = new MongoClient(uri);

async function bookSeat() {
    const session = client.startSession();

    try {
        await client.connect();

        const db = client.db("AirlineBookingDB");

        const seats = db.collection("Seats");
        const bookings = db.collection("Bookings");

        session.startTransaction();

        const seat = await seats.findOne(
            {
                seat_id: 1,
                flight_id: 101,
                seat_status: "Available"
            },
            { session }
        );

        if (!seat) {
            throw new Error("Seat is already booked or unavailable");
        }

        const result = await seats.updateOne(
            {
                seat_id: 1,
                flight_id: 101,
                seat_status: "Available"
            },
            {
                $set: { seat_status: "Booked" }
            },
            { session }
        );

        if (result.modifiedCount !== 1) {
            throw new Error("Seat booking failed");
        }

        await bookings.insertOne(
            {
                passenger_name: "Charu",
                flight_id: 101,
                seat_id: 1,
                fare: 5000,
                booking_date: new Date()
            },
            { session }
        );

        await session.commitTransaction();

        console.log("Seat booked successfully!");

    } catch (error) {

        if (session.inTransaction()) {
            await session.abortTransaction();
        }

        console.log("Booking failed:", error.message);

    } finally {

        await session.endSession();
        await client.close();

    }
}

bookSeat();
