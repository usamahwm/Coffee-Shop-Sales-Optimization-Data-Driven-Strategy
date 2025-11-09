# Coffee-Shop-Sales-Optimization-Data-Driven-Strategy
Case study using SQL and Tableau to solve a coffee shop's massive sales volatility and operational inefficiency. Delivers a data-backed plan for leveling daily sales and implementing a staff model perfectly matched to critical transaction peaks.

Project Overview

This project focuses on analyzing sales data from a single coffee shop to identify key performance trends, address operational inefficiencies, and develop three core actionable strategies for maximizing revenue, optimizing the product mix, and enhancing daily sales consistency.

The analysis relies on over 3,500 transactions and uses SQL for data aggregation and Tableau for interactive visualization.

💡 Executive Summary & Core Findings

Analysis of recent sales data reveals a highly concentrated revenue stream, significant daily sales volatility, and predictable hourly peak periods.

Finding

Detail

Impact

Product Dominance

The menu is dominated by Latte and Americano with Milk (over 50% of revenue).

Any stock-out or quality issue with these two items directly jeopardizes over half of the shop's revenue.

High-Value Item

Hot Chocolate holds the highest average revenue per item ($35.99), indicating customers are willing to spend more on this product.

This item is under-leveraged and should be the focus of upsell strategies.

Time & Day Volatility

Sales are heavily skewed, with Tuesday generating disproportionate revenue ($18,168.38). Average daily revenue is low on other days ($294.61).

Success is concentrated, indicating an inconsistent application of successful strategies across the week.


Peak Hours

Three critical daily peaks (10 AM, 11 AM, and 4 PM) demand maximum operational focus.

Staffing must be optimized for these three spikes, not for flat coverage.

📊 Live Dashboard & Visualization

The complete analysis, including detailed charts showing revenue by product, average daily revenue, sales volume by time segment, and peak buying hours, is available in the interactive Tableau dashboard.

[⚠️TABLEAU PUBLIC DASHBOARD LINK HERE: https://public.tableau.com/views/CoffeeSales_17621105078080/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link]

🎯 Strategic Recommendations (Actionable Plan)

The following three strategic pillars were developed to convert data insights into measurable business growth:

1. Product Portfolio Strategy (Focusing the Menu)

Protect the Core: Ensure flawless operational flow for Latte and Americano with Milk, as they are the volume anchors.

Leverage High-Value: Position Hot Chocolate as a premium item with seasonal variations to maximize its high average revenue (Recommendation 1.2).

Rationalize Low-Value: Immediately review or remove Espresso from the main menu. It provides the lowest revenue ($2,690.28 total) and its removal simplifies operations during peak times (Recommendation 1.2).

2. Revenue Maximization (Leveling Sales Volatility)

Targeted Day-Parting: Use product preferences to stimulate demand on slow days (Mon, Wed, Thu, Fri).

Example: Run a "Double Stamp Day" for Americano with Milk on Wednesdays to leverage its popularity on other days and attract a different volume base (Recommendation 2.1).

Off-Peak Bundles: Introduce fixed-price "Happy Hour Combos" during lulls (2 PM–3 PM and 7 PM–9 PM) to guarantee a minimum spend and reduce "dead hour" resource drain.

3. Operational Efficiency & Staffing (Optimizing Throughput)

Precision Staffing Model: Move away from continuous fixed shifts to a 'Peak Coverage' model. Maximize staffing during the specific 10 AM, 11 AM, and 4 PM spikes.

Mandated Pre-Peak Prep: Stop all non-essential tasks 15 minutes before peak times (e.g., 3:30 PM for the 4 PM rush) to ensure maximum "Hands on Bar" time and minimize customer wait times (Recommendation 3.2).

💻 SQL Query Snippets

(Full SQL script available in coffee_sales_queries.sql)


