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
            header=None
        )

        df = df.iloc[15:].copy()

        codes = df[0].astype("string").str.strip()

        df = df[
            codes.str.fullmatch(r"43\d{0,3}", na=False)
        ]

        print(f"\nFile: {file.name}")
        print(f"Sheet: {sheet}")
        print(f"IT rows: {len(df)}")

        for col in [2, 6, 10, 14]:

            converted = pd.to_numeric(
                df[col], errors="coerce"
            )

            special = df.loc[
                converted.isna(), col
            ]

            if not special.empty:

                print(f"Column {col}:")
                print(special.value_counts(dropna=False))

        print("-" * 60)