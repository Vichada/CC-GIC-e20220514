# Cloud Lab 8 Submission — Cost Estimation

- **Student name: Sar Vichada**
- **Student ID: e20220514**
- **Date completed: 11 December 2026**
- **Public estimate link:** https://calculator.aws/#/estimate?id=8af9734b69d6b81fd913f6b222aff66f720fa18d
- **CSV export:** [estimate.csv](estimate.csv)

---

## 1. Services added

![My Estimate with three services](images/01-services-added.png)

## 2. Load balancer configuration

![Elastic Load Balancing configuration](images/02-load-balancer.png)

## 3. EC2 configuration

![EC2 configuration](images/03-ec2.png)

## 4. Cost summary

![Estimate summary](images/04-summary.png)

| Service | Monthly cost (USD) | 12-month cost (USD) |
|---|---:|---:|
| Elastic Load Balancing | 51.47 | 617.64 |
| Amazon EC2 | 32.19 | 386.28 |
| Amazon RDS for MySQL | 285.07 | 3,420.84 |
| **Total** | **368.73** | **4,424.76** |
 
## 5. CSV export
 
![CSV export](images/05-csv-export.png)
 
## 6. Shared link
 
![Share dialog](images/06-share-link.png)
 
---
 
## Questions
 
1. **Which service costs the most in your estimate? Give one reason from its configuration.**
 
   **Answer:** Amazon RDS for MySQL costs the most (285.07 USD per month). It uses Multi-AZ,
   so AWS runs a second standby database in another Availability Zone. I pay for
   two db.m6g.large instances instead of one.
 
2. **Change the RDS deployment from Multi-AZ to Single-AZ (do not save it in your shared estimate). How does the RDS cost change, and what do you lose by choosing Single-AZ?**
 
   **Answer:** The cost goes down from 285.07 USD to SINGLE_AZ_MONTHLY USD per month, because
   there is no standby database. But I lose high availability. If the database or
   its Availability Zone fails, there is no backup database to take over, so the
   application goes down.
 
3. **The EC2 workload uses Daily spike traffic (1 instance, 2 at peak). Why is this cheaper than running 2 instances all the time?**
 
   **Answer:** With On-Demand, I only pay for the hours an instance runs. The second instance
   only runs during peak hours on weekdays. Running 2 instances all the time means
   paying for the second one 24/7, even when it is not needed.
 
4. **Why is it useful to estimate the cost of an architecture before deploying it?**
 
   **Answer:** shows the cost before I spend any money, so I can check my budget and avoid
   surprise bills. I can also compare options and pick a cheaper design that still
   works.
 
