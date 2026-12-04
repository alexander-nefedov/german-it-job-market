from pathlib import Path
import pandas as pd


PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_ROOT / "data" / "raw"
PROCESSED_DIR = PROJECT_ROOT / "data" / "processed"


def extract_data(file_path, sheet_name):

    df = pd.read_excel(
        file_path,
        sheet_name=sheet_name,
        header=None
    )

    return df

def transform_data(df):

    df = df.iloc[15:].copy()

    df = df[[0, 1, 2, 6, 10, 14]]

    df.columns = [
        "occupation_code",
        "occupation_name",
        "unemployed",
        "job_seekers",
        "vacancies",
        "vacancies_inflow_12m"
    ]

    df["occupation_code"] = (
        df["occupation_code"]
        .astype("string")
        .str.strip()
    )

    df = df[
        df["occupation_code"].str.fullmatch(
            r"43\d{0,3}", na=False
        )
    ].copy()

    numeric_columns = [
        "unemployed",
        "job_seekers",
        "vacancies",
        "vacancies_inflow_12m"
    ]

    for col in numeric_columns:

        df[col] = df[col].astype("string").str.strip()

        df[f"{col}_status"] = "reported"

        df.loc[df[col].eq("-"), f"{col}_status"] = "zero"

        df.loc[df[col].eq("*"), f"{col}_status"] = "suppressed"

        df.loc[df[col].isna(), f"{col}_status"] = "missing"

        df[col] = (
            pd.to_numeric(
                df[col].replace({"-": "0", "*": pd.NA}),
                errors="raise"
            )
            .astype("Int64")
        )

    df["occupation_level"] = (
        df["occupation_code"].str.len()
    )

    df["parent_code"] = (
        df["occupation_code"].str[:-1]
    )

    df.loc[
        df["occupation_level"] == 2,
        "parent_code"
    ] = pd.NA

    df = df.reset_index(drop=True)

    return df

def validate_data(df):

    if df.empty:
        raise ValueError("DataFrame is empty")

    if df["occupation_code"].isna().any():
        raise ValueError("Missing occupation codes")

    if df["occupation_code"].duplicated().any():
        raise ValueError("Duplicate occupation codes")

    if not df["occupation_code"].str.fullmatch(
        r"43\d{0,3}"
    ).all():
        raise ValueError("Invalid occupation codes")

    if "43" not in df["occupation_code"].values:
        raise ValueError("Missing root occupation code")

    missing_parents = df[
        df["parent_code"].notna()
        & ~df["parent_code"].isin(df["occupation_code"])
    ]

    if not missing_parents.empty:
        raise ValueError("Missing parent codes")

    numeric_columns = [
        "unemployed",
        "job_seekers",
        "vacancies",
        "vacancies_inflow_12m"
    ]

    if (df[numeric_columns] < 0).any().any():
        raise ValueError("Negative numeric values")

    allowed_statuses = [
        "reported",
        "zero",
        "suppressed",
        "missing"
    ]

    for col in numeric_columns:

        status = df[f"{col}_status"]

        if not status.isin(allowed_statuses).all():
            raise ValueError(f"{col}: Invalid status")

        if df.loc[status == "reported", col].isna().any():
            raise ValueError(f"{col}: Missing reported value")

        if not df.loc[status == "zero", col].eq(0).fillna(False).all():
            raise ValueError(f"{col}: Invalid zero value")

        if df.loc[status == "suppressed", col].notna().any():
            raise ValueError(f"{col}: Invalid suppressed value")

        if df.loc[status == "missing", col].notna().any():
            raise ValueError(f"{col}: Invalid missing value")
    
    print("Data validation: PASSED")

def add_metadata(df, df_raw, file_path):

    df = df.copy()

    report_date = pd.to_datetime(df_raw.iloc[6, 0])
    region = str(df_raw.iloc[5, 0]).strip()

    df["report_date"] = report_date
    df["year"] = report_date.year
    df["month"] = report_date.month
    df["region"] = region
    df["source_file"] = file_path.name

    return df

def process_all_files():

    files = sorted(RAW_DIR.glob("*.xlsx"))
    sheets = ["2.1", "2.14"]

    all_data = []

    for file in files:

        for sheet in sheets:

            print(f"\nProcessing: {file.name}")
            print(f"Sheet: {sheet}")

            df_raw = extract_data(file, sheet)
            df_clean = transform_data(df_raw)

            validate_data(df_clean)

            df_clean = add_metadata(df_clean, df_raw, file)

            all_data.append(df_clean)

            print(f"Clean shape: {df_clean.shape}")

    return all_data

# if __name__ == "__main__":

#     file = RAW_DIR / "berufe-heft-kldb2010-dwol-0-202212-xlsx.xlsx"

#     df_raw = extract_data(file, "2.14")

#     df_clean = transform_data(df_raw)

#     validate_data(df_clean)

#     df_clean = add_metadata(df_clean, df_raw, file)

#     print(f"Source file: {file.name}")
#     print(f"Raw shape: {df_raw.shape}")
#     print(f"Clean shape: {df_clean.shape}")

#     print("\nClean data:")
#     print(df_clean.head(10).to_string(index=False))

#     print("\nMissing values:")
#     print(df_clean.isna().sum())

#     print("\nVacancies status:")
#     print(df_clean["vacancies_status"].value_counts())

#     print("\nVacancies inflow status:")
#     print(df_clean["vacancies_inflow_12m_status"].value_counts())

#     print("\nRows with special vacancies values:")

#     print(
#         df_clean.loc[
#             df_clean["vacancies_status"] != "reported",
#             [
#                 "occupation_code",
#                 "occupation_name",
#                 "vacancies",
#                 "vacancies_status"
#             ]
#         ].to_string(index=False)
#     )

#     print("\nMetadata:")

# print(
#     df_clean[
#         [
#             "report_date",
#             "year",
#             "month",
#             "region",
#             "source_file"
#         ]
#     ].drop_duplicates().to_string(index=False)
# )

if __name__ == "__main__":

    all_data = process_all_files()

    print("\nProcessing completed")
    print(f"DataFrames collected: {len(all_data)}")

    df_final = pd.concat(all_data, ignore_index=True)

    print("\nFinal DataFrame:")
    print(df_final.shape)

    print("\nRows by region:")
    print(df_final["region"].value_counts())

    print("\nRows by report date:")
    print(df_final["report_date"].value_counts().sort_index())

    key_columns = [
    "occupation_code",
    "region",
    "report_date"
]

    print("\nDuplicate composite keys:")
    print(df_final.duplicated(subset=key_columns).sum())

    print("\nRows by period and region:")
    print(
        df_final.groupby(
            ["report_date", "region"]
        ).size().unstack()
    )

    print("\nMissing values:")
    print(df_final.isna().sum())

    print("\nMetric statuses:")

    numeric_columns = [
        "unemployed",
        "job_seekers",
        "vacancies",
        "vacancies_inflow_12m"
    ]

    for col in numeric_columns:
        print(f"\n{col}:")
        print(df_final[f"{col}_status"].value_counts())

    PROCESSED_DIR.mkdir(parents=True, exist_ok=True)

    output_file = PROCESSED_DIR / "it_job_market_2021_2026.csv"

    df_final.to_csv(
        output_file,
        index=False,
        encoding="utf-8-sig",
        sep=",",
        date_format="%Y-%m-%d"
    )

    print("\nExport completed")
    print(f"Output file: {output_file}")
    print(f"Exported rows: {len(df_final)}")

    df_check = pd.read_csv(
        output_file,
        encoding="utf-8-sig",
        dtype={
            "occupation_code": "string",
            "parent_code": "string"
        }
    )

    print("\nCSV verification:")
    print(f"Shape: {df_check.shape}")
    print(df_check.head().to_string(index=False))