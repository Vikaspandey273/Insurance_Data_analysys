import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import mysql.connector

# Load dataset
df = pd.read_csv("insurance.csv")

# Basic info
print(df.head())
print(df.info())
print(df.describe())
print(df.isnull().sum())

# Age distribution
sns.histplot(df['age'], bins=10, kde=True)
plt.title("Age Distribution")
plt.show()

# BMI distribution
sns.histplot(df['bmi'], bins=10, kde=True)
plt.title("BMI Distribution")
plt.show()

# Smoker count
sns.boxplot(x='smoker', y='age', data=df)
plt.title("Smoker vs Non-Smoker")
plt.show()

# Smoker vs Charges
sns.boxplot(x='smoker', y='charges', data=df)
plt.title("Smoker vs Insurance Charges")
plt.show()

# BMI vs Charges
sns.scatterplot(x='bmi', y='charges', hue='smoker', data=df)
plt.title("BMI vs Charges")
plt.show()

# Age vs Charges
sns.scatterplot(x='age', y='charges', hue='smoker', data=df)
plt.title("Age vs Charges")
plt.show()

# Correlation heatmap
sns.heatmap(df.corr(numeric_only=True), annot=True, cmap='coolwarm')
plt.title("Correlation Heatmap")
plt.show()

# connecting database
try:
    connection = mysql.connector.connect(
        host="127.0.0.1",
        user="root",
        password="vikas2732",
        database="insurance_db",
        connection_timeout=5
    )
    cursor = connection.cursor()
    print("DATABASE CONNECTED")
except mysql.connector.Error as err:
    print("DATABASE ERROR:", err)
    exit()