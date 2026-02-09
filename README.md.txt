# SQL-Based Fraud Pattern Analysis on Online Review Data

## Business Problem
Online review platforms are vulnerable to fraudulent and abusive behavior, including fake reviews, review farms, and coordinated activity. Identifying such behavior is critical to maintaining platform integrity and consumer trust.

## Objective
To analyze review data using SQL and identify suspicious behavioral patterns that may indicate fraudulent activity.

## Dataset
Simulated online review data containing reviewer activity, timestamps, ratings, IP addresses, and account creation dates. The dataset was designed to reflect common abuse scenarios observed on large-scale consumer platforms.

## Approach
Multiple SQL queries were developed to identify key fraud signals:
- High-frequency review activity within short time windows
- Unusually high total review volume per user
- Shared IP address usage across multiple accounts
- Consistent extreme rating behavior
- Newly created accounts exhibiting high activity shortly after signup

Thresholds were adjusted dynamically based on data volume, reflecting real-world fraud analysis practices.

## Key Findings
- Identified multiple users exhibiting unusually high review velocity within a single day.
- Detected shared IP addresses across multiple reviewer accounts, suggesting potential coordinated activity.
- Flagged newly created accounts with elevated posting activity shortly after registration.
- Observed users with consistently extreme rating behavior, indicative of promotional or malicious intent.

## Tools & Technologies
- SQL Server (T-SQL)
- SQL Server Management Studio (SSMS)

## Conclusion
This project demonstrates the use of SQL-based analytics to detect potential fraud and abuse on online platforms through interpretable, rule-driven signals. The findings can be used to support investigation workflows and inform mitigation strategies.