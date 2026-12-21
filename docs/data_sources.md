# Data Sources

All datasets used in this project originate from secondary sources published by official statistical agencies, central banks, and international institutions.

## Primary Data Inventory

| Data ID | Dataset | Institution | Original Frequency | Source |
|---|---|---|---|---|
| D01 | JISDOR | Bank Indonesia | Daily | [BI](https://www.bi.go.id/id/statistik/informasi-kurs/jisdor/Default.aspx) |
| D02 | Malaysian Ringgit Exchange Rate | BIS | Daily | [BIS](https://data.bis.org/topics/XRU) |
| D03 | Singapore Dollar Exchange Rate | BIS | Daily | [BIS](https://data.bis.org/topics/XRU) |
| D04 | Thai Baht Exchange Rate | BIS | Daily | [BIS](https://data.bis.org/topics/XRU) |
| D05 | Philippine Peso Exchange Rate | BIS | Daily | [BIS](https://data.bis.org/topics/XRU) |
| D06 | Vietnamese Dong Exchange Rate | BIS | Monthly | [BIS](https://data.bis.org/topics/XRU) |
| D07 | Nominal Broad US Dollar Index (DTWEXBGS) | Federal Reserve | Daily | [FRED](https://fred.stlouisfed.org/series/DTWEXBGS) |
| D08 | Federal Funds Effective Rate (DFF) | Federal Reserve | Daily | [FRED](https://fred.stlouisfed.org/series/DFF) |
| D09 | Brent Crude Oil Prices (DCOILBRENTEU) | US EIA | Daily | [FRED](https://fred.stlouisfed.org/series/DCOILBRENTEU) |
| D10 | Central Bank Policy Rates: Indonesia | BIS | Monthly | [BIS](https://data.bis.org/topics/CBPOL/BIS%2CWS_CBPOL%2C1.0/M.ID) |
| D11 | Indonesia Inflation Data | Bank Indonesia | Monthly | [BI](https://www.bi.go.id/id/statistik/indikator/data-inflasi.aspx) |
| D12 | Foreign Exchange Reserve Position | Bank Indonesia (SEKI) | Monthly | [BI](https://www.bi.go.id/id/statistik/ekonomi-keuangan/seki/default.aspx) |
| D13 | Merchandise Export Values | Statistics Indonesia | Monthly | [BPS](https://www.bps.go.id/id/statistics-table/2/MTc1MyMy/nilai-ekspor-migasnonmigas.html) |
| D14 | Merchandise Import Values | Statistics Indonesia | Monthly | [BPS](https://www.bps.go.id/id/statistics-table/2/MTc1NCMy/value-of-import-oil-gas---non-oil-gas.html) |
| D15 | External Debt Statistics of Indonesia | Bank Indonesia | Monthly | See publication vintages below |

## External Debt Publication Vintages

Historical external debt data are compiled from multiple publication vintages.

- [External Debt Statistics — January 2014](https://www.bi.go.id/en/statistik/ekonomi-keuangan/sulni/Documents/EDS%20January%202014.pdf)
- [External Debt Statistics — March 2015](https://www.bi.go.id/en/statistik/ekonomi-keuangan/sulni/Documents/SULNI%20MARET%202015.pdf)
- [External Debt Statistics — December 2026](https://www.bi.go.id/id/statistik/ekonomi-keuangan/sulni/Pages/SULNI-Desember-2026.aspx)

Differences across publication vintages may reflect statistical revisions, methodological changes, or reporting updates.

## Local Data Organization

The following directories are used during local project execution:

- `data/raw/`: Original source files.
- `data/processed/extracted/`: Extracted datasets.
- `data/processed/cleaned/`: Cleaned and standardized datasets.
- `data/processed/dashboard_data/`: Datasets prepared for Power BI.
- `data/processed/master_monthly.csv`: Integrated monthly master dataset.

## Data Availability

Original and processed datasets are retained locally and are not redistributed through this GitHub repository.

Users seeking to reproduce the analysis should obtain the relevant datasets from the original providers and review their applicable terms of use.

The extraction, cleaning, integration, and validation procedures are documented in the analytical notebooks.

## Supporting References

Additional methodological and contextual references are provided in the [Financial Analysis Report](../reports/Rupiah%20Depreciation%20Analysis.pdf).