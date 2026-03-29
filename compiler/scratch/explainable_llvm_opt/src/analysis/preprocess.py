import pandas as pd
import numpy as np
import os

def preprocess_dataset(input_csv, output_csv):
    """
    Cleans and normalizes the dataset.
    """
    if not os.path.exists(input_csv):
        print(f"Error: {input_csv} not found.")
        return

    print(f"Loading dataset from {input_csv}...")
    df = pd.read_csv(input_csv)
    original_count = len(df)

    # 1. Deduplication
    # We might have same function names from different files or same function with same features.
    # For now, let's drop exact duplicates across features and labels.
    df = df.drop_duplicates(subset=df.columns.difference(['source_file']))
    
    # 2. Handle missing values
    df = df.fillna(0)

    # 3. Normalization (Min-Max Scaling for numerical features)
    numerical_cols = [
        'inst_count', 'block_count', 'cyclomatic_complexity', 
        'ret_count', 'indirect_br_count', 'loop_depth'
    ]
    
    for col in numerical_cols:
        if col in df.columns:
            min_val = df[col].min()
            max_val = df[col].max()
            if max_val > min_val:
                df[col] = (df[col] - min_val) / (max_val - min_val)
            else:
                df[col] = 0.0 # Constant feature

    # 4. Save cleaned dataset
    df.to_csv(output_csv, index=False)
    print(f"Cleaned dataset saved to {output_csv}")
    print(f"Samples: {original_count} -> {len(df)}")

if __name__ == "__main__":
    base_dir = os.path.dirname(os.path.dirname(os.path.dirname(__abspath__))) if '__abspath__' in locals() else os.getcwd()
    # In the tool environment, let's use relative to current dir or absolute if known
    input_path = "inlining_dataset.csv"
    output_path = "cleaned_dataset.csv"
    preprocess_dataset(input_path, output_path)
