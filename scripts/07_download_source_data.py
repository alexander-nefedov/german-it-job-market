import pandas as pd
from pathlib import Path
import requests
from io import BytesIO
import time
from datetime import date, timedelta

PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_ROOT / "data" / "raw"

BASE_URL = (
    "https://statistik.arbeitsagentur.de"
    "/Statistikdaten/Detail"
)


def build_url(period):
    filename = build_filename(period)

    url = (
        f"{BASE_URL}/{period}/iiia4/"
        f"berufe-heft-kldb2010/{filename}"
        "?__blob=publicationFile&v=1"
    )

    return url

def generate_periods():
    periods = []

    today = date.today()
    last_month = today.replace(day=1) - timedelta(days=1)
    end_period = last_month.strftime("%Y%m")

    for year in range(2021, last_month.year + 1):
        for month in range(1, 13):

            period = f"{year}{month:02d}"

            if period > end_period:
                break

            periods.append(period)

    return periods

def build_filename(period):
    return f"berufe-heft-kldb2010-dwol-0-{period}-xlsx.xlsx"

def find_missing_periods(periods):
    missing_periods = []

    for period in periods:
        filename = build_filename(period)
        file_path = RAW_DIR / filename

        if not file_path.exists():
            missing_periods.append(period)

    return missing_periods

def download_file(period):
    url = build_url(period)
    filename = build_filename(period)
    output_file = RAW_DIR / filename

    response = requests.get(url, timeout=60)
    response.raise_for_status()

    with pd.ExcelFile(BytesIO(response.content)) as workbook:
        required_sheets = ["2.1", "2.14"]

        for sheet in required_sheets:
            if sheet not in workbook.sheet_names:
                raise ValueError(f"Missing sheet: {sheet}")

    output_file.write_bytes(response.content)

    return output_file


def download_missing_files(periods):
    downloaded = []
    failed = []

    for index, period in enumerate(periods, start=1):
        print(f"[{index}/{len(periods)}] Downloading {period}...")

        try:
            output_file = download_file(period)
            downloaded.append(period)

            print(f"OK: {output_file.name}")

        except Exception as error:
            failed.append(period)
            print(f"FAILED: {error}")

            if isinstance(error, requests.HTTPError):
                status_code = error.response.status_code

                if status_code == 404:
                    print(
                        "Source file not found. "
                        "Possibly not published yet."
                    )

                elif status_code in (403, 429, 503):
                    print(
                        "Retry-After:",
                        error.response.headers.get("Retry-After")
                    )
                    print("Server restriction. Download stopped.")
                    break

        if index < len(periods):
            time.sleep(30)

    return downloaded, failed


if __name__ == "__main__":
    periods = generate_periods()
    missing_periods = find_missing_periods(periods)

    print(f"Total periods: {len(periods)}")
    print(f"Existing files: {len(periods) - len(missing_periods)}")
    print(f"Missing files: {len(missing_periods)}")
    print()

    downloaded, failed = download_missing_files(missing_periods)

    remaining = find_missing_periods(periods)

    print("\nDownload summary:")
    print(f"Downloaded: {len(downloaded)}")
    print(f"Failed: {len(failed)}")
    print(f"Remaining files: {len(remaining)}")

    if remaining:
        print("\nRemaining periods:")
        print(remaining)

    print(f"\nTotal files available: {len(periods) - len(remaining)}")