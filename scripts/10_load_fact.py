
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
            "parent_code": "string",
            "unemployed": "Int64",
            "job_seekers": "Int64",
            "vacancies": "Int64",
            "vacancies_inflow_12m": "Int64"
        },
        parse_dates=["report_date"]
    )

    return df

def prepare_fact_job_market(df):
    df = df.copy()

    region_mapping = {
        "Deutschland": 1,
        "Berlin": 2
    }

    df["region_id"] = df["region"].map(region_mapping)

    df["date_id"] = (
        df["report_date"]
        .dt.strftime("%Y%m%d")
        .astype(int)
    )

    fact_job_market = df[
        [
            "occupation_code",
            "region_id",
            "date_id",
            "unemployed",
            "job_seekers",
            "vacancies",
            "vacancies_inflow_12m",
            "unemployed_status",
            "job_seekers_status",
            "vacancies_status",
            "vacancies_inflow_12m_status",
            "source_file"
        ]
    ].copy()

    return fact_job_market


def load_fact_job_market(cursor, fact_job_market):
    sql = """
        INSERT INTO fact_job_market (
            occupation_code,
            region_id,
            date_id,
            unemployed,
            job_seekers,
            vacancies,
            vacancies_inflow_12m,
            unemployed_status,
            job_seekers_status,
            vacancies_status,
            vacancies_inflow_12m_status,
            source_file
        )
        VALUES (
            %s, %s, %s, %s, %s, %s,
            %s, %s, %s, %s, %s, %s
        ) AS incoming

        ON DUPLICATE KEY UPDATE
            unemployed = incoming.unemployed,
            job_seekers = incoming.job_seekers,
            vacancies = incoming.vacancies,
            vacancies_inflow_12m = incoming.vacancies_inflow_12m,
            unemployed_status = incoming.unemployed_status,
            job_seekers_status = incoming.job_seekers_status,
            vacancies_status = incoming.vacancies_status,
            vacancies_inflow_12m_status = incoming.vacancies_inflow_12m_status,
            source_file = incoming.source_file
    """

    rows = []

    for row in fact_job_market.itertuples(index=False):
        rows.append(
            (
                str(row.occupation_code),
                int(row.region_id),
                int(row.date_id),
                None if pd.isna(row.unemployed)
                else int(row.unemployed),
                None if pd.isna(row.job_seekers)
                else int(row.job_seekers),
                None if pd.isna(row.vacancies)
                else int(row.vacancies),
                None if pd.isna(row.vacancies_inflow_12m)
                else int(row.vacancies_inflow_12m),
                str(row.unemployed_status),
                str(row.job_seekers_status),
                str(row.vacancies_status),
                str(row.vacancies_inflow_12m_status),
                str(row.source_file)
            )
        )

    cursor.executemany(sql, rows)

    print("fact_job_market processed:", len(rows))
    print("Affected rows:", cursor.rowcount)



def load_fact(fact_job_market):
    connection = get_connection()
    cursor = None

    try:
        connection.start_transaction()
        cursor = connection.cursor()

        print("\nLoading fact table into MySQL...")

        cursor.execute("""
            SELECT MAX(date_id)
            FROM fact_job_market
        """)

        last_loaded_date = cursor.fetchone()[0]

        print("Last loaded date:", last_loaded_date)

        if last_loaded_date is None:
            new_data = fact_job_market
        else:
            new_data = fact_job_market[
                fact_job_market["date_id"] > last_loaded_date
            ]

        print("Available rows:", len(fact_job_market))
        print("New rows:", len(new_data))

        if new_data.empty:
            print("No new data to load.")
        else:
            load_fact_job_market(cursor, new_data)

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

    fact_job_market = prepare_fact_job_market(df)

    print("Source data shape:", df.shape)
    print("Fact table shape:", fact_job_market.shape)

    print("\nColumn types:")
    print(fact_job_market.dtypes)

    print("\nFirst five rows:")
    print(fact_job_market.head().to_string(index=False))

    load_fact(fact_job_market)
