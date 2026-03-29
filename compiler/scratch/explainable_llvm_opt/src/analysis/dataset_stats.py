import pandas as pd
import os

def generate_stats_report(input_csv, report_md):
    """
    Generates a statistics report for the dataset.
    """
    if not os.path.exists(input_csv):
        print(f"Error: {input_csv} not found.")
        return

    df = pd.read_csv(input_csv)
    
    report = []
    report.append("# Dataset Statistics Report\n")
    
    # 1. Overview
    report.append("## Overview")
    report.append(f"- **Total Samples:** {len(df)}")
    report.append(f"- **Total Features:** {len(df.columns) - 3} (excluding label, name, file)")
    
    # 2. Class Distribution
    dist = df['label'].value_counts(normalize=True).to_dict()
    report.append("\n## Class Distribution")
    report.append(f"- **NoInline (0):** {dist.get(0, 0)*100:.2f}%")
    report.append(f"- **Inline (1):** {dist.get(1, 0)*100:.2f}%")
    
    # 3. Feature Statistics
    report.append("\n## Feature Summary")
    stats = df.describe().transpose()
    report.append(stats.to_markdown())
    
    # 4. Correlations
    report.append("\n## Correlation with Label")
    if 'label' in df.columns:
        # Calculate numeric correlations only
        numeric_df = df.select_dtypes(include=['number'])
        corr = numeric_df.corr()['label'].sort_values(ascending=False)
        report.append(corr.to_markdown())

    with open(report_md, 'w') as f:
        f.write("\n".join(report))
    
    print(f"Statistics report generated at {report_md}")

if __name__ == "__main__":
    input_path = "cleaned_dataset.csv"
    report_path = "dataset_report.md"
    generate_stats_report(input_path, report_path)
