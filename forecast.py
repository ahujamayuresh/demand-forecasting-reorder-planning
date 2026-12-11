"""Demo implementation with synthetic sample data (no company data).

60-day forecast = 70% weight on last-60-day demand + 30% weight on
last-180-day demand (scaled to 60 days) + trend adjustment.
Reorder quantity = forecast - (stock + work-in-progress).
"""
import pandas as pd

def forecast_60d(last_60,last_180,trend_pct=0):
    base=0.7*last_60+0.3*(last_180/3)
    return round(base*(1+trend_pct/100))

def reorder_qty(forecast,stock,wip):
    return max(0,forecast-(stock+wip))

if __name__=="__main__":
    df=pd.read_csv("sample_skus.csv")
    df["forecast_60d"]=[forecast_60d(r.last_60d_units,r.last_180d_units,r.trend_pct) for r in df.itertuples()]
    df["reorder_qty"]=[reorder_qty(r.forecast_60d,r.stock,r.wip) for r in df.itertuples()]
    print(df.to_string(index=False))
