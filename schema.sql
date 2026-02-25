
CREATE TABLE users(
user_id SERIAL PRIMARY KEY,
name VARCHAR(255) NOT NULL,
email VARCHAR(255) UNIQUE NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE accounts(
account_id SERIAL PRIMARY KEY,
user_id INT UNIQUE,
balance NUMERIC(12,2) DEFAULT 0 CHECK(balance>=0),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

CONSTRAINT fk_users
FOREIGN KEY (user_id)
REFERENCES users(user_id)
ON DELETE CASCADE
);

CREATE TABLE transactions (
    txn_id SERIAL PRIMARY KEY,
    sender_account INT NOT NULL,
    receiver_account INT NOT NULL,
    amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    txn_type VARCHAR(20) NOT NULL,
    txn_status VARCHAR(20) DEFAULT 'SUCCESS',
    txn_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (sender_account) REFERENCES accounts(account_id),
    FOREIGN KEY (receiver_account) REFERENCES accounts(account_id),

    CHECK (sender_account <> receiver_account) -- <>means not equal to
);