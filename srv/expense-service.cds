using { expense.tracker as db } from '../db/schema';

@path:'/ExpenseService'
service ExpenseService {

    /*=============================
      Master Data
    =============================*/

  
    entity Categories
        as projection on db.Categories;


    entity Accounts
        as projection on db.Accounts;

    entity PaymentMethods
        as projection on db.PaymentMethods;

    /*=============================
      Configuration
    =============================*/

    entity UserPreferences
        as projection on db.UserPreferences;

    entity Budgets
        as projection on db.Budgets;

    /*=============================
      Transactions
    =============================*/

    entity Expenses
        as projection on db.Expenses;

    entity Attachments
        as projection on db.Attachments;

    /*=============================
      Dashboard
    =============================*/

    type DashboardSummary {

        todayExpense      : Decimal(15,2);

        monthExpense      : Decimal(15,2);

        monthlyBudget     : Decimal(15,2);

        remainingBudget   : Decimal(15,2);

        totalExpenses     : Integer;

    }

    function getDashboard()
        returns DashboardSummary;

}