-- Find users who signed up in last 7 days
SELECT user_id, email 
FROM users 
WHERE signup_date >= CURRENT_DATE - INTERVAL 7 DAY;

-- Count AI training tasks completed per user
SELECT user_id, COUNT(task_id) as tasks_done
FROM completed_tasks
GROUP BY user_id
ORDER BY tasks_done DESC;
