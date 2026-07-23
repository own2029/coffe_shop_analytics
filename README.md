# Coffee Shop Sales Data Analytics Using SQL

# 👨‍💻 Author

**Md. Saiful Islam**

- 🎓 MIS Graduate
- 📊 Aspiring Data Analyst
- 💻 SQL | Power BI | Excel | Python
- [Visit My Portfolio](https://datascienceportfol.io/ownmdsaifulislam)
# Pizza Sales Report – Power BI Dashboard

![Home Dashboard](project_img1.png)

## Project Overview

This project demonstrates **SQL-based data analysis** on a Coffee Shop database using MySQL. The objective of the project is to answer key business questions related to sales performance, customer behavior, product demand, market potential, and revenue growth across different cities.

The project uses four manually imported tables: **city, customers, products, and sales**. Primary keys (PK) and foreign keys (FK) were created manually to establish relationships among the tables.

---

## Database Schema

The analysis is based on the following relational database schema:

* **city** — Contains city-level information such as population, estimated rent, and city rank.
* **customers** — Stores customer details and links each customer to a city.
* **products** — Contains coffee product information.
* **sales** — Stores transaction-level sales data including product, customer, date, and total sale amount.

### Entity Relationship Diagram (ERD)
![Home Dashboard](ER%20diagram.png)

The relationships among the tables were manually created using **Primary Keys (PK)** and **Foreign Keys (FK)** in MySQL Workbench.

---

## Analytical Questions Solved

The SQL file contains solutions for the following business questions:

1. **Coffee Consumers Count**

   * Estimate the number of coffee consumers in each city, assuming 25% of the population consumes coffee.

2. **Total Revenue from Coffee Sales**

   * Calculate total revenue generated from coffee sales across all cities in the last quarter of 2023.

3. **Sales Count for Each Product**

   * Determine how many units of each coffee product have been sold.

4. **Average Sales Amount per City**

   * Find the average sales amount per customer in each city.

5. **City Population and Coffee Consumers**

   * Compare city population with estimated coffee consumers and actual customer numbers.

6. **Top Selling Products by City**

   * Identify the top 3 selling products in each city based on sales volume.

7. **Customer Segmentation by City**

   * Count unique customers in each city who purchased coffee products.

8. **Average Sale vs Rent**

   * Compare average sales per customer with average rent per customer in each city.

9. **Monthly Sales Growth**

   * Calculate month-over-month sales growth using **CTEs** and **window functions**.

10. **Market Potential Analysis**

    * Identify the top 3 cities with the highest sales potential based on revenue, rent, customer count, and estimated coffee consumers.

---

## SQL Concepts Used

This project demonstrates a wide range of SQL concepts, including:

* **SELECT statements**
* **JOIN operations** (INNER JOIN)
* **GROUP BY and aggregate functions**
* **Common Table Expressions (CTEs)**
* **Window functions** (LAG, DENSE_RANK)
* **Date functions** (YEAR, MONTH, QUARTER)
* **Type casting**
* **ORDER BY and LIMIT**
* **Subqueries**
* **Primary Key and Foreign Key relationships**

---

## Key Insights

* Estimated coffee consumers vary significantly across cities based on population size.
* Revenue analysis helps identify high-performing cities during the last quarter of 2023.
* Product-level analysis reveals the most popular coffee products.
* Customer segmentation provides insights into city-wise customer engagement.
* Monthly sales growth analysis highlights periods of growth and decline.
* Market potential analysis identifies cities with strong opportunities for business expansion.

---

## How to Run the Project

1. Create the **coffee_shop** database in MySQL.
2. Import the four tables: **city, customers, products, and sales**.
3. Create the necessary **Primary Keys (PK)** and **Foreign Keys (FK)**.
4. Open the provided SQL file in MySQL Workbench.
5. Execute the queries section by section to reproduce the analysis.


## Tools & Technologies

* **MySQL**
* **MySQL Workbench**
* **SQL**
* **Relational Database Management System (RDBMS)**

---

## Conclusion

This project showcases how SQL can be used to transform raw transactional data into meaningful business insights. By solving real-world analytical questions, the project demonstrates practical skills in **data analysis, database management, and business intelligence** using MySQL.

