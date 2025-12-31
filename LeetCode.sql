# ─────────────────────────────────────────────

# Solution 1
SELECT customer_id, COUNT(DISTINCT V.visit_id) AS count_no_trans
FROM Visits as V LEFT JOIN Transactions as T USING(visit_id)
WHERE T.transaction_id IS NULL
GROUP BY customer_id;

# ─────────────────────────────────────────────

# Solution 2
SELECT customer_id, COUNT(DISTINCT visit_id) AS count_no_trans
FROM Visits
WHERE visit_id NOT IN (
  SELECT visit_id FROM Transactions
)
GROUP BY customer_id;

# ─────────────────────────────────────────────