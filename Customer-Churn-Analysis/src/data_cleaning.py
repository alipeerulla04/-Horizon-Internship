"""
Customer Churn Analysis — Data Cleaning Script
Step 2: Clean raw dataset, handle missing values, outliers, feature engineering

Author: Data Analyst
Project: Horizon Internship — Customer Churn Analysis
"""

import pandas as pd
import numpy as np
import os
import sys


def load_data(filepath: str) -> pd.DataFrame:
    """Load raw CSV dataset."""
    print(f"[INFO] Loading dataset from: {filepath}")
    df = pd.read_csv(filepath)
    print(f"[INFO] Shape: {df.shape}")
    return df


def inspect_data(df: pd.DataFrame) -> None:
    """Print basic info and missing value summary."""
    print("\n[INFO] Data Types:")
    print(df.dtypes)
    print("\n[INFO] Missing Values:")
    print(df.isnull().sum())
    print("\n[INFO] First 5 rows:")
    print(df.head())
    print("\n[INFO] Descriptive Stats (numeric):")
    print(df.describe())


def handle_missing_values(df: pd.DataFrame) -> pd.DataFrame:
    """
    Handle missing values.
    TotalCharges has blank strings that need conversion to numeric.
    Any remaining nulls will be filled with median.
    """
    print("\n[ACTION] Converting TotalCharges to numeric...")
    df['TotalCharges'] = pd.to_numeric(df['TotalCharges'], errors='coerce')

    missing_total = df['TotalCharges'].isnull().sum()
    print(f"[ACTION] Missing TotalCharges: {missing_total}")

    if missing_total > 0:
        median_charge = df['TotalCharges'].median()
        df['TotalCharges'] = df['TotalCharges'].fillna(median_charge)
        print(f"[ACTION] Filled {missing_total} missing TotalCharges with median: {median_charge:.2f}")

    return df


def remove_duplicates(df: pd.DataFrame) -> pd.DataFrame:
    """Remove duplicate rows if any."""
    before = df.shape[0]
    df.drop_duplicates(inplace=True)
    after = df.shape[0]
    print(f"[ACTION] Duplicates removed: {before - after}")
    return df


def fix_datatypes(df: pd.DataFrame) -> pd.DataFrame:
    """Convert columns to appropriate datatypes."""
    df['SeniorCitizen'] = df['SeniorCitizen'].map({0: 'No', 1: 'Yes'})

    categorical_cols = [
        'gender', 'SeniorCitizen', 'Partner', 'Dependents',
        'PhoneService', 'MultipleLines', 'InternetService',
        'OnlineSecurity', 'OnlineBackup', 'DeviceProtection',
        'TechSupport', 'StreamingTV', 'StreamingMovies',
        'Contract', 'PaperlessBilling', 'PaymentMethod', 'Churn'
    ]
    for col in categorical_cols:
        df[col] = df[col].astype('category')

    df['MonthlyCharges'] = df['MonthlyCharges'].astype(float)
    df['TotalCharges'] = df['TotalCharges'].astype(float)
    df['tenure'] = df['tenure'].astype(int)

    print("[ACTION] Datatypes corrected.")
    return df


def handle_outliers(df: pd.DataFrame) -> pd.DataFrame:
    """
    Cap outliers in MonthlyCharges and TotalCharges using IQR method.
    """
    print("\n[ACTION] Handling outliers using IQR...")
    for col in ['MonthlyCharges', 'TotalCharges']:
        Q1 = df[col].quantile(0.25)
        Q3 = df[col].quantile(0.75)
        IQR = Q3 - Q1
        lower = Q1 - 1.5 * IQR
        upper = Q3 + 1.5 * IQR
        outliers_before = ((df[col] < lower) | (df[col] > upper)).sum()
        df[col] = df[col].clip(lower=lower, upper=upper)
        print(f"[ACTION] {col}: capped {outliers_before} outliers (bounds: {lower:.2f}, {upper:.2f})")
    return df


def feature_engineering(df: pd.DataFrame) -> pd.DataFrame:
    """
    Create new features for better analysis.
    1. Tenure Group: categorise tenure into bands
    2. Charge Category: High / Medium / Low monthly charges
    3. Total Services: count of services subscribed
    """
    print("\n[ACTION] Engineering new features...")

    # Tenure groups
    bins = [-1, 12, 24, 48, 60, 73]
    labels = ['0-12 months', '12-24 months', '24-48 months', '48-60 months', '60-72 months']
    df['TenureGroup'] = pd.cut(df['tenure'], bins=bins, labels=labels, right=True)

    # Monthly charge categories
    charge_bins = [0, 30, 60, 150]
    charge_labels = ['Low', 'Medium', 'High']
    df['ChargeCategory'] = pd.cut(df['MonthlyCharges'], bins=charge_bins, labels=charge_labels, right=True)

    # Total services count
    service_cols = ['PhoneService', 'MultipleLines', 'InternetService',
                    'OnlineSecurity', 'OnlineBackup', 'DeviceProtection',
                    'TechSupport', 'StreamingTV', 'StreamingMovies']
    df['TotalServices'] = 0
    for col in service_cols:
        df['TotalServices'] += df[col].astype(str).apply(
            lambda x: 1 if x not in ['No', 'No phone service'] else 0
        )

    print(f"[ACTION] Created: TenureGroup, ChargeCategory, TotalServices")
    return df


def save_cleaned_data(df: pd.DataFrame, output_path: str) -> None:
    """Save cleaned dataset to CSV."""
    df.to_csv(output_path, index=False)
    print(f"[INFO] Cleaned data saved to: {output_path}")


def main():
    """Main execution pipeline."""
    print("=" * 60)
    print("  CUSTOMER CHURN — DATA CLEANING PIPELINE")
    print("=" * 60)

    base_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    raw_path = os.path.join(base_dir, "data", "raw", "Telco-Customer-Churn.csv")
    cleaned_path = os.path.join(base_dir, "data", "cleaned", "Telco-Customer-Churn-Cleaned.csv")

    # Step 1: Load
    df = load_data(raw_path)

    # Step 2: Inspect
    inspect_data(df)

    # Step 3: Handle missing values
    df = handle_missing_values(df)

    # Step 4: Remove duplicates
    df = remove_duplicates(df)

    # Step 5: Fix datatypes
    df = fix_datatypes(df)

    # Step 6: Handle outliers
    df = handle_outliers(df)

    # Step 7: Feature engineering
    df = feature_engineering(df)

    # Step 8: Save
    save_cleaned_data(df, cleaned_path)

    print("\n[INFO] Final shape:", df.shape)
    print("[INFO] Cleaning complete!")

    return df


if __name__ == "__main__":
    main()
