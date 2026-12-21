
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017";

async function updateStock() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        console.log("MongoDB connected successfully");

        const db = client.db("RetailInventoryDB");
        const products = db.collection("Products");

        // Create sample product if it does not exist
        await products.updateOne(
            { _id: 101 },
            {
                $setOnInsert: {
                    productName: "Laptop",
                    stock: 20
                }
            },
            { upsert: true }
        );

        // Reserve 5 laptops
        const result = await products.updateOne(
            {
                _id: 101,
                stock: { $gte: 5 }
            },
            {
                $inc: { stock: -5 }
            }
        );

        if (result.modifiedCount === 1) {
            console.log("Stock reserved successfully");
        } else {
            console.log("Insufficient stock");
        }

        // Display updated stock
        const product = await products.findOne({ _id: 101 });

        console.log("Product:", product.productName);
        console.log("Available stock:", product.stock);

    } catch (error) {
        console.log("Error:", error.message);
    } finally {
        await client.close();
    }
}

updateStock();
