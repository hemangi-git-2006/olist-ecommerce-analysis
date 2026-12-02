# Olist E-Commerce Customer Satisfaction & Business Analysis

## Project Overview

This project analyses the Olist Brazilian E-Commerce dataset to understand why customers may be dissatisfied with their shopping experience and identify business areas that could be improved.

Using PostgreSQL, SQL, and Power BI, I analysed customer reviews, order performance, delivery operations, and product and seller performance.

The project includes four interactive Power BI dashboards designed to explore business performance and investigate factors associated with customer dissatisfaction.

## Business Problem

The business wanted to understand:

**Why are customers dissatisfied with their shopping experience, and what factors are associated with low customer ratings?**

Customer satisfaction is important for an e-commerce business because poor experiences may affect customer trust, future purchases, and business performance.

The objective of this project was to analyse historical order and review data to identify dissatisfaction patterns and investigate potential contributing factors.

## Key Business Questions

- What percentage of customers gave low review scores?
- How are customer ratings distributed?
- Is late delivery associated with lower customer satisfaction?
- How do delivery duration and order cancellations relate to customer experience?
- Which product categories and sellers contribute the most sales?
- Which business areas should be investigated to improve customer satisfaction?

## Tools & Technologies

- **PostgreSQL** – Database management and data analysis
- **SQL** – Data exploration, joins, aggregations, CTEs, and business analysis
- **Power BI** – Interactive dashboard development
- **DAX** – Measures and calculated columns
- **Power Query** – Data preparation and transformation

## Project Workflow

1. Collected the Olist Brazilian E-Commerce dataset.
2. Imported the dataset into PostgreSQL.
3. Cleaned and explored the data using SQL.
4. Analysed customer reviews, sales, delivery performance, and seller and product category performance.
5. Connected PostgreSQL tables to Power BI.
6. Created relationships between tables and developed DAX measures.
7. Built four interactive dashboards to communicate the findings.

## Power BI Dashboards

### 1. Executive Overview

Provides an overview of business performance through key metrics and trends.

**Analysis includes:**
- Total orders
- Total revenue
- Total customers
- Average order value
- Freight value
- Monthly revenue and order trends
- Order status distribution
- Revenue by customer state

### 2. Customer Satisfaction

Focuses on customer reviews and dissatisfaction patterns.

**Analysis includes:**
- Total reviews
- Average review score
- Positive and negative reviews
- Review score distribution
- Monthly average ratings
- Customer satisfaction patterns

### 3. Delivery & Operations

Investigates delivery performance and operational issues that may affect customer experience.

**Analysis includes:**
- Delivered orders
- Late orders
- Late delivery percentage
- Average delivery days
- Cancelled orders
- Delivery performance trends
- Delivery time and customer rating analysis

### 4. Product & Seller Performance

Explores product category and seller performance.

**Analysis includes:**
- Product category revenue
- Top sellers by revenue
- Top sellers by order volume
- Freight value by product category

## Key Insights

- The dataset contains **99,441 orders**.
- The average customer review score was approximately **4.09 out of 5**.
- Approximately **14.69% of reviews** had a score of 1 or 2.
- Orders delivered late had an average review score of **2.57**.
- Orders delivered on time had an average review score of **4.29**.

### Key Finding

Late-delivery orders had substantially lower average review scores than on-time orders.

This indicates a strong association between delivery delays and lower customer satisfaction in the analysed data. Delivery performance is therefore an important area for further investigation.

These findings show an association and do not establish that delivery delays were the only cause of customer dissatisfaction.

## Business Value

This project helps demonstrate how data analysis can support business decision-making by:

- Identifying customer dissatisfaction patterns
- Monitoring customer review performance
- Investigating delivery-related customer experience issues
- Understanding sales and order trends
- Identifying high-performing product categories and sellers
- Supporting data-driven operational improvements

## Dataset

**Olist Brazilian E-Commerce Public Dataset**

The dataset contains information about orders, customers, order items, payments, reviews, products, sellers, and delivery operations.

Dataset source: [Olist Brazilian E-Commerce Dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Project Files

- Power BI report (`.pbix`)
- SQL analysis queries (`.sql`)
- Dashboard screenshots

## Limitations

- The dataset contains historical e-commerce data from 2016–2018.
- Customer reviews may reflect multiple aspects of an order experience.
- The dataset does not include complete cost and expense information, so true business profit cannot be calculated.
- The analysis identifies associations and patterns but does not prove causation.

## Conclusion

This project demonstrates the use of SQL and Power BI to investigate a real-world e-commerce business problem.

By analysing customer reviews, delivery performance, and business operations, the project highlights areas that may help the company better understand customer dissatisfaction and improve the overall shopping experience.
