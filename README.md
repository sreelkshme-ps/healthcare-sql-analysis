# 🏥 Healthcare Data Analysis — SQL Project

## 📌 Project Overview
This project performs end-to-end data analysis on a healthcare dataset 
using MySQL. It covers data cleaning, exploration, and business analysis 
to extract meaningful insights about patients, hospitals, and billing.

## 🛠️ Tools Used
- MySQL Workbench
- SQL (MySQL)

## 📂 Dataset
- Source: [Kaggle - Healthcare Dataset by prasad22](https://www.kaggle.com/datasets/prasad22/healthcare-dataset)
- Size: 55,500 rows, 15 columns

## 🧹 Data Cleaning
- Fixed inconsistent name capitalization using CONCAT, UPPER, LOWER
- Identified and removed duplicate records
- Validated age ranges and checked for NULL values

## 📊 Business Analysis Queries
| # | Analysis | Key Finding |
|---|---|---|
| 1 | Most Common Medical Conditions | Diabetes is #1 with 9,042 patients |
| 2 | Avg Billing by Condition | Obesity has highest avg billing at $25,794 |
| 3 | Admission Type Breakdown | Elective (33.6%), Urgent (33.5%), Emergency (32.9%) |
| 4 | Insurance Provider Analysis | Cigna covers most patients (10,927) |
| 5 | Age Group Analysis | Above 65 is the largest patient group |
| 6 | Gender Analysis | Almost equal split — Female 50%, Male 50% |
| 7 | Top Hospitals by Volume | LLC Smith leads with 44 patients |

## 📁 Files
- `healthcare_analysis.sql` — All SQL queries used in this project
