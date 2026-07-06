using {
    managed,
    cuid
} from '@sap/cds/common';

namespace expense.tracker.common;

/**
 * Base aspect for all entities.
 * Provides UUID key and audit fields.
 */
aspect BaseEntity : cuid, managed {}

/**
 * Supported account types.
 */
type AccountType : String enum {
    CASH        = 'CASH';
    BANK        = 'BANK';
    CREDIT_CARD = 'CREDIT_CARD';
    WALLET      = 'WALLET';
}

/**
 * Application theme.
 */
type Theme : String enum {
    LIGHT = 'LIGHT';
    DARK  = 'DARK';
}

/**
 * Transaction status.
 */
type ExpenseStatus : String enum {
    ACTIVE    = 'ACTIVE';
    CANCELLED = 'CANCELLED';
}