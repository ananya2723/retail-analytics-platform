import streamlit as st
import pandas as pd
import matplotlib.pyplot as plt

# Page config
st.set_page_config(page_title="Retail Sales Dashboard", layout="wide")

# Load data
df = pd.read_csv("data/SampleSuperstore.csv")

st.title("📊 Retail Sales Analytics Dashboard")

# ======================
# KPIs
# ======================
col1, col2, col3, col4 = st.columns(4)

col1.metric("Total Sales", f"{df['Sales'].sum():,.0f}")
col2.metric("Total Profit", f"{df['Profit'].sum():,.0f}")
col3.metric("Total Quantity", f"{df['Quantity'].sum():,.0f}")
col4.metric("Avg Discount", f"{df['Discount'].mean():.2f}")

# ======================
# Filters
# ======================
st.sidebar.header("Filters")

region = st.sidebar.multiselect(
    "Select Region",
    options=df["Region"].unique(),
    default=df["Region"].unique()
)

category = st.sidebar.multiselect(
    "Select Category",
    options=df["Category"].unique(),
    default=df["Category"].unique()
)

filtered_df = df[
    (df["Region"].isin(region)) &
    (df["Category"].isin(category))
]

# ======================
# Sales by Category
# ======================
st.subheader("Sales by Category")

category_sales = (
    filtered_df.groupby("Category")["Sales"]
    .sum()
    .sort_values(ascending=False)
)

fig, ax = plt.subplots()
category_sales.plot(kind="bar", ax=ax)
ax.set_xlabel("Category")
ax.set_ylabel("Sales")
st.pyplot(fig)

# ======================
# Profit by Region
# ======================
st.subheader("Profit by Region")

region_profit = (
    filtered_df.groupby("Region")["Profit"]
    .sum()
    .sort_values(ascending=False)
)

fig2, ax2 = plt.subplots()
region_profit.plot(kind="bar", ax=ax2)
ax2.set_xlabel("Region")
ax2.set_ylabel("Profit")
st.pyplot(fig2)

# ======================
# Discount vs Profit
# ======================
st.subheader("Discount vs Profit")

fig3, ax3 = plt.subplots()
ax3.scatter(
    filtered_df["Discount"],
    filtered_df["Profit"],
    alpha=0.6
)
ax3.set_xlabel("Discount")
ax3.set_ylabel("Profit")
st.pyplot(fig3)
