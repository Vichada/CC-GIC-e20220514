# Cloud Lab 9 Submission — Amazon ECS

- **Student name:** Sar Vichada
- **Student ID:** e20220514
- **Learner Lab user name:** user5623185=SAR_VICHADA
- **Build environment used:** EC2 instance
- **Date completed:** 12 December 2026

---

## 1. Image in ECR

![ECR repository with the latest image](images/01-ecr-image.png)

## 2. Target group health

![Two healthy targets](images/02-target-health.png)

## 3. ECS service

![ecs-demo-service with 2 running tasks](images/03-ecs-service.png)

## 4. Load balancer

![ecs-demo-alb details](images/04-load-balancer.png)

## 5–6. Application in two Availability Zones

![Zone us-east-1a](images/05-app-zone-a.png)

![Zone us-east-1b](images/06-app-zone-b.png)

## Application files

- [app/app.py](app/app.py)
- [app/Dockerfile](app/Dockerfile)

---

## Questions

1. **Put these in the order they happen and say what each does: `docker push`, `docker build`, `docker login`, `docker tag`.**

   > **Answer:**
   >
   > 1. `docker login`: signs in to ECR so I am allowed to upload.
   > 2. `docker build`: creates the image from the Dockerfile.
   > 3. `docker tag`: gives the image a name with the ECR repository address.
   > 4. `docker push`: uploads the image to ECR.

2. **What is the difference between the ECR repository, the ECS task definition, a task and the ECS service?**

   > **Answer:**
   >
   > - **Repository:** the place in ECR that stores the image.
   > - **Task definition:** the recipe. It says which image, CPU, memory, port and roles to use.
   > - **Task:** one running copy of the task definition.
   > - **Service:** keeps the wanted number of tasks running (here, 2) and connects them to the load balancer.

3. **`ecs-task-sg` allows port 5000 only from `alb-sg`. What would happen if you opened `http://<task-public-IP>:5000` directly in your browser? Why is this rule safer than allowing port 5000 from anywhere?**

   > **Answer:**
   >
   > The page would not load and the browser would time out, because my computer is not allowed by `ecs-task-sg`. This is safer because users can only reach the containers through the load balancer. Nobody on the internet can connect to them directly.

4. **Why must the target group use the target type IP addresses for Fargate tasks?**

   > **Answer:**
   >
   > With Fargate, we do not manage any EC2 instance to register. Each task gets its own network interface and IP address, so the load balancer sends requests to that IP.

5. **Stop one of the two tasks in the console (optional). What does the service do, and why?**

   > **Answer:**
   >
   > The service starts a new task, because the desired number is 2 and only 1 is running. The new task is added to the target group automatically.

## Problems and how I solved them (optional)

- Cloud9 was not available in my account, so I used an EC2 instance with Docker to build the image.

## Clean up

- [x] ECS service and cluster deleted.
- [x] Load balancer and target group deleted.
- [x] Cloud9 environment (or EC2 build instance) deleted.
- [x] ECR repository deleted.
- [x] Security groups `ecs-task-sg` and `alb-sg` deleted.
