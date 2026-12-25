const { MongoClient } = require("mongodb");

async function watchWards() {
    const client = new MongoClient("mongodb://127.0.0.1:27017");

    try {
        await client.connect();

        const db = client.db("HospitalDB");
        const collection = db.collection("ward_alerts");

        const changeStream = collection.watch([
            {
                $match: {
                    operationType: "insert",
                    "fullDocument.alert_type": "critical"
                }
            }
        ]);

        console.log("Watching critical ward alerts...");

        for await (const change of changeStream) {
            const alert = change.fullDocument;

            console.log("CRITICAL WARD ALERT");
            console.log("Ward ID:", alert.ward_id);
            console.log("Time:", alert.alert_time);
        }
    } catch (error) {
        console.error(error);
    }
}

watchWards();