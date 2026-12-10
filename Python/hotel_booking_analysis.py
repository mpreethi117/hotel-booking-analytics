
import pandas as pd
import mysql.connector
from getpass import getpass

# ==========================================
# 1. LOAD DATASET
# ==========================================

df = pd.read_csv(
    r"C:\Users\Preethi M\Music\DATA ANALYST PROJECTS\PROJECT 2 - HOTEL BOOKING ANALYTICS\Dataset\hotel_bookings.csv"
)

print("\n--- DATASET OVERVIEW ---")
print(df.head())
print("Dataset Shape:", df.shape)
df.info()


# ==========================================
# 2. CHECK MISSING VALUES
# ==========================================

print("\n--- MISSING VALUES ---")
print(df.isnull().sum())
print("Total Missing Values:", df.isnull().sum().sum())

print("\nMissing Values in Descending Order:")
print(df.isnull().sum().sort_values(ascending=False))


# ==========================================
# 3. HANDLE MISSING VALUES
# ==========================================

df["children"] = df["children"].fillna(0)
df["country"] = df["country"].fillna("Unknown")
df["agent"] = df["agent"].fillna(0)
df["company"] = df["company"].fillna(0)

print("\nMissing Values After Cleaning:")
print(df.isnull().sum().sum())


# ==========================================
# 4. REMOVE DUPLICATE ROWS
# ==========================================

print("\nDuplicate Rows:", df.duplicated().sum())

df = df.drop_duplicates()

print("Rows After Removing Duplicates:", df.shape[0])


# ==========================================
# 5. CREATE DERIVED COLUMNS
# ==========================================

df["total_nights"] = (
    df["stays_in_weekend_nights"] +
    df["stays_in_week_nights"]
)

df["revenue"] = df["adr"] * df["total_nights"]


# ==========================================
# 6. SAVE CLEANED DATASET
# ==========================================

cleaned_csv_path = (
    r"C:\Users\Preethi M\Music\DATA ANALYST PROJECTS\PROJECT 2 - HOTEL BOOKING ANALYTICS\Python\hotel_bookings_cleaned.csv"
)

df.to_csv(cleaned_csv_path, index=False)

print("\nCleaned Dataset Saved Successfully!")
print("Cleaned Dataset Shape:", df.shape)


# ==========================================
# 7. HOTEL-WISE BOOKING ANALYSIS
# ==========================================

print("\n--- HOTEL-WISE BOOKINGS ---")
print(df["hotel"].value_counts())


# ==========================================
# 8. CANCELLATION ANALYSIS
# ==========================================

print("\n--- CANCELLATION ANALYSIS ---")
print(df["is_canceled"].value_counts())

cancellation_rate = (df["is_canceled"].sum() / len(df)) * 100

print("Cancellation Rate:", round(cancellation_rate, 2), "%")

print("\nHotel-Wise Cancellation Rate:")
print(df.groupby("hotel")["is_canceled"].mean() * 100)


# ==========================================
# 9. AVERAGE DAILY RATE (ADR) ANALYSIS
# ==========================================

print("\n--- AVERAGE ADR BY HOTEL ---")
print(df.groupby("hotel")["adr"].mean())


# ==========================================
# 10. MONTHLY BOOKING ANALYSIS
# ==========================================

print("\n--- MONTHLY BOOKINGS ---")
print(df["arrival_date_month"].value_counts())


# ==========================================
# 11. TOP 10 CUSTOMER COUNTRIES
# ==========================================

print("\n--- TOP 10 COUNTRIES ---")
print(df["country"].value_counts().head(10))


# ==========================================
# 12. MARKET SEGMENT ANALYSIS
# ==========================================

print("\n--- MARKET SEGMENT ---")
print(df["market_segment"].value_counts())


# ==========================================
# 13. CUSTOMER TYPE ANALYSIS
# ==========================================

print("\n--- CUSTOMER TYPE ---")
print(df["customer_type"].value_counts())


# ==========================================
# 14. TOTAL STAY ANALYSIS
# ==========================================

print("\nAverage Stay:", round(df["total_nights"].mean(), 2), "nights")


# ==========================================
# 15. REVENUE ANALYSIS
# ==========================================

print("\n--- REVENUE ANALYSIS ---")
print("Total Revenue:", round(df["revenue"].sum(), 2))
print("Average Revenue:", round(df["revenue"].mean(), 2))


# ==========================================
# 16. FINAL HOTEL BOOKING ANALYSIS SUMMARY
# ==========================================

print("\n==========================================")
print("     HOTEL BOOKING ANALYSIS SUMMARY")
print("==========================================")

print("Total Bookings:", len(df))
print("Total Cancellations:", df["is_canceled"].sum())

print(
    "Cancellation Rate:",
    round(df["is_canceled"].mean() * 100, 2),
    "%"
)

print(
    "Average Stay:",
    round(df["total_nights"].mean(), 2),
    "nights"
)

print("Total Revenue:", round(df["revenue"].sum(), 2))

print("Top Booking Hotel:", df["hotel"].value_counts().idxmax())

print("Top Booking Country:", df["country"].value_counts().idxmax())

print("==========================================")


# ==========================================
# 17. MYSQL DATABASE CONNECTION
# ==========================================

print("\n--- MYSQL IMPORT STARTED ---")

password = getpass("Enter MySQL root password: ")

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password=password,
    database="hotel_booking_analysis"
)

cursor = conn.cursor()

print("MySQL Connected Successfully!")


# ==========================================
# 18. CHECK MYSQL TABLE
# ==========================================

cursor.execute("SELECT COUNT(*) FROM hotel_bookings")
existing_rows = cursor.fetchone()[0]

if existing_rows > 0:

    print("Table already contains data.")
    print("Import stopped to avoid duplicates.")

else:

    cursor.execute("SHOW COLUMNS FROM hotel_bookings")

    sql_columns = [row[0] for row in cursor.fetchall()]
    csv_columns = list(df.columns)

    if set(csv_columns) != set(sql_columns):

        print("Column mismatch!")
        print("Python Columns:", csv_columns)
        print("MySQL Columns:", sql_columns)

    else:

        columns = ", ".join(f"`{col}`" for col in csv_columns)

        placeholders = ", ".join(
            ["%s"] * len(csv_columns)
        )

        query = (
            f"INSERT INTO hotel_bookings ({columns}) "
            f"VALUES ({placeholders})"
        )


        # ==========================================
        # 19. IMPORT DATA IN BATCHES
        # ==========================================

        batch_size = 1000

        try:

            for start in range(0, len(df), batch_size):

                batch_df = df.iloc[start:start + batch_size]

                data = [
                    tuple(
                        None if pd.isna(value) else (
                            value.item() if hasattr(value, "item") else value
                        )
                        for value in row
                    )
                    for row in batch_df.itertuples(
                        index=False,
                        name=None
                    )
                ]

                cursor.executemany(query, data)

                conn.commit()

                print(
                    f"Imported {min(start + batch_size, len(df))} / {len(df)}"
                )

            print("\nHOTEL BOOKING DATA IMPORT COMPLETED!")

        except Exception as e:

            conn.rollback()

            print("Import Error:", e)


# ==========================================
# 20. CLOSE MYSQL CONNECTION
# ==========================================

cursor.close()
conn.close()

print("\nMySQL Connection Closed.")

