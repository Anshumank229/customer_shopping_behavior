# Customer Behaviour Analysis

Analysis of 3,900 customer purchases using Python, PostgreSQL and Power BI.

![Dashboard](dashboard.png)

## Key findings
- Total revenue: $233,081 (average purchase $59.76)
- Clothing and Accessories bring about 77% of revenue
- Customers with more than 10 previous purchases bring about 80% of revenue
- Average spend is $59.28 with a discount and $60.13 without

## Recommendations
- Prioritise stock and promotions for Clothing and Accessories.
- Reward loyal customers to retain them.
- Test smaller or targeted discounts against a control group.

## Files
| File | Purpose |
| --- | --- |
| `dataimport.ipynb` | Cleaning, new columns, loading into PostgreSQL |
| `SQL_code.sql` | 14 analysis queries |
| `customer_behaviour_dashboard.pbix` | Power BI dashboard |

## How to run
1. Run `pip install -r requirements.txt`.
2. Create a PostgreSQL database named `customer_behaviour_analysis`.
3. Keep `customer_shopping_behavior.csv` in the `DATA` folder and run `dataimport.ipynb`.
4. Run `SQL_code.sql`.
5. Open the `.pbix` file in Power BI Desktop.

## Limitations
The data has no purchase dates, so trends over time cannot be measured.