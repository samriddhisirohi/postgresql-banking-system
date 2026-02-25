
--create function to perform transaction
CREATE OR REPLACE FUNCTION transfer_money(
sender int,
receiver int,
amt NUMERIC
)
RETURNS VOID AS $$
BEGIN

 -- Prevent self transfer
    IF sender = receiver THEN
        RAISE EXCEPTION 'Cannot transfer to same account';
    END IF;

UPDATE accounts
SET balance= balance-amt WHERE account_id= sender
AND balance>=amt;

IF NOT FOUND THEN
 RAISE EXCEPTION 'Insufficient balance';
END IF;

UPDATE accounts SET balance= balance+amt 
WHERE account_id= receiver;

INSERT INTO transactions (sender_account,receiver_account,amount,txn_type)
VALUES (sender,receiver,amt,'TRANSFER');

END;
$$ LANGUAGE plpgsql;