-- Q2 (Project #2): Mismatch Breakdown by True vs. Predicted Severity
SELECT
    true_severity,
    keyword_rule_prediction,
    COUNT(*) AS mismatch_cases,
    SUM(sla_breached) AS breached_cases,
    ROUND(100.0 * SUM(sla_breached) / COUNT(*), 1) AS breach_rate_pct,
    ROUND(SUM(rework_cost_usd), 2) AS total_rework_usd
FROM ops_complaint_triage
WHERE true_severity != keyword_rule_prediction
GROUP BY true_severity, keyword_rule_prediction
ORDER BY total_rework_usd DESC;

-- Q3 (Project #2): Rework Cost, SLA Breach Rate & Mismatch Rate by Device
SELECT
    device_name,
    COUNT(*) AS total_cases,
    SUM(CASE WHEN true_severity != keyword_rule_prediction THEN 1 ELSE 0 END) AS mismatch_cases,
    ROUND(100.0 * SUM(CASE WHEN true_severity != keyword_rule_prediction THEN 1 ELSE 0 END) / COUNT(*), 1) AS mismatch_pct,
    ROUND(100.0 * SUM(sla_breached) / COUNT(*), 1) AS breach_rate_pct,
    ROUND(SUM(rework_cost_usd), 2) AS total_rework_usd
FROM ops_complaint_triage
GROUP BY device_name
ORDER BY total_rework_usd DESC;