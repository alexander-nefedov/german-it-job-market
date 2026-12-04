from pathlib import Path
import pandas as pd


PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_ROOT / "data" / "raw"

files = sorted(RAW_DIR.glob("*.xlsx"))

sheets = ["2.1", "2.14"]

for file in files:

    for sheet in sheets:

        df = pd.read_excel(
            file,
            sheet_name=sheet,
            header=None,
            nrows=16
        )

        print(f"\nFile: {file.name}")
        print(f"Sheet: {sheet}")

        print(
            df.iloc[:, [0, 1, 2, 6, 10, 14]]
            .to_string(index=True, header=False)
        )

        print("-" * 100)