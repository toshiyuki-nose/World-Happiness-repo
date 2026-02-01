import pandas as pd
import glob
import re
import os

# 入力CSVが置かれているディレクトリ
INPUT_DIR = r"E:\Analytics\World-Happiness-repo\dataset"
OUTPUT_DIR = os.path.join(INPUT_DIR, "processed")

# 出力ディレクトリを作成
os.makedirs(OUTPUT_DIR, exist_ok=True)

def normalize_columns(columns):
    """
    列名をDB向けに正規化
    例: "Healthy life expectancy" → "healthy_life_expectancy"
    """
    return (
        columns
        .str.lower()
        .str.strip()
        .str.replace(' ', '_')
        .str.replace('-', '_')
        .str.replace(r'[^0-9a-z_]', '', regex=True)
    )

def extract_year(filename):
    """
    ファイル名から年を抽出
    例: "world_happiness_2015.csv" → 2015
    """
    m = re.search(r'(\d{4})', filename)
    if m:
        return int(m.group(1))
    return None

def preprocess_file(filepath):
    filename = os.path.basename(filepath)
    year = extract_year(filename)

    print(f"[INFO] Processing: {filename} (year={year})")

    # Kaggleは sep=';' decimal=',' のヨーロッパ形式が多い
    df = pd.read_csv(filepath, sep=';', decimal=',')

    # 列名正規化
    df.columns = normalize_columns(df.columns)

    # 年カラム追加（任意）
    df['year'] = year

    # 出力先
    outpath = os.path.join(OUTPUT_DIR, f"world_happiness_{year}_std.csv")

    # PostgreSQL COPY 対応の標準CSV出力
    df.to_csv(outpath, sep=',', encoding='utf-8', index=False)

    print(f"[DONE] Output saved → {outpath}")

def main():
    files = glob.glob(os.path.join(INPUT_DIR, "world_happiness_*.csv"))

    if not files:
        print("[ERROR] No input files found.")
        return

    print("[INFO] Start preprocessing World Happiness Dataset...")

    for f in files:
        preprocess_file(f)

    print("[INFO] All files processed successfully.")


if __name__ == "__main__":
    main()
