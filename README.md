# Belgian KBO Open Data Analysis

dbt + DuckDB project for loading and analyzing Belgian KBO (*Kruispuntbank van Ondernemingen* / Crossroads Bank for Enterprises) Open Data CSV exports.

## Project Structure

- `kbo/` — dbt project
  - `models/001_staging/` — Staging models and schema definitions for the KBO Open Data tables (`activity`, `address`, `branch`, `code`, `contact`, `denomination`, `enterprise`, `establishment`, `meta`)
  - `macros/read_kbo_csv.sql` — Shared macro for reading KBO CSV files from `kbo_files_root_path`
  - `profiles.yml.example` — Example local DuckDB profile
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

3. Extract the KBO Open Data CSV files (`activity.csv`, `address.csv`, `branch.csv`, `code.csv`, `contact.csv`, `denomination.csv`, `enterprise.csv`, `establishment.csv`, `meta.csv`) into the repository root, or point `KBO_FILES_ROOT_PATH` to the directory containing them.

## Usage

Run from the `kbo/` directory:

```bash
cd kbo
dbt run
dbt test
```

You can override the CSV directory or DuckDB database path via environment variables or dbt vars:

```bash
KBO_FILES_ROOT_PATH=/path/to/kbo/csvs dbt run
# or
dbt run --vars '{"kbo_files_root_path": "/path/to/kbo/csvs"}'
```
