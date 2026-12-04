# Midterm Practical Exam — Variant 8 (One Load Balancer, Two Services: Path-Based Routing)

- **Student name: Sar Vichada**
- **Student ID: e20220514**
- **Learner Lab user name: user5623185=SAR_VICHADA**
- **Date completed: 04 December 2026**

## 1. Custom VPC & Routing

![route-vpc subnets and public route table](images/01-route-vpc-subnets.png)

## 2. Security Group Chaining

![svc-sg allows HTTP from edge-sg only](images/02-svc-sg-inbound.png)

## 3. Target Groups & Health Checks

![site-tg targets and api-tg health check](images/03-site-api-targets.png)

## 4. Listener Rules

![route-alb listener rules](images/04-listener-rules.png)

## 5. Routing Tests

![Site page through the ALB](images/05-browser-site-root.png)
![API JSON through the ALB](images/06-browser-api-json.png)
![Fixed 403 response for /admin](images/07-browser-admin-403.png)

## 6. No Direct Access

![Direct public IP times out](images/08-direct-ip-blocked.png)

## 7. README Question

**Why `/api/health` and not `/` for api-tg (1–3 sentences):**
**Answer:** api-1 has no index.html, so a health check on `/` does not get a 200 OK and the target becomes Unhealthy. `/api/health` is a real file on api-1 that returns OK, so the target stays Healthy.

## Clean-Up Confirmation

- [x] `route-alb`, `site-tg`, `api-tg`, `site-a`, `site-b`, `api-1`, `svc-sg`, `edge-sg`, `route-igw`, and `route-vpc` deleted.
