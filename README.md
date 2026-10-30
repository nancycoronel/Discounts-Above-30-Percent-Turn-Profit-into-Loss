# Discounts Above 20 Percent Turn Profit into Loss
I analyzed Caze Retail store dataset to evaluate the impact of aggressive discounting.  I investigated whether discounts above 20% drove enough sales volume to justify lower returns, or if they dropped margins to the point of turning a profit into a net loss.

# Project Background
I analyzed the Caze Retail Company dataset from 2020–2023 to evaluate whether high discounts are driving enough extra sales in order to justify lower profits or if they are eating margins away. The analysis focused on weighted average discount, orders and products to identify where discounts work and where they fail. The Caze Retail Company has encountered a total of 50K order lines with 24,928 unique orders with an average weighted discount of 13.8%. The available Caze Retail Company spans through various dimensions and metrics, including, sales, margin, profit, and product category by discount.

Reporting to the Chief Financial Officer, an in depth analysis was conducted to evaluate Caze Retail Company discount performance over several years (2020 -2023) across orders and product categories. This review provides insights that pricing analysts can utilize to make informed decisions to optimize discounts and enhance Caze Retail targeted sales and margin performance. 

The key insights and recommendations focus on the following areas. 

1. Sales– Analyze if high discounts lead to higher sales without jeopardizing margins to inform strategic discount decisions.
2. AOV – identify how discount groups drive order value.
3. Orders – Analyzing how order volume changes across discount groups and how that affects margins.
4. Margin trends – Focusing on margins for certain weighted average discount, number of orders placed and total of sales.
5. Weighted Discount –Identify what group of discounts sees impact on total orders, sales and healthy margins.


Targeted SQL queries regarding various business questions can be found here [Deep_Analysis](01_Deep_Analysis.sql).
An interactive Tableau dashboard used to report and explore discount trends can be found here [Interactive Dashboard](https://public.tableau.com/app/profile/nancy.coronel/viz/DiscountIsATrap/ExecutiveSummary3).

# Data Structure & Initial Checks Dataset Structure and ERD (Entity Relationship Diagram)
Caze Retail database structure as seen below consists of four tables - 
- Orders with a total of 50K rows and 24,928 unique orders.
- Products with 1862 rows and 1844 unique products.
- Customers  3964 rows and unique customers.
- Location with 362 rows.
A description of the table is as follows:

<img width="522" height="610" alt="Untitled (1)" src="https://github.com/user-attachments/assets/5ab262cb-701e-4624-bd1a-a67ee830ac71" />

# Executive Summary
### Overview of Findings
Once order discounts exceed 30%, profit margins begin to decline across 2020-2023, a pattern most pronounced in Office Supplies (3.3%) and Technology (16.4%). Discounts of 31-50% sharply begin to produce negative margins in both categories, while Furniture is the exception, discount sensitive above 20% with margins at barely 5.7%. Also noticing that higher discounts do not generally bring larger sales: the biggest sales cluster at low to moderate discount levels at 20 or below discount, so deeper discounts reduce profit per order without enough extra revenue to offset it. From all categories Technology can tolerate deeper discounts than the others before margins soon turn negative. The sections below explore the contributing factors and highlight opportunities for discount improvement. The overview page of the Caze Retail dashboard is shown below, with more examples throughout the report. The full interactive dashboard can be seen here.

<img width="885" height="262" alt="20percent" src="https://github.com/user-attachments/assets/57985896-eaf9-4f63-956a-e8acbc609af3" />

# Insights Deep Dive
### Weighted Average Discount
1. Orders with discounts less than or equal to 20% have healthy positive margins.
2. Discounts 20% or below bring in more sales.
  - Orders with 1-20% discounts generated the highest sales ($5.06M) at a healthy 18% margin and a $533 AOV. This suggests modest discounts can drive sales without losing money.
  - Orders with 0% discounts generated the second highest total sales ($3.9M) but the most orders at (9,791), and the highest margin (29%). Suggesting orders at no discount already drive high sales with the best margins with no need of discounting.
3. Discounts rise, margins drop.
  - Orders with 21-50% discounts generated less in sales ($1.09M -$1.36M) on fewer orders (1,491-2,494), even though AOV is higher ($546-$729). Margins fell from 1.2% at 21-30% to -22% at 31-50%. Suggesting that the company is selling more or higher end products but is not seeing returns.
4. Discounts over 50% hurt the entire business.
  - Across all orders with discounts over 50%, not only brought in the least total sales of $0.28M but lost the most amount of profit than any discount group of about -$275K, a -97% margin.
5. This suggests discounts up to 20% are safe, while discounts above 30% slowly start to cost more in margin than they bring in sales.

### Sales Performance
1. Orders with discounts of 20% or less see higher sales.
  - Orders with discounts 1-20% show largest total sales at $5.06M
  - Orders with discounts at 0% see $3.9M in sales
2. Office supplies show the largest total of sales at $1.89M, order count (8537) and order value ($221) while receiving 0% discount suggesting that Office supplies orders with no discount see larger volume and order value already.
  - Compared to receiving 31-50% discount with the company saw the worst performance in sales ($30.6K), order value ($77) and volume (1,779) across Office Supplies.

### AOV
1. Order value increases as discounts go up.
  - Overall orders receiving discounts of 31-50% saw the largest order value of $729.
  - Overall orders with discounts greater than 50% saw a large drop in order value at $176.
2. Across all orders with 0% discounts, they bring in most orders at moderate order value $399.
3. Overall discounts of 31-50% result in larger order value ($743).
  - Technology has the largest order value ($869) for orders getting discounts at 31-50% despite having less orders placed of only 602.
  - Overall orders with discount 31-50% have a negative margin of -22% despite having the largest AOV ($729), suggesting that this range of discount results in purchases of higher value at margin cost.
    - Technology has the largest order value of $869 while having margins as low as -13%.
    - Furniture has largest order value of $556 while margins fell at -34.1%.

### Orders Performance:
1. Discounts less than or equal to 20% show higher order volume (0%:9791 & 1-20%:9479) despite sales and order value being lower than higher discount groups at (0: $400 & 1-20%: 533) suggesting that sales are being driven by orders with no discounts.
2. Office Supplies accounts for the largest share of orders at 20% or less discount at (15K) with about 80% of its orders falling within this discount range.

### Margin Performance:
1. Orders with discounts of 20% or less keep healthy margins. 
  - Majority of orders with discounts below 20% have high sales that progressively decrease both in sales and margins past the 20% decrease.
2. One order generated the highest sales at $84K with 0% discount at a healthy 26% margin.
3. Orders with discounts as high as 80% had margins as low as −278%, indicating substantial losses relative to sales.
4. Technology gained the most profit at 0% discount at $605K and margins (32%) despite having the least orders at 3,304
5. Office supplies orders receiving over 50% discount have the worst margins at -108% costing the business a big loss at -$182K.

<img width="1133" height="311" alt="category discount" src="https://github.com/user-attachments/assets/5b6fbf29-4b38-41a5-b3a6-c3665b8ef824" />

### Hidden Assets:
1. Not all sales and orders are driven by high discounts. Office supplies and Technology have the most sales at 0% discount while maintaining margins up to  33%. 
  - Technology 3D systems cube printer, 2nd Generation, Magenta holds no discount and high sales at $39K while maintaining a healthy 26% margin.

<img width="1120" height="359" alt="0percent" src="https://github.com/user-attachments/assets/45aa54bd-2ef7-4af4-b37a-c081fefa8913" />

### Sweet Discount Spot:
1. Products at a 20% discount show a wide range of margins, from 38% to -20%, so some moderately discounted products still lose money.

<img width="1120" height="359" alt="range" src="https://github.com/user-attachments/assets/61c34a64-ff15-42fb-b0cd-b116e338f4a2" />

# Recommendations:
Based on the uncovered insights, here are actionable points that the Caze Retail Company can take away from the analysis.

1. Sales: Keep standard discounts at or under 20%. That range drives your biggest sales ($5.06M) with healthy margins.
2. AOV: Don’t use discounts above 20% to lift order size. Orders at 21-50% are bigger (546-729), but they lose margin.
3. Orders: Discounts above 20% don’t bring more orders. Volume is highest at 0% and 1-20% (9,791 and 9,479) and falls to 1,491-2,494 above that.
4. Margin trends: Stop discounts over 50% and require approval above 30%. The 50%+ group loses about $275K on only $0.28M in sales.
5. Weighted discount: Set 20% as the default limit, with Technology allowed up to 30% since it holds its margins. Keep Furniture and Office Supplies at 20%.

# Limitations:

1. Limited customer behavior insights: The analysis didn't explain why customers purchased more or whether discounts influenced repeat purchases.

2. No unit price or cost data for products discounted above 20%, so I can’t tell whether low margins come from the discount or from products that were already low margin.

# Next Steps:
1. Look into which orders have negative profit margins and which products they carry the most, then do a price review on those products. They may be low priced, high cost items that are being given high discounts on top of already being unprofitable. Then look into how much of each product is sold to see whether these low priced, unprofitable items are driving orders but not bringing in enough sales to justify the impact.
