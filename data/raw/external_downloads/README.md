# External World Bank Dataset

Source: World Bank Real-Time Food Prices (RTFP), snapshot 17 November 2026.

Original archive: `WLD_RTFP_mkt_2026-11-17.zip`; CSV: `WLD_RTFP_mkt_2026-11-17.csv`.

Download: https://microdata.worldbank.org/index.php/catalog/4483/study-description

The global archive is intentionally excluded because of its size. The project extracts Nigeria, Benin, Niger, Cameroon and Chad for 2017–2024 using chunk-based Python processing.

## Reproduction

1. Obtain the original snapshot from the provider, if still available.
2. Place the ZIP in the local `01_Data/Raw/External_Datasets/WorldBank/` directory.
3. Configure the local project path and execute `D02_01_WorldBank_Food_Price_Data_Validation.ipynb` followed by `D03_01_Data_Cleaning_and_Integration.ipynb`.
4. Use the processed datasets in `data/processed/` for downstream analysis.

Source licensing and usage conditions apply. Later snapshots may produce revised results.
