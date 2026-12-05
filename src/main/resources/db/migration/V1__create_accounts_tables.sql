-- ==========================================
-- V1: Accounts and Wallet tables
-- ==========================================

-- 1. ACCOUNTS
CREATE TABLE dbo.Users (
    user_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(150) NOT NULL,
    email NVARCHAR(255) NULL,
    phone_number NVARCHAR(20) NOT NULL,
    password_hash NVARCHAR(255) NOT NULL,
    account_type NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Users_AccountType DEFAULT 'CUSTOMER',
    verification_status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Users_VerificationStatus DEFAULT 'BASIC',
    account_status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Users_AccountStatus DEFAULT 'ACTIVE',
    created_at DATETIME2 NOT NULL
        CONSTRAINT DF_Users_CreatedAt DEFAULT SYSUTCDATETIME(),
    updated_at DATETIME2 NOT NULL
        CONSTRAINT DF_Users_UpdatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT UQ_Users_Phone UNIQUE (phone_number),
    CONSTRAINT CK_Users_AccountType
        CHECK (account_type IN ('CUSTOMER', 'AGENT', 'ADMIN')),
    CONSTRAINT CK_Users_VerificationStatus
        CHECK (verification_status IN ('BASIC', 'VERIFIED')),
    CONSTRAINT CK_Users_AccountStatus
        CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'CLOSED'))
);

CREATE UNIQUE INDEX UX_Users_Email
ON dbo.Users(email)
WHERE email IS NOT NULL;

-- 2. WALLETS
CREATE TABLE dbo.Wallets (
    wallet_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    user_id BIGINT NOT NULL,
    -- Monetary values are stored in piasters (100 piasters = 1 EGP).
    balance_piasters BIGINT NOT NULL
        CONSTRAINT DF_Wallets_Balance DEFAULT 0,
    held_piasters BIGINT NOT NULL
        CONSTRAINT DF_Wallets_Held DEFAULT 0,
    currency CHAR(3) NOT NULL
        CONSTRAINT DF_Wallets_Currency DEFAULT 'EGP',
    created_at DATETIME2 NOT NULL
        CONSTRAINT DF_Wallets_CreatedAt DEFAULT SYSUTCDATETIME(),
    updated_at DATETIME2 NOT NULL
        CONSTRAINT DF_Wallets_UpdatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT UQ_Wallets_User UNIQUE (user_id),
    CONSTRAINT FK_Wallets_Users
        FOREIGN KEY (user_id) REFERENCES dbo.Users(user_id),
    CONSTRAINT CK_Wallets_Balance
        CHECK (balance_piasters >= 0),
    CONSTRAINT CK_Wallets_Held
        CHECK (held_piasters >= 0 AND held_piasters <= balance_piasters),
    CONSTRAINT CK_Wallets_Currency
        CHECK (currency = 'EGP')
);

-- 3. WALLET TRANSACTIONS
CREATE TABLE dbo.WalletTransactions (
    wallet_transaction_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    wallet_id BIGINT NOT NULL,
    transaction_type NVARCHAR(30) NOT NULL,
    amount_piasters BIGINT NOT NULL,
    balance_after_piasters BIGINT NOT NULL,
    held_after_piasters BIGINT NOT NULL,
    transaction_status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_WalletTransactions_Status DEFAULT 'COMPLETED',
    description NVARCHAR(500) NULL,
    created_at DATETIME2 NOT NULL
        CONSTRAINT DF_WalletTransactions_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_WalletTransactions_Wallets
        FOREIGN KEY (wallet_id) REFERENCES dbo.Wallets(wallet_id),
    CONSTRAINT CK_WalletTransactions_Type
        CHECK (transaction_type IN (
            'TOP_UP',
            'PAYMENT_HOLD',
            'PAYMENT_CAPTURE',
            'PAYMENT_RELEASE',
            'REFUND'
        )),
    CONSTRAINT CK_WalletTransactions_Amount
        CHECK (amount_piasters > 0),
    CONSTRAINT CK_WalletTransactions_Balance
        CHECK (balance_after_piasters >= 0),
    CONSTRAINT CK_WalletTransactions_Held
        CHECK (
            held_after_piasters >= 0
            AND held_after_piasters <= balance_after_piasters
        ),
    CONSTRAINT CK_WalletTransactions_Status
        CHECK (transaction_status IN ('COMPLETED', 'REVERSED'))
);

CREATE INDEX IX_WalletTransactions_Wallet_CreatedAt
ON dbo.WalletTransactions(wallet_id, created_at);
