# Zippto Night Owl

Are late-night orders making or losing money?

An end-to-end data analysis of Zippto's night delivery launch (00:00 to 04:00 IST) across Bengaluru, Mumbai, Gurugram and Hyderabad.

## Executive Summary

Night delivery is currently loss-making at -₹21.52 per order, while day orders earn +₹97.17 per order.

Night orders are operationally strong: they are delivered on time more often and customers repeat frequently. The problem is economics, not demand. Low order density in Hyderabad and Gurugram makes the fixed night store cost too high per order.

| KPI | Night | Day |
| --- | --- | --- |
| Orders since launch | 29,343 | 1,44,383 |
| Share of orders | 16.89% | 83.11% |
| Average order value | ₹475.08 | ₹575.30 |
| On-time % | 80.31% | 66.58% |
| Refund rate | 2.72% | 1.81% |
| Contribution margin / order | -₹21.52 | +₹97.17 |

## Answers at a Glance

| No. | Answer |
| --- | --- |
| 1 | 3,16,981 delivered orders after cleaning |
| 2 | Mumbai ₹2.916 Cr, Bengaluru ₹2.890 Cr, Gurugram ₹1.702 Cr, Hyderabad ₹1.425 Cr |
| 3 | Night share: 16.89% |
| 4 | AOV: Night ₹475.08, Day ₹575.30 |
| 5 | On-time: Night 80.31%, Day 66.58% |
| 6 | Margin/order: Night -₹21.52, Day +₹97.17 |
| 7 | Most negative city: Hyderabad, -₹69.63/order |
| 8 | Night repeat rate: 85.72% |
| 9 | Refund rate: Night 2.72%, Day 1.81% |
| 10 | Duplicate rows removed: 3,702 |
| 11 | UTC timestamp rows: 1,02,224 |
| 12 | Free delivery 0.747 vs Control 0.650 orders/user, lift +14.85% |

## Data Cleaning

Raw data: 3,40,249 rows

- Removed 3,702 duplicate order_id rows
- Removed 917 test orders
- Converted 1,02,224 UTC timestamps from legacy_pos to IST
- Standardised 13 city spellings into 4 cities
- Linked refund rows to the original delivered order
- Final delivered orders: 3,16,981

## Unit Economics

Net Revenue = 22% x (GMV - Discount) + Delivery Fee

Contribution Margin = Net Revenue - Rider Cost - Packaging Cost - Night Store Cost

| Item | Per Order |
| --- | --- |
| Net revenue | ₹113.71 |
| Rider cost | -₹58.00 |
| Packaging | -₹7.00 |
| Night store cost | -₹70.23 |
| Contribution margin | -₹21.52 |

Night store cost: 16 stores x 56 nights x ₹2,300 = ₹20,60,800, spread over 29,343 night orders.

## City-wise Night Margin

| City | Night Orders | Store Cost / Order | Margin / Order |
| --- | --- | --- | --- |
| Bengaluru | 9,035 | ₹57.02 | -₹7.52 |
| Mumbai | 8,973 | ₹57.42 | -₹9.41 |
| Gurugram | 5,239 | ₹98.34 | -₹50.65 |
| Hyderabad | 4,304 | ₹119.70 | -₹69.63 |

## Experiment: Free Delivery

| Group | Assigned Users | Night Orders | Orders / User |
| --- | --- | --- | --- |
| Free delivery | 21,098 | 15,754 | 0.747 |
| Control | 20,902 | 13,589 | 0.650 |

Lift: +14.85%

However, AOV was almost identical in both groups (₹475.54 vs ₹474.54), while net revenue per order fell from ₹126.99 to ₹102.26 because the ₹25 delivery fee was removed.

## Recommendation

1. Continue night delivery in Bengaluru and Mumbai, where losses are smallest.
2. Reduce night-enabled stores or add a minimum order value in Hyderabad and Gurugram.
3. Do not give free delivery to everyone. Target it at high-value orders.
4. Protect repeat customers: night repeat rate is 85.72%, so shutting night delivery completely is risky.

## AI Judgment

AI helped with cleaning structure, formulas and presentation. All final numbers were verified against the original CSV files. During verification, Bengaluru's night margin was corrected from -₹7.48 to -₹7.52.

## Tools Used

Python, Pandas, SQL, Excel / Power BI, GitHub
