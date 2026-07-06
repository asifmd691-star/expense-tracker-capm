const cds = require("@sap/cds");

module.exports = (srv) => {

    const {
        Expenses,
        Categories,
        Accounts,
        PaymentMethods
    } = srv.entities;

    /**
     * Before Create Expense
     */
    srv.before("CREATE", Expenses, async (req) => {

        const tx = cds.tx(req);
        const data = req.data;

        validateMandatoryFields(data, req);
        validateAmount(data.amount, req);
        validateExpenseDate(data.expenseDate, req);

        await validateCategory(tx, Categories, data.category_ID, req);
        await validateAccount(tx, Accounts, data.account_ID, req);
        await validatePaymentMethod(tx, PaymentMethods, data.paymentMethod_ID, req);

    });

    /**
     * Before Update Expense
     */
    srv.before("UPDATE", Expenses, async (req) => {

        const tx = cds.tx(req);
        const data = req.data;

        if (data.amount !== undefined) {
            validateAmount(data.amount, req);
        }

        if (data.expenseDate) {
            validateExpenseDate(data.expenseDate, req);
        }

        if (data.category_ID) {
            await   (tx, Categories, data.category_ID, req);
        }

        if (data.account_ID) {
            await validateAccount(tx, Accounts, data.account_ID, req);
        }

        if (data.paymentMethod_ID) {
            await validatePaymentMethod(tx, PaymentMethods, data.paymentMethod_ID, req);
        }

    });

};

/* ========================================================= */
/* Validation Methods                                        */
/* ========================================================= */

function validateMandatoryFields(data, req) {

    if (!data.title) {
        req.error(400, "Expense title is mandatory.");
    }

    if (!data.expenseDate) {
        req.error(400, "Expense date is mandatory.");
    }

    if (!data.amount) {
        req.error(400, "Expense amount is mandatory.");
    }

}

function validateAmount(amount, req) {

    if (amount <= 0) {
        req.error(400, "Expense amount must be greater than zero.");
    }

}

function validateExpenseDate(expenseDate, req) {

    const today = new Date();

    today.setHours(0, 0, 0, 0);

    const enteredDate = new Date(expenseDate);

    if (enteredDate > today) {
        req.error(400, "Expense date cannot be in the future.");
    }

}

async function validateCategory(tx, Categories, categoryId, req) {

    const category = await tx.run(
        SELECT.one.from(Categories).where({
            ID: categoryId
        })
    );

    if (!category) {
        req.error(404, "Category not found.");
    }

    if (!category.isActive) {
        req.error(400, "Selected category is inactive.");
    }

}

async function validateAccount(tx, Accounts,accountId, req) {

    const account = await tx.run(
        SELECT.one.from(Accounts).where({
            ID: accountId
        })
    );

    if (!account) {
        req.error(404, "Account not found.");
    }

    if (!account.isActive) {
        req.error(400, "Selected account is inactive.");
    }

}

async function validatePaymentMethod(tx, PaymentMethods, paymentMethodId, req) {

    const paymentMethod = await tx.run(
        SELECT.one.from(PaymentMethods).where({
            ID: paymentMethodId
        })
    );

    if (!paymentMethod) {
        req.error(404, "Payment method not found.");
    }

    if (!paymentMethod.isActive) {
        req.error(400, "Selected payment method is inactive.");
    }

}