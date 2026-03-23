import pandas as pd
import json

try:
    df = pd.read_csv("data/data.csv")

    # Clean: drop nulls
    df = df.dropna()

    # Example transform: calculate mean of numeric columns
    summary = df.describe().to_dict()

    # Save JSON summary
    with open("output/summary.json", "w") as f:
        json.dump(summary, f, indent=4)

    # Filter: keep rows where first numeric column > mean
    num_col = df.select_dtypes(include='number').columns[0]
    filtered = df[df[num_col] > df[num_col].mean()]

    filtered.to_csv("output/filtered.csv", index=False)

except Exception as e:
    with open("logs/error.log", "a") as f:
        f.write(str(e) + "\n")
