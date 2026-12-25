const { MongoClient } = require("mongodb");

async function watchPriceChanges() {
    const client = new MongoClient(
        "mongodb://127.0.0.1:27017/?replicaSet=rs0"
    );

    try {
        await client.connect();

        const db = client.db("RetailDB");
        const products = db.collection("products");

        const changeStream = products.watch();

        console.log("Watching product price changes...");

        changeStream.on("change", (change) => {
            if (change.operationType === "update") {
                const updatedFields =
                    change.updateDescription.updatedFields;

                if (updatedFields.price !== undefined) {
                    console.log("Price changed!");
                    console.log("New price:", updatedFields.price);
                    console.log("Product ID:", change.documentKey._id);
                }
            }
        });

        changeStream.on("error", (error) => {
            console.error("Change Stream error:", error);
        });

    } catch (error) {
        console.error(error);
    }
}

watchPriceChanges();