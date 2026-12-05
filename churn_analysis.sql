-- Customer Churn & Support Ticket Root-Cause Analysis (AI + SQL)
-- Author: Pawan Kumar Pareek
-- LinkedIn: https://linkedin.com

-- 1. Issue Category vs. 30-Day User Churn Rate & Average Resolution SLA
SELECT 
    t.issue_category,
    COUNT(DISTINCT t.ticket_id) AS total_tickets,
    ROUND(AVG(t.resolution_hours), 1) AS avg_resolution_hours,
    COUNT(DISTINCT CASE WHEN s.subscription_status = 'Churned' THEN s.user_id END) AS churned_users,
    ROUND(
        COUNT(DISTINCT CASE WHEN s.subscription_status = 'Churned' THEN s.user_id END) * 100.0 / 
        COUNT(DISTINCT s.user_id), 2
    ) AS churn_rate_pct
FROM support_tickets t
JOIN user_subscriptions s ON t.user_id = s.user_id
GROUP BY t.issue_category
ORDER BY churn_rate_pct DESC;

-- 2. Repeat Ticket Frequency (1 Ticket vs. 2+ Tickets) Impact on Churn
WITH UserTicketCounts AS (
    SELECT 
        user_id,
        COUNT(ticket_id) AS ticket_count
    FROM support_tickets
    WHERE created_at >= CURRENT_DATE - INTERVAL '30 days'
    GROUP BY user_id
)
SELECT 
    CASE 
        WHEN u.ticket_count = 1 THEN 'Single Ticket (1)'
        ELSE 'Repeat Tickets (2+)'
    END AS ticket_frequency_bucket,
    COUNT(u.user_id) AS total_users,
    ROUND(
        SUM(CASE WHEN s.subscription_status = 'Churned' THEN 1 ELSE 0 END) * 100.0 / 
        COUNT(u.user_id), 2
    ) AS churn_rate_pct
FROM UserTicketCounts u
JOIN user_subscriptions s ON u.user_id = s.user_id
GROUP BY 1
ORDER BY churn_rate_pct DESC;

-- 3. Monthly Recurring Revenue (MRR) at Risk by High-Urgency Unresolved Issues
SELECT 
    t.issue_category,
    COUNT(DISTINCT s.user_id) AS affected_active_users,
    SUM(s.monthly_plan_value_inr) AS mrr_at_risk_inr
FROM support_tickets t
JOIN user_subscriptions s ON t.user_id = s.user_id
WHERE t.urgency_level = 'High'
  AND t.ticket_status != 'Resolved'
  AND s.subscription_status = 'Active'
GROUP BY t.issue_category
ORDER BY mrr_at_risk_inr DESC;
