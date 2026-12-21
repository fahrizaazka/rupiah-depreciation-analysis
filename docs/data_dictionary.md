# Data Dictionary

## Master Dataset

- Dataset: `master_monthly.csv`
- Logical unique identifier: `month`
- Period: January 2013 – November 2026
- Observations: 167
- Columns: 16 (one time identifier and 15 economic indicators)
- Primary key: `month`
- Duplicate months: 0

## Variable Definitions

| Data ID | Column Name | Description | Unit |
|---|---|---|---|
| — | month | Monthly observation period | YYYY-MM |
| D01 | jisdor_idr_per_usd | Jakarta Interbank Spot Dollar Rate | IDR per USD |
| D02 | myr_per_usd | Malaysian ringgit exchange rate | MYR per USD |
| D03 | sgd_per_usd | Singapore dollar exchange rate | SGD per USD |
| D04 | thb_per_usd | Thai baht exchange rate | THB per USD |
| D05 | php_per_usd | Philippine peso exchange rate | PHP per USD |
| D06 | vnd_per_usd | Vietnamese dong exchange rate | VND per USD |
| D07 | broad_usd_index | Nominal Broad US Dollar Index | Index |
| D08 | fed_funds_rate_pct | Federal Funds Effective Rate | Percent |
| D09 | brent_usd_per_barrel | Brent crude oil price | USD per barrel |
| D10 | bi_policy_rate_pct | Bank Indonesia policy rate | Percent |
| D11 | inflation_yoy_pct | Annual consumer price inflation | Percent (YoY) |
| D12 | fx_reserves_usd_mn | Indonesia's foreign exchange reserves | USD million |
| D13 | exports_fob_usd_mn | Merchandise exports, free on board | USD million |
| D14 | imports_cif_usd_mn | Merchandise imports, cost, insurance and freight | USD million |
| D15 | external_debt_usd_mn | Indonesia's total external debt | USD million |

## Data Completeness

| Data ID | Valid Observations | Missing Observations |
|---|---:|---:|
| D01 | 162 | 5 |
| D02 | 167 | 0 |
| D03 | 167 | 0 |
| D04 | 167 | 0 |
| D05 | 167 | 0 |
| D06 | 163 | 4 |
| D07 | 167 | 0 |
| D08 | 167 | 0 |
| D09 | 167 | 0 |
| D10 | 167 | 0 |
| D11 | 167 | 0 |
| D12 | 167 | 0 |
| D13 | 166 | 1 |
| D14 | 166 | 1 |
| D15 | 166 | 1 |

## Data Processing Conventions

- All indicators are aligned to a common monthly observation period.
- Daily observations are converted into monthly indicators through the data integration workflow.
- Exchange rates are expressed as units of local currency per US dollar.
- Interest rates and inflation are expressed in percentage units.
- Trade, foreign exchange reserves, and external debt values are expressed in USD millions.
- Missing observations are represented as null values in the master dataset.
- Indicator-specific availability determines the observation period used in each analysis.

## Derived Analytical Indicators

| Indicator | Calculation |
|---|---|
| Exchange Rate Change (%) | (Current Rate / Previous Rate - 1) × 100 |
| Currency Value Change (%) | (Initial Rate / Final Rate - 1) × 100 |
| Normalized Exchange Rate Index | (Current Rate / Base Period Rate) × 100 |
| Policy Rate Change (pp) | Current Rate - Previous Rate |
| Trade Balance (USD million) | Exports - Imports |
| Trade Value (IDR trillion) | USD Million × IDR/USD Rate / 1,000,000 |
| Additional Debt Equivalent (IDR trillion) | USD-Denominated Debt (USD million) × Reference Exchange Rate × Scenario Rate / 1,000,000 |

## Notes

Dataset coverage differs across indicators. Consult the extraction, cleaning, and integration notebooks for source-specific processing rules and transformations.