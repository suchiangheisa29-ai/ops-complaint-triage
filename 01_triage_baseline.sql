-- Q1 (Project #2): Severity Breakdown, Keyword Rule Match, SLA Breaches & Rework Cost
SELECT
    true_severity,
    COUNT(*) AS total_cases,
    SUM(CASE WHEN true_severity = keyword_rule_prediction THEN 1 ELSE 0 END) AS rule_matches,
    ROUND(100.0 * SUM(CASE WHEN true_severity = keyword_rule_prediction THEN 1 ELSE 0 END) / COUNT(*), 1) AS rule_match_pct,
    SUM(sla_breached) AS sla_breaches,
    ROUND(100.0 * SUM(sla_breached) / COUNT(*), 1) AS breach_rate_pct,
    ROUND(AVG(resolution_hours), 1) AS avg_resolution_hrs,
    ROUND(SUM(rework_cost_usd), 2) AS total_rework_usd
FROM ops_complaint_triage
GROUP BY true_severity
ORDER BY total_rework_usd DESC;