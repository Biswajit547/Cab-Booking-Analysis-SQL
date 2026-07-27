# 🚕 Cab Booking Analysis — SQL Project

A SQL-based data analysis project exploring customer behavior, driver performance, revenue trends, and operational efficiency for a cab booking service, using a relational database built from scratch.

---

## 📋 Project Overview

This project simulates a cab booking system's backend database and answers 15 real-world business questions across 5 categories using SQL queries — covering customer retention, driver performance, revenue metrics, and operational optimization.

---

## 🗂️ Database Schema

The database (`Cab_Booking_System`) consists of 5 related tables:

| Table | Description |
|---|---|
| `Customers` | Customer details (name, phone, email, registration date) |
| `Drivers` | Driver details (name, phone, joining date) |
| `Cabs` | Cab fleet info (type, vehicle number), linked to drivers |
| `Bookings` | Booking records (pickup/dropoff location, time, status) |
| `TripDetails` | Trip-level data (start/end time, distance, fare) |
| `Feedback` | Customer ratings, comments, and cancellation reasons |

All tables are connected via foreign keys (e.g., `Bookings` links to `Customers` and `Cabs`; `TripDetails` and `Feedback` link to `Bookings`).

---

## ❓ Business Questions Answered

### Customer & Booking Analysis
1. Which customers have completed the most bookings, and what does that suggest about their behavior?
2. Which customers cancel more than 30% of their bookings, and why might that be happening?
3. What is the busiest day of the week for bookings, and how can cab availability be optimized around it?

### Driver Performance & Efficiency
4. Which drivers have an average rating below 3.0 in the past three months?
5. Who are the top 5 drivers by longest trip distance, and what does that reveal about their working patterns?
6. Which drivers have a high percentage of canceled trips, and does this indicate unreliability?

### Revenue & Business Metrics
7. What is the total revenue from completed bookings in the last 6 months, and how has it trended?
8. What are the top 3 most frequently traveled routes, and should more cabs be allocated to them?
9. Is there a correlation between driver ratings and the number of trips/earnings?

### Operational Efficiency & Optimization
10. What is the average waiting time (booking time to trip start) by pickup location?
11. What are the most common cancellation reasons from customer feedback?
12. Do shorter trips contribute meaningfully to revenue, and should they be encouraged?

### Comparative & Predictive Analysis
13. How does revenue compare between Sedan and SUV cabs?
14. Which customers are likely to churn, based on their last booking date and ride frequency?
15. Do weekend bookings differ significantly from weekday bookings, suggesting a case for dynamic pricing?

---

## 🛠️ Tech Stack

- **SQL** (MySQL syntax)
- Core concepts used: joins, aggregate functions, window functions, date/time functions, subqueries, CASE statements

---

## ⚙️ How to Run

1. Open the SQL file in MySQL Workbench (or any MySQL-compatible client).
2. Run the script top to bottom — it will:
   - Create the `Cab_Booking_System` database
   - Create and populate all 5 tables
   - Run each analysis query in sequence
3. Review the result sets for each numbered business question in the comments.

---

## 👤 Author

**Biswajit Jena**
