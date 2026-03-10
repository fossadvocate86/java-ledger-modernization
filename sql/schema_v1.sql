CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE accounts (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(id),
    balance NUMERIC(19,4) NOT NULL DEFAULT 0,
    status TEXT,
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE transactions (
    id BIGSERIAL PRIMARY KEY,
    type TEXT,
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE ledger_entries (
    id BIGSERIAL PRIMARY KEY,
    transaction_id BIGINT REFERENCES transactions(id),
    account_id BIGINT REFERENCES accounts(id),
    amount NUMERIC(19,4),
    direction TEXT,
    created_at TIMESTAMP DEFAULT now()
);
