-- 1. Database schema validation

PRAGMA table_info(monthly_macro);


-- 2. Dataset coverage validation

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT month) AS unique_months,
    MIN(month) AS first_month,
    MAX(month) AS last_month
FROM monthly_macro;


-- 3. Duplicate month detection

SELECT
    month,
    COUNT(*) AS duplicate_count
FROM monthly_macro
GROUP BY month
HAVING COUNT(*) > 1;


-- 4. Missing value validation

SELECT
    COUNT(*) - COUNT(jisdor_idr_per_usd) AS missing_jisdor,
    COUNT(*) - COUNT(myr_per_usd) AS missing_myr,
    COUNT(*) - COUNT(sgd_per_usd) AS missing_sgd,
    COUNT(*) - COUNT(thb_per_usd) AS missing_thb,
    COUNT(*) - COUNT(php_per_usd) AS missing_php,
    COUNT(*) - COUNT(vnd_per_usd) AS missing_vnd,
    COUNT(*) - COUNT(broad_usd_index) AS missing_usd_index,
    COUNT(*) - COUNT(fed_funds_rate_pct) AS missing_fed_rate,
    COUNT(*) - COUNT(brent_usd_per_barrel) AS missing_brent,
    COUNT(*) - COUNT(bi_policy_rate_pct) AS missing_bi_rate,
    COUNT(*) - COUNT(inflation_yoy_pct) AS missing_inflation,
    COUNT(*) - COUNT(fx_reserves_usd_mn) AS missing_fx_reserves,
    COUNT(*) - COUNT(exports_fob_usd_mn) AS missing_exports,
    COUNT(*) - COUNT(imports_cif_usd_mn) AS missing_imports,
    COUNT(*) - COUNT(external_debt_usd_mn) AS missing_external_debt
FROM monthly_macro;


-- 5. Monthly rupiah exchange rate statistics

SELECT
    ROUND(MIN(jisdor_idr_per_usd), 2) AS minimum_rate,
    ROUND(MAX(jisdor_idr_per_usd), 2) AS maximum_rate,
    ROUND(AVG(jisdor_idr_per_usd), 2) AS average_rate,
    COUNT(jisdor_idr_per_usd) AS valid_observations
FROM monthly_macro;


-- 6. Latest valid monthly exchange rate

SELECT
    month,
    ROUND(jisdor_idr_per_usd, 2) AS exchange_rate
FROM monthly_macro
WHERE jisdor_idr_per_usd IS NOT NULL
ORDER BY month DESC
LIMIT 1;