-- Fictional practice schema: wallets(wallet_id,user_id,balance,currency)
-- transactions(transaction_id,sender_wallet_id,receiver_wallet_id,amount,status,created_at,reference_no)

SELECT wallet_id, user_id, balance, currency FROM wallets;

SELECT reference_no, COUNT(*) AS duplicate_count
FROM transactions
GROUP BY reference_no
HAVING COUNT(*) > 1;

SELECT transaction_id, amount, status, created_at, reference_no
FROM transactions
WHERE sender_wallet_id = 101 AND status = 'COMPLETED'
ORDER BY created_at DESC;

SELECT t.transaction_id, t.amount, t.status, w.user_id AS sender_user_id
FROM transactions t
JOIN wallets w ON t.sender_wallet_id = w.wallet_id
WHERE t.transaction_id = 1001;
