const { MongoClient } = require("mongodb");

async function watchAlerts() {
    const client = new MongoClient("mongodb://127.0.0.1:27017");

    try {
        await client.connect();

        const db = client.db("BankDB");
        const collection = db.collection("fraud_alerts");

        const changeStream = collection.watch([
            {
                $match: {
                    operationType: "insert"
                }
            }
        ]);

        console.log("Watching fraud_alerts collection...");

        for await (const change of changeStream) {
            console.log("New Fraud Alert:");
            console.log(change.fullDocument);
        }
    } catch (error) {
        console.error(error);
    }
}

watchAlerts();
