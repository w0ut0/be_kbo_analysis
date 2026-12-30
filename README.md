# Belgian KBO Open Data Analysis

dbt + DuckDB project for loading and analyzing Belgian KBO (*Kruispuntbank van Ondernemingen* / Crossroads Bank for Enterprises) Open Data CSV exports (either extracted CSVs or directly from the `.zip` archive via DuckDB's `zipfs` extension).

## Project Structure

- `kbo/` — dbt project
  - `models/001_staging/` — Staging models and schema definitions for the KBO Open Data tables (`activity`, `address`, `branch`, `code`, `contact`, `denomination`, `enterprise`, `establishment`, `meta`)
  - `macros/read_kbo_csv.sql` — Shared macro for reading KBO CSV files from a directory or `.zip` archive
  - `profiles.yml.example` — Example local DuckDB profile (configured with the `zipfs` community extension)
- `requirements.txt` — Python dependencies (`dbt-core`, `dbt-duckdb`)

## Setup

1. Create a virtual environment and install dependencies:
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   ```

2. Configure your dbt profile by copying the example file (either into `kbo/profiles.yml` or `~/.dbt/profiles.yml`):
   ```bash
   cp kbo/profiles.yml.example kbo/profiles.yml
   ```

3. Provide the KBO Open Data files either as:
   - The downloaded `.zip` archive directly (e.g., `KboOpenData_*_Full.zip`), or
   - Extracted CSV files (`activity.csv`, `address.csv`, `branch.csv`, `code.csv`, `contact.csv`, `denomination.csv`, `enterprise.csv`, `establishment.csv`, `meta.csv`) in the repository root.

## Usage

Run from the `kbo/` directory:

```bash
cd kbo

# Read directly from a KBO .zip archive (zip:// prefix is added automatically)
KBO_FILES_ROOT_PATH=../KboOpenData_0590_2026_12_30_Full.zip dbt run
KBO_FILES_ROOT_PATH=../KboOpenData_0590_2026_12_30_Full.zip dbt test

# Or read from extracted CSVs in the repository root (default: '..')
dbt run
dbt test
```

You can also override paths via dbt `--vars` or `KBO_DUCKDB_PATH`:

```bash
dbt run --vars '{"kbo_files_root_path": "/path/to/KboOpenData_Full.zip"}'
```
