import pandas as pd


def main():
    orders = pd.read_csv("data/raw/2026-10-01/orders_2026-10-01.csv")
    orders["revenue"] = orders["quantity"] * orders["unit_price"]
    print("Orders:", len(orders))
    print(orders.groupby("status")["revenue"].sum().round(2))


if __name__ == "__main__":
    main()
