# Indonesian Rupiah Depreciation Analysis

**Economic Trends and Financial Impact | 2013–2026**

An independent financial analysis project examining the historical depreciation of the Indonesian rupiah, its relative performance against regional currencies, its association with macroeconomic indicators, and its financial implications for international trade and external debt exposure.

## Project Deliverables

- [Financial Analysis Report (PDF)](reports/Rupiah%20Depreciation%20Analysis.pdf)
- [Power BI Dashboard (PDF)](dashboard/rupiah_depreciation_dashboard.pdf)
- [Data Analysis Notebooks](notebooks/)
- [Analytical Visualizations](reports/figures/)
- [Data Dictionary](docs/data_dictionary.md)
- [Data Sources](docs/data_sources.md)

## Research Objectives

1. Evaluate the historical performance of the Indonesian rupiah against the US dollar.
2. Benchmark the rupiah against five other ASEAN currencies.
3. Examine the relationship between rupiah movements and selected global and domestic economic indicators.
4. Assess the financial implications of exchange rate depreciation for international trade.
5. Evaluate the rupiah-equivalent sensitivity of USD-denominated external debt.

## Key Findings

| Indicator | Result |
|---|---:|
| Initial monthly JISDOR (June 2013) | IDR 9,881.53 |
| Latest monthly JISDOR (November 2026) | IDR 18,221.33 |
| IDR/USD exchange rate increase | 84.40% |
| Rupiah value change against USD | -45.77% |
| Broad USD Index correlation | +0.4878 |
| Foreign exchange reserves correlation | -0.2881 |
| Trade surplus change (Jan–Oct 2026, YoY) | -65.87% |
| Additional rupiah-equivalent debt valuation under a 5% IDR/USD increase | IDR 246.72 trillion |

### Historical Rupiah Performance

![Historical Rupiah Performance](reports/figures/01_rupiah_exchange_rate_trend.png)

The monthly average JISDOR increased by 84.40% between June 2013 and November 2026, corresponding to a 45.77% decline in the rupiah's value against the US dollar.

### ASEAN Currency Comparison

![ASEAN Currency Comparison](reports/figures/02_asean_currency_benchmark.png)

Between June 2013 and August 2026, the Indonesian rupiah recorded the largest depreciation among the six ASEAN currencies examined.

### Global Economic Factors

![Global Economic Factors](reports/figures/03_global_economic_factors.png)

Changes in the broad US Dollar Index exhibited the strongest observed correlation (r = 0.4878) with monthly rupiah movements among the selected global indicators.

### Domestic Economic Factors

![Domestic Economic Factors](reports/figures/04_domestic_economic_factors.png)

Changes in foreign exchange reserves recorded the strongest absolute correlation (r = -0.2881) among the selected domestic indicators.

These correlations represent observed statistical associations and do not establish causality.

### Financial Implications

![Financial Impact Analysis](reports/figures/05_financial_impact_analysis.png)

Indonesia's merchandise trade surplus declined from USD 35.92 billion in January–October 2025 to USD 12.26 billion during the corresponding period in 2026.

A hypothetical 5% increase in the IDR/USD exchange rate would increase the rupiah equivalent of USD-denominated external debt by approximately IDR 246.72 trillion, assuming a constant USD debt balance.

## Power BI Dashboard

The dashboard consists of three analytical pages designed to communicate the project's economic and financial findings.

| Dashboard Page | Analytical Focus |
|---|---|
| IDR & ASEAN-6 | Historical exchange rate movements and regional currency benchmarking |
| Economic Factors | Correlation between rupiah movements and global and domestic economic indicators |
| Financial Impact | International trade, exchange rate translation effects, and external debt sensitivity |

[View the Full Power BI Dashboard (PDF)](dashboard/rupiah_depreciation_dashboard.pdf)

The dashboard is published as a static PDF. The original Power BI project file is retained locally.

## Data Overview

| Attribute | Description |
|---|---|
| Observation period | January 2013 – November 2026 |
| Data frequency | Monthly |
| Master dataset | 167 monthly observations |
| Economic indicators | 15 |
| Currency coverage | IDR, MYR, SGD, THB, PHP, VND |
| Data type | Secondary macroeconomic and financial data |
| Primary analytical approach | Descriptive and exploratory analysis |

Individual indicators may have different coverage periods due to data availability.

## Data Sources

- Bank Indonesia (BI)
- Bank for International Settlements (BIS)
- Federal Reserve Economic Data (FRED)
- Statistics Indonesia (BPS)
- US Energy Information Administration (EIA)

Detailed references are provided in the financial analysis report.

## Analytical Workflow

1. Data collection and source verification.
2. Data extraction from CSV, Excel, and PDF files.
3. Data cleaning and standardization.
4. Monthly data aggregation and integration.
5. SQLite database validation.
6. Exploratory data analysis and correlation analysis.
7. Financial impact and sensitivity analysis.
8. Power BI dashboard development.
9. Financial reporting and documentation.

## Tools and Technologies

| Tool | Application |
|---|---|
| Python | Data processing and financial analysis |
| Pandas | Data cleaning, transformation, and integration |
| Matplotlib | Statistical and financial visualization |
| SQLite | Database storage and validation |
| SQL | Data quality and integrity checks |
| Microsoft Power BI | Dashboard development |
| Microsoft Excel | Data auditing and preliminary inspection |
| Jupyter Notebook | Analytical workflow documentation |
| Git and GitHub | Version control and project documentation |

## Analytical Limitations

- Correlation does not establish causality.
- Data coverage and publication periods differ across indicators.
- Historical external debt figures originate from different publication vintages.
- Exchange rate translation effects do not represent realized profits, losses, or debt payments.
- Debt sensitivity analysis represents hypothetical scenarios rather than forecasts.

## Data Availability and Reproducibility

Raw datasets, processed datasets, the local SQLite database, and the Power BI project file are not included in this repository.

The analytical notebooks and published outputs are provided for methodological transparency. Reproducing the analysis requires obtaining the relevant source datasets and preparing them according to the notebook workflow.

## Reproducing the Analysis

### Prerequisites

- Python
- Git
- Visual Studio Code with Python and Jupyter extensions
- DB Browser for SQLite (optional)
- Access to the original source datasets
- Python 3.14.7 (original development environment)

### Environment Setup

Clone the repository:

```powershell
git clone https://github.com/fahrizaazka/rupiah-depreciation-analysis.git

cd rupiah-depreciation-analysis
```

Create a Python virtual environment and install the required dependencies:

```powershell
python -m venv .venv

.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### Data Preparation

Create the required local data directories:

```powershell
New-Item -ItemType Directory -Force -Path data/raw,data/processed
```

Obtain the original datasets from the institutions listed in the [Data Sources](docs/data_sources.md) documentation.

Place the source files in `data/raw/` using the filenames and file structures expected by the extraction notebook.

### Notebook Execution Order

Open the project directory in Visual Studio Code, select the Python interpreter from `.venv`, and execute the following notebooks sequentially.

| Order | Notebook | Purpose |
|---|---|---|
| 1 | `01_data_extraction.ipynb` | Extract source datasets |
| 2 | `02_data_cleaning.ipynb` | Clean and standardize extracted data |
| 3 | `03_data_integration.ipynb` | Construct the monthly master dataset |
| 4 | `04_database_validation.ipynb` | Validate the integrated SQLite database |
| 5 | `05_exploratory_data_analysis.ipynb` | Generate analytical findings and visualizations |

### SQL Validation

After generating the local SQLite database, use the queries provided in [validation_queries.sql](sql/validation_queries.sql) to inspect the dataset structure, temporal coverage, duplicate records, missing observations, and exchange rate statistics.

### Reproducibility Notes

The analytical workflow requires locally obtained source datasets. Results may differ when newer data releases or revised historical observations are used.

The Python notebooks support reproduction of the data processing and analytical outputs when compatible dependencies and source files are available. The Power BI dashboard is provided as a static PDF rather than an editable project file.

## Author

**Azka Fahriza Wibowo**

Accounting Student 

Financial Analysis & Data Analytics

Independent Portfolio Project

December 2026