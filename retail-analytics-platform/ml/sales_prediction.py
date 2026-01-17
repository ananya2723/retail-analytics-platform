import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LinearRegression
from sklearn.metrics import r2_score

df = pd.read_csv("../data/SampleSuperstore.csv")

# Feature engineering
df["Order Date"] = pd.to_datetime(df["Order Date"])
df["month"] = df["Order Date"].dt.month
df["year"] = df["Order Date"].dt.year

X = df[["month", "year"]]
y = df["Sales"]

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

model = LinearRegression()
model.fit(X_train, y_train)

predictions = model.predict(X_test)

print("R2 Score:", r2_score(y_test, predictions))
