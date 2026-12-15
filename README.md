# Zeustra Transformation and Record Linkage Task
An ELT pipeline Task with intensive Transformation work on U.S real estates for Zeustra Platform Using DBT For Modleing data that come from multiple data sources such as Dbusa (csv file) and Reonomy (api response), Then Loading the data in Postgresql. In Addition to performing Record Linkage using **Splink** (Probabilistic Record Linkage framework)

## Repository contents

- `models/dbusa/`: DBUSA company, address, property, stakeholder, and location models.
- `models/reonomy/`: Reonomy owner, tenant, property, stakeholder, and location models.
- `models/std_address/`: address-standardization staging models.
- `models/splink/`: candidate-link data models and FP/FN/TN review models.
- `notebooks/property_matching.ipynb`: Splink property-linkage workflow.
- `profiles.yml.example`: a credential-free dbt Postgres profile template.

## Data and credentials

Raw source data, match exports, API responses, and database credentials are not included. Supply the source tables locally before running the 

Download both sources from Google Drive:

[Dbusa and Reonomy source data](https://drive.google.com/drive/folders/1DnuTW68_zYti_UVlBj5IEI5U5JLxnTI6?usp=sharing)

- `dbusa_data.csv`: Dbusa property data (CSV file)
- `reonomy_data.csv`: Reonomy API responses (the JSON payload stored in csv) 

Place the downloaded files in a `data sources/` folder inside `Zeustra_dbt/` (this folder is git-ignored), then run the ingestion notebook.




models:

- `public.dbusa`: DBUSA source records expected by `models/sources.yml`.
- `public.reonomy`: Reonomy records with the `record` JSONB payload expected by the Reonomy models.
- `public.match_v1`: candidate-link tables used by the Splink review models when selected.

Copy `profiles.yml.example` to `~/.dbt/profiles.yml`, set the environment variables shown there, and run `dbt debug` from this directory. Then run the desired models, for example:

```sh
dbt run
```

The address models call PostgreSQL's `standardize_address` function. Install the required address-standardizer extensions in the database before running those models:

```sql
CREATE EXTENSION IF NOT EXISTS address_standardizer;
CREATE EXTENSION IF NOT EXISTS address_standardizer_data_us;
```

## Splink notebook

Install the packages in `requirements.txt`. Place private `dbusa_data.csv` and `reonomy_data.csv` input files in the notebook's working directory, then run the notebook from top to bottom. The notebook writes its match candidates and weight chart locally; do not commit those outputs or source data.

## Configuration

`dbt_project.yml` points to the profile named `Zeustra`. The example profile uses environment variables so credentials stay outside the repository.
