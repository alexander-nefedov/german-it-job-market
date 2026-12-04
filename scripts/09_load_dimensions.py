
from pathlib import Path
import pandas as pd
from mysql_connection import get_connection

PROJECT_ROOT = Path(__file__).resolve().parents[1]

CSV_PATH = (
    PROJECT_ROOT
    / "data"
    / "processed"
    / "it_job_market_2021_2026.csv"
)


def load_source_data():
    df = pd.read_csv(
        CSV_PATH,
        encoding="utf-8-sig",
        dtype={
            "occupation_code": "string",
            "parent_code": "string"
        },
        parse_dates=["report_date"]
    )

    return df


def prepare_dim_occupation(df):
    dim_occupation = (
        df.sort_values("report_date")
        .drop_duplicates(
            subset=["occupation_code"],
            keep="last"
        )
        [
            [
                "occupation_code",
                "occupation_name",
                "occupation_level",
                "parent_code"
            ]
        ]
        .sort_values(
            ["occupation_level", "occupation_code"]
        )
        .reset_index(drop=True)
    )

    return dim_occupation


def prepare_dim_region(df):
    region_mapping = {
        "Deutschland": 1,
        "Berlin": 2
    }

    dim_region = (
        df[["region"]]
        .drop_duplicates()
        .rename(columns={"region": "region_name"})
    )

    dim_region["region_id"] = (
        dim_region["region_name"].map(region_mapping)
    )

    dim_region = (
        dim_region[["region_id", "region_name"]]
        .sort_values("region_id")
        .reset_index(drop=True)
    )

    return dim_region

def prepare_dim_date(df):
    dim_date = (
        df[["report_date", "year", "month"]]
        .drop_duplicates()
        .sort_values("report_date")
        .reset_index(drop=True)
    )

    dim_date["date_id"] = (
        dim_date["report_date"]
        .dt.strftime("%Y%m%d")
        .astype(int)
    )

    dim_date = dim_date[
        ["date_id", "report_date", "year", "month"]
    ]

    return dim_date

def validate_dimensions(
    dim_occupation,
    dim_region,
    dim_date
):
    dimensions = [
        (dim_occupation, "occupation_code"),
        (dim_region, "region_id"),
        (dim_date, "date_id")
    ]

    for dimension, key in dimensions:
        if dimension[key].isna().any():
            raise ValueError(f"{key}: Missing keys")

        if dimension[key].duplicated().any():
            raise ValueError(f"{key}: Duplicate keys")

    missing_parents = dim_occupation[
        dim_occupation["parent_code"].notna()
        & ~dim_occupation["parent_code"].isin(
            dim_occupation["occupation_code"]
        )
    ]

    if not missing_parents.empty:
        raise ValueError("Missing parent occupations")

    actual_periods = (
        dim_date["report_date"].dt.to_period("M")
    )

    expected_periods = pd.period_range(
        start="2021-01",
        end=actual_periods.max(),
        freq="M"
    )

    if list(actual_periods) != list(expected_periods):
        raise ValueError("Invalid reporting periods")

    if not dim_date["year"].eq(
        dim_date["report_date"].dt.year
    ).all():
        raise ValueError("Invalid year values")

    if not dim_date["month"].eq(
        dim_date["report_date"].dt.month
    ).all():
        raise ValueError("Invalid month values")

    print("\nDimension validation: PASSED")



def load_dim_occupation(cursor, dim_occupation):
    sql = """
        INSERT INTO dim_occupation (
            occupation_code,
            occupation_name,
            occupation_level,
            parent_code
        )
        VALUES (%s, %s, %s, %s) AS incoming

        ON DUPLICATE KEY UPDATE
            occupation_name = incoming.occupation_name,
            occupation_level = incoming.occupation_level,
            parent_code = incoming.parent_code
    """

    rows = []

    for row in dim_occupation.itertuples(index=False):
        rows.append(
            (
                str(row.occupation_code),
                str(row.occupation_name),
                int(row.occupation_level),
                None if pd.isna(row.parent_code)
                else str(row.parent_code)
            )
        )

    cursor.executemany(sql, rows)

    print("dim_occupation processed:", len(rows))
    print("Affected rows:", cursor.rowcount)


def load_dim_region(cursor, dim_region):
    sql = """
        INSERT INTO dim_region (
            region_id,
            region_name
        )
        VALUES (%s, %s) AS incoming

        ON DUPLICATE KEY UPDATE
            region_name = incoming.region_name
    """

    rows = []

    for row in dim_region.itertuples(index=False):
        rows.append(
            (
                int(row.region_id),
                str(row.region_name)
            )
        )

    cursor.executemany(sql, rows)

    print("dim_region processed:", len(rows))
    print("Affected rows:", cursor.rowcount)


def load_dim_date(cursor, dim_date):
    sql = """
        INSERT INTO dim_date (
            date_id,
            report_date,
            year,
            month
        )
        VALUES (%s, %s, %s, %s) AS incoming

        ON DUPLICATE KEY UPDATE
            report_date = incoming.report_date,
            year = incoming.year,
            month = incoming.month
    """

    rows = []

    for row in dim_date.itertuples(index=False):
        rows.append(
            (
                int(row.date_id),
                row.report_date.date(),
                int(row.year),
                int(row.month)
            )
        )

    cursor.executemany(sql, rows)

    print("dim_date processed:", len(rows))
    print("Affected rows:", cursor.rowcount)


def load_dimensions(
    dim_occupation,
    dim_region,
    dim_date
):
    connection = get_connection()
    cursor = None

    try:
        connection.start_transaction()
        cursor = connection.cursor()

        print("\nLoading dimensions into MySQL...")

        load_dim_occupation(cursor, dim_occupation)
        load_dim_region(cursor, dim_region)
        load_dim_date(cursor, dim_date)

        connection.commit()

        print("\nTransaction committed successfully.")

    except Exception:
        connection.rollback()

        print("\nTransaction rolled back.")
        raise

    finally:
        if cursor is not None:
            cursor.close()

        connection.close()

        print("MySQL connection closed.")

if __name__ == "__main__":
    df = load_source_data()

    dim_occupation = prepare_dim_occupation(df)

    print("Dimension shape:", dim_occupation.shape)

    print("\nOccupation dimension:")
    print(dim_occupation.to_string(index=False))

    print("\nRows by occupation level:")
    print(
        dim_occupation["occupation_level"]
        .value_counts()
        .sort_index()
    )

    print("\nDuplicate occupation codes:")
    print(
        dim_occupation["occupation_code"]
        .duplicated()
        .sum()
    )


    dim_region = prepare_dim_region(df)

    print("\nRegion dimension:")
    print(dim_region.to_string(index=False))

    print("\nRegion dimension shape:")
    print(dim_region.shape)

    print("\nMissing region IDs:")
    print(dim_region["region_id"].isna().sum())


    dim_date = prepare_dim_date(df)

    print("\nDate dimension shape:")
    print(dim_date.shape)

    print("\nFirst five dates:")
    print(dim_date.head().to_string(index=False))

    print("\nLast five dates:")
    print(dim_date.tail().to_string(index=False))

    print("\nDuplicate date IDs:")
    print(dim_date["date_id"].duplicated().sum())

    print("\nDate range:")
    print(dim_date["report_date"].min())
    print(dim_date["report_date"].max())
    validate_dimensions(
        dim_occupation,
        dim_region,
        dim_date
    )

    print("\nTotal dimension rows:")
    print(
        len(dim_occupation)
        + len(dim_region)
        + len(dim_date)
    )
    load_dimensions(
        dim_occupation,
        dim_region,
        dim_date
    )