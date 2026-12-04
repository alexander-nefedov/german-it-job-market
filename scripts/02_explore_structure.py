from pathlib import Path
import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_ROOT / "data" / "raw"

file = RAW_DIR / "berufe-heft-kldb2010-dwol-0-202512-xlsx.xlsx"

df = pd.read_excel(
    file,
    sheet_name="2.1",
    header=None
)

pd.set_option("display.max_columns", None)
pd.set_option("display.width", 200)

# print(df.head(20).to_string())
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

df = df.reset_index(drop=True)

df["occupation_code"] = (
    df["occupation_code"]
    .astype("string")
    .str.strip()
)

df_it = df[
    df["occupation_code"].str.startswith("43", na=False)
].copy()

df_it = df_it.reset_index(drop=True)

print("DataFrame shape:")
print(df_it.shape)

print("\nData types:")
print(df_it.dtypes)

print("\nMissing values:")
print(df_it.isna().sum())

print("\nNon-numeric values:")

numeric_columns = [
    "unemployed",
    "job_seekers",
    "vacancies",
    "vacancies_inflow_12m"
]

for col in numeric_columns:
    converted = pd.to_numeric(df_it[col], errors="coerce")

    invalid = df_it.loc[
        converted.isna() & df_it[col].notna(),
        col
    ]

    print(f"\n{col}:")
    print(invalid.value_counts())

df_it_clean = df_it.copy()

for col in numeric_columns:
    df_it_clean[col] = (
        pd.to_numeric(df_it_clean[col], errors="coerce")
        .astype("Int64")
    )

print("\nData types after cleaning:")
print(df_it_clean.dtypes)

print("\nMissing values after cleaning:")
print(df_it_clean.isna().sum())

print("\nRows with missing values:")
print(
    df_it_clean[
        df_it_clean[numeric_columns].isna().any(axis=1)
    ].to_string(index=False)
)

df_it_clean["occupation_level"] = (
    df_it_clean["occupation_code"].str.len()
)

print("\nOccupation levels:")
print(
    df_it_clean["occupation_level"]
    .value_counts()
    .sort_index()
)

print("\nVacancies by occupation level:")

print(
    df_it_clean
    .groupby("occupation_level")["vacancies"]
    .sum(min_count=1)
)

print("\nTotal without hierarchy filter:")
print(df_it_clean["vacancies"].sum())

print("\nDuplicate occupation codes:")
print(df_it_clean["occupation_code"].duplicated().sum())

print("\nInvalid occupation codes:")

invalid_codes = df_it_clean[
    ~df_it_clean["occupation_code"].str.fullmatch(r"43\d{0,3}")
]

print(invalid_codes.shape[0])

df_it_clean["parent_code"] = (
    df_it_clean["occupation_code"].str[:-1]
)

df_it_clean.loc[
    df_it_clean["occupation_level"] == 2,
    "parent_code"
] = pd.NA

print("\nOccupation hierarchy:")

print(
    df_it_clean[
        ["occupation_code", "parent_code", "occupation_level"]
    ].head(20).to_string(index=False)
)

print("\nMissing parent codes:")

missing_parents = df_it_clean[
    df_it_clean["parent_code"].notna()
    & ~df_it_clean["parent_code"].isin(
        df_it_clean["occupation_code"]
    )
]

print(missing_parents.shape[0])