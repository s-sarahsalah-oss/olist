# Olist Analytics Engineering Project

## Setup notes
1. Used `head -n 1 data/<file>.csv` in Git Bash to get column names.
2. Created 3 schemas: `raw`, `staging`, `marts`.
3. Kept raw column names as-is and all columns as `TEXT`,
   so the import never fails on dirty values. Types are cast in staging.
4. Every raw table follows the same pattern (DROP IF EXISTS, then CREATE),
   so the script can be re-run safely.

## Data
Download the CSVs from Kaggle (Brazilian E-Commerce Public Dataset by Olist)
and place them in `data/` (not tracked by Git).