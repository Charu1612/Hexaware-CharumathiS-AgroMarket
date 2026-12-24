
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017/?replicaSet=rs0";

const client = new MongoClient(uri);

async function main() {
    try {
        await client.connect();

        console.log("MongoDB Connected");

        const db = client.db("BankFundsTransfer");

        const accounts = db.collection("accounts");
        const transactions = db.collection("transactions");

        const session = client.startSession();

        try {
            await session.withTransaction(async () => {

                const fromAccount = 101;
                const toAccount = 102;
                const amount = 2000;

                // Find sender and receiver
                const sender = await accounts.findOne(
                    { _id: fromAccount },
                    { session }
                );

                const receiver = await accounts.findOne(
                    { _id: toAccount },
                    { session }
                );

                if (!sender || !receiver) {
                    throw new Error("Account not found");
                }

                // Validate status
                if (
                    sender.status !== "ACTIVE" ||
                    receiver.status !== "ACTIVE"
                ) {
                    throw new Error("Account is inactive");
                }

                // Check balance
                if (sender.balance < amount) {
                    throw new Error("Insufficient balance");
                }

                // Debit sender
                const debit = await accounts.updateOne(
                    {
                        _id: fromAccount,
                        status: "ACTIVE",
                        balance: { $gte: amount }
                    },
                    {
                        $inc: { balance: -amount }
                    },
                    { session }
                );

                if (debit.modifiedCount !== 1) {
                    throw new Error("Debit failed");
                }

                // Credit receiver
                const credit = await accounts.updateOne(
                    {
                        _id: toAccount,
                        status: "ACTIVE"
                    },
                    {
                        $inc: { balance: amount }
                    },
                    { session }
                );

                if (credit.modifiedCount !== 1) {
                    throw new Error("Credit failed");
                }

                // Insert transaction history
                await transactions.insertOne(
                    {
                        from_account: fromAccount,
                        to_account: toAccount,
                        amount: amount,
                        type: "TRANSFER",
                        date: new Date()
                    },
                    { session }
                );

            }, {
                readConcern: { level: "snapshot" },
                writeConcern: { w: "majority" },
                readPreference: "primary"
            });

            console.log("Transfer successful");
            console.log("Transaction committed");

        } catch (error) {
            console.log("Transaction failed:", error.message);
            console.log("All changes rolled back");
        } finally {
            await session.endSession();
        }

        // Display accounts
        console.log("\nFinal Account Balances:");

        const result = await accounts.find().toArray();

        console.table(result);

        // Display transaction history
        console.log("\nTransaction History:");

        const history = await transactions.find().toArray();

        console.table(history);

    } catch (error) {
        console.log("Error:", error.message);
    } finally {
        await client.close();
    }
}

main();
