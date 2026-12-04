from pathlib import Path
import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_ROOT / "data" / "raw"

files = sorted(RAW_DIR.glob("*.xlsx"))

print(f"Files found: {len(files)}")
print()

required_sheets = ["1.1", "1.14", "2.1", "2.14"] # choosing sheets
for file in files:
    period = file.stem.split("-")[-2]
    year = int(period[:4])
    month = int(period[4:])
    workbook = pd.ExcelFile(file, engine="openpyxl")

    print(f"File: {file.name}")
    print(f"Year: {year}")
    print(f"Month: {month}")
    print(f"Sheets: {len(workbook.sheet_names)}")
    missing_sheets = [
        sheet for sheet in required_sheets
        if sheet not in workbook.sheet_names
    ]

    if missing_sheets:
        print(f"Missing sheets: {missing_sheets}")
    else:
        print("Required sheets: OK")
        for sheet in required_sheets:
            df = pd.read_excel(
                workbook,
                sheet_name=sheet,
                header=None
            )

            rows, columns = df.shape

            print(f"Sheet {sheet}: {rows} rows, {columns} columns")
    print("-" * 60)

    workbook.close()