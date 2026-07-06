namespace expense.tracker;

using {
    expense.tracker.common as common
} from './common';

/* ===========================
   Master Data
   =========================== */

entity Categories : common.BaseEntity {

    name            : String(50);

    description     : String(200);

    icon            : String(50);

    color           : String(20);

    isActive        : Boolean default true;
}

entity Accounts : common.BaseEntity {

    name            : String(100);

    accountType     : common.AccountType;

    openingBalance  : Decimal(15,2);

    currentBalance  : Decimal(15,2);

    isActive        : Boolean default true;
}

entity PaymentMethods : common.BaseEntity {

    name            : String(50);

    description     : String(200);

    isActive        : Boolean default true;
}

/* ===========================
   Configuration
   =========================== */

entity UserPreferences : common.BaseEntity {

    monthlyBudget           : Decimal(15,2);

    theme                   : common.Theme default 'LIGHT';

    defaultAccount          : Association to Accounts;

    defaultPaymentMethod    : Association to PaymentMethods;

    defaultCategory         : Association to Categories;
}

/* ===========================
   Budget
   =========================== */

entity Budgets : common.BaseEntity {

    month           : Integer;

    year            : Integer;

    amount          : Decimal(15,2);

    remarks         : String(200);
}

/* ===========================
   Transactions
   =========================== */

entity Expenses : common.BaseEntity {

    title               : String(100);

    expenseDate         : Date;

    amount              : Decimal(15,2);

    merchant            : String(100);

    notes               : LargeString;

    status              : common.ExpenseStatus default 'ACTIVE';

    category            : Association to Categories;

    account             : Association to Accounts;

    paymentMethod       : Association to PaymentMethods;

    attachments         : Composition of many Attachments
                            on attachments.expense = $self;
}

/* ===========================
   Attachments
   =========================== */

entity Attachments : common.BaseEntity {

    expense        : Association to Expenses;

    fileName       : String(255);

    mediaType      : String(100);

    fileUrl        : String(500);

    uploadedAt     : Timestamp;
}