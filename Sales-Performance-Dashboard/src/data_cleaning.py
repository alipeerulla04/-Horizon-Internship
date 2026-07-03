"""
Sales Performance Dashboard - Data Cleaning Script
Step 2: Clean raw dataset, handle missing values, feature engineering

Author: Data Analyst
Project: Horizon Internship - Sales Performance Dashboard
"""

import pandas as pd
import numpy as np
import os


def load_data(filepath: str) -> pd.DataFrame:
    print(f"[INFO] Loading dataset from: {filepath}")
    df = pd.read_csv(filepath, encoding='latin1')
    print(f"[INFO] Shape: {df.shape}")
    return df


def inspect_data(df: pd.DataFrame) -> None:
    print("\n[INFO] Columns:", list(df.columns))
    print("[INFO] Dtypes:")
    print(df.dtypes)
    print("\n[INFO] Missing values:")
    print(df.isnull().sum())
    print("\n[INFO] First 3 rows:")
    print(df.head(3))


def handle_missing_values(df: pd.DataFrame) -> pd.DataFrame:
    print("\n[ACTION] Handling missing values...")
    for col in df.columns:
        if df[col].isnull().sum() > 0:
            if df[col].dtype in ['float64', 'int64']:
                df[col].fillna(df[col].median(), inplace=True)
                print(f"  Filled {col} with median")
            else:
                df[col].fillna(df[col].mode()[0], inplace=True)
                print(f"  Filled {col} with mode")
    return df


def remove_duplicates(df: pd.DataFrame) -> pd.DataFrame:
    before = df.shape[0]
    df.drop_duplicates(inplace=True)
    print(f"[ACTION] Duplicates removed: {before - df.shape[0]}")
    return df


def fix_datatypes(df: pd.DataFrame) -> pd.DataFrame:
    print("[ACTION] Fixing datatypes...")
    df['Order Date'] = pd.to_datetime(df['Order Date'], format='mixed', dayfirst=True)
    df['Ship Date'] = pd.to_datetime(df['Ship Date'], format='mixed', dayfirst=True)
    df['Postal Code'] = df['Postal Code'].astype(str)
    return df


def handle_outliers(df: pd.DataFrame) -> pd.DataFrame:
    print("[ACTION] Capping outliers in Sales and Profit...")
    for col in ['Sales', 'Profit', 'Quantity', 'Discount']:
        Q1 = df[col].quantile(0.25)
        Q3 = df[col].quantile(0.75)
        IQR = Q3 - Q1
        lower = Q1 - 1.5 * IQR
        upper = Q3 + 1.5 * IQR
        outliers = ((df[col] < lower) | (df[col] > upper)).sum()
        df[col] = df[col].clip(lower=lower, upper=upper)
        print(f"  {col}: capped {outliers} outliers")
    return df


def feature_engineering(df: pd.DataFrame) -> pd.DataFrame:
    print("[ACTION] Engineering new features...")
    df['Year'] = df['Order Date'].dt.year
    df['Month'] = df['Order Date'].dt.month
    df['MonthName'] = df['Order Date'].dt.strftime('%b')
    df['YearMonth'] = df['Order Date'].dt.strftime('%Y-%m')
    df['DayOfWeek'] = df['Order Date'].dt.day_name()
    df['ShippingDays'] = (df['Ship Date'] - df['Order Date']).dt.days
    df['ProfitMargin'] = np.where(df['Sales'] > 0,
                                   (df['Profit'] / df['Sales']) * 100, 0)
    df['SalesPerUnit'] = np.where(df['Quantity'] > 0,
                                   df['Sales'] / df['Quantity'], 0)
    print(f"  Created: Year, Month, MonthName, YearMonth, DayOfWeek")
    print(f"  Created: ShippingDays, ProfitMargin, SalesPerUnit")
    return df


def save_cleaned_data(df: pd.DataFrame, output_path: str) -> None:
    df.to_csv(output_path, index=False)
    print(f"[INFO] Cleaned data saved to: {output_path}")


def main():
    print("=" * 60)
    print("  SALES PERFORMANCE - DATA CLEANING PIPELINE")
    print("=" * 60)

    base_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    raw_path = os.path.join(base_dir, "data", "raw", "Superstore.csv")
    cleaned_path = os.path.join(base_dir, "data", "cleaned", "Superstore_Cleaned.csv")

    df = load_data(raw_path)
    inspect_data(df)
    df = handle_missing_values(df)
    df = remove_duplicates(df)
    df = fix_datatypes(df)
    df = handle_outliers(df)
    df = feature_engineering(df)
    save_cleaned_data(df, cleaned_path)

    print(f"\n[INFO] Final shape: {df.shape}")
    print("[INFO] Cleaning complete!")
    return df


if __name__ == "__main__":
    main()
