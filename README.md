# Greenplum SQL Performance Optimization

## Project Overview

This project demonstrates SQL query performance analysis and optimization techniques in a Greenplum distributed database environment.

The goal is to analyze an inefficient analytical query, identify potential performance bottlenecks, implement an optimized SQL solution, and compare execution plans.

All data used in this project is synthetic.

## Technologies

- Greenplum Database
- PostgreSQL SQL
- SQL Query Optimization
- EXPLAIN ANALYZE
- Data Aggregation
- ETL and Data Transformation

## Dataset

The project uses a simulated e-commerce database consisting of three tables:

| Table | Description |
|---|---|
| customers | Customer information |
| orders | Customer orders |
| order_items | Products included in orders |

The test dataset contains approximately:

- 100,000 customers
- 1,000,000 orders
- 3,000,000 order items

## Business Task

Calculate the following metrics for each customer:

- Number of completed orders
- Total revenue

The reporting period is January 2025.

## Optimization Approach

The original SQL query contains several patterns that can negatively affect query performance:

1. A correlated subquery for calculating order revenue.
2. A function applied to the date column in the filtering condition.
3. Repeated access to the order items table.

The optimized query introduces:

1. Pre-aggregation of order items.
2. A date range filter instead of applying a function to the date column.
3. A simplified join and aggregation structure.

## Performance Analysis

Both queries are analyzed using EXPLAIN ANALYZE.

The following metrics are compared:

- Total execution time
- Scan operations
- Redistribute Motion operations
- Broadcast Motion operations
- Join strategy
- Data volume processed

## Data Validation

The results of both queries are compared using EXCEPT to ensure that the optimization does not change the business logic or output data.

## Key Skills Demonstrated

- Writing complex SQL queries
- Greenplum database development
- SQL query optimization
- Distributed query execution analysis
- Data aggregation and transformation
- Query result validation
- Analytical database development

## Conclusion

This project demonstrates a practical approach to SQL performance optimization in a distributed database environment.

The optimization results are measured using execution plans and actual query execution statistics.
