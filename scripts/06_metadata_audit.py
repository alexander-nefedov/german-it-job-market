from pathlib import Path
import pandas as pd


PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_ROOT / "data" / "raw"

file = RAW_DIR / "berufe-heft-kldb2010-dwol-0-202512-xlsx.xlsx"

df = pd.read_excel(
    file,
    sheet_name="III",
    header=None
)

pd.set_option("display.max_colwidth", None)

for index, row in df.iterrows():

    values = row.dropna().astype(str)

    if not values.empty:

        print(f"Row {index}:")
        print(" | ".join(values))
        print()

workbook = pd.ExcelFile(file)

print("\nAvailable sheets:")

for sheet in workbook.sheet_names:
    print(sheet)

keywords = [
    "zeichenerklärung",
    "null",
    "kein fall",
    "keine fälle",
    "zahlenwert",
    "geheimhaltung",
    "bindestrich",
    "strich"
]

metadata_sheets = [
    "Deckblatt",
    "I",
    "II",
    "III",
    "Hinweis_Alo_Asu",
    "Hinweis_Anforderungsniveau",
    "Hinweis_Berufsklassifikation",
    "Hinweise Arbeitsstellen",
    "Meth. Hinweis_Schätzungen",
    "Statistik-Infoseite"
]

for sheet in metadata_sheets:

    df = pd.read_excel(
        workbook,
        sheet_name=sheet,
        header=None
    )

    print(f"\nSheet: {sheet}")

    for index, row in df.iterrows():

        values = row.dropna().astype(str)

        text = " | ".join(values)

        if any(
            keyword in text.lower()
            for keyword in keywords
        ):
            print(f"Row {index}: {text}")

workbook.close()