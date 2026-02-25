SELECT * FROM accounts;


SELECT transfer_money(1,2,1000);
SELECT transfer_money(2,1,1000) ;
SELECT * FROM accounts;
SELECT * FROM transactions;

SELECT u.name, a.balance
FROM users u
JOIN accounts a ON u.user_id = a.user_id;

SELECT transfer_money(2,1,500) ;
SELECT *FROM users;

--transaction history of alice
SELECT *
FROM transactions
WHERE sender_account = 1 OR receiver_account = 1
ORDER BY txn_time DESC;

SELECT 
 t.txn_id, us.name AS sender_name, ur.name AS receiver_name,
 t.amount, t.txn_type, t.txn_time
 FROM transactions t
 JOIN accounts sa ON t.sender_account=sa.account_id
 JOIN users us ON sa.user_id=us.user_id
 JOIN accounts ra ON t.receiver_account=ra.account_id
 JOIN users ur ON ra.user_id=ur.user_id
 WHERE t.sender_account=1 OR t.receiver_account=1
 ORDER BY t.txn_time DESC ;