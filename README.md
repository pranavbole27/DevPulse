# 🚀 DevPulse - Full-Stack Spring Boot Blogging Application

Developed by **Pranav Bole**

[![Java](https://img.shields.io/badge/Java-17-orange.svg)](https://www.oracle.com/java/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.3.2-brightgreen.svg)](https://spring.io/projects/spring-boot)
[![Security](https://img.shields.io/badge/Spring%20Security-6.3-blue.svg)](https://spring.io/projects/spring-security)
[![Thymeleaf](https://img.shields.io/badge/Thymeleaf-3.1-green.svg)](https://www.thymeleaf.org/)
[![Docker](https://img.shields.io/badge/Docker-Ready-blue.svg)](https://www.docker.com/)
[![License](https://img.shields.io/badge/License-MIT-purple.svg)](LICENSE)

---

## 📌 Project Overview

**DevPulse** is a modern, responsive full-stack micro-blogging application built using **Java 17**, **Spring Boot 3.3.2**, **Spring Security**, **Spring Data JPA**, and **Thymeleaf**. It offers user authentication, real-time post publication, a dynamic community feed, and an embedded H2 database console for administration.

The project is fully containerized with **Docker**, configured for **Kubernetes** deployments, and includes **Infrastructure as Code (IaC)** via **AWS EKS Terraform** modules.

---

## 🛠️ Tech Stack & Architecture

| Layer | Technologies Used |
| :--- | :--- |
| **Backend Framework** | Java 17, Spring Boot 3.3.2, Spring MVC |
| **Security & Auth** | Spring Security 6.3 (BCrypt Password Encoding, Form Authentication) |
| **Persistence & Database** | Spring Data JPA, Hibernate ORM, H2 In-Memory Database |
| **Frontend & UI** | Thymeleaf Templating Engine, HTML5, Modern CSS3 (Gradients, Glassmorphism), Bootstrap 5.3 |
| **Build & CI/CD** | Apache Maven, Jenkins Pipelines (`Jenkinsfile`) |
| **Containerization** | Docker (Alpine JDK 17 Runtime) |
| **Cloud & DevOps** | Kubernetes (`deployment-service.yml`), AWS EKS Terraform Scripts (`EKS_Terraform/`) |

---

## ✨ Key Features

1. **User Authentication & Authorization**:
   - Registration with duplicate username detection.
   - Secure login powered by Spring Security and BCrypt hashing.
   - Session management and authenticated route protection.

2. **Blogging Feed & Interaction**:
   - Add new posts with immediate feed updates.
   - View community posts showing author metadata.
   - Explore trending topics and hashtag sections.

3. **Developer & Operations Tools**:
   - In-memory H2 Console for DB inspection (`/h2-console`).
   - Production Docker container setup.
   - Kubernetes LoadBalancer service definition.
   - Automated Terraform scripts for AWS EKS provisioning.

---

## 💻 Prerequisites & Local Setup

### Prerequisites
- **JDK 17** or higher installed.
- **Apache Maven 3.8+** (or included Maven Wrapper `mvnw`).
- **Docker** (optional, for containerized running).

### Running Locally with Maven

1. **Clone or navigate to the repository directory**:
   ```bash
   cd FullStack-Blogging-App-main
   ```

2. **Build the application**:
   ```bash
   ./mvnw clean package
   ```
   *(Or `mvn clean package` if global Maven is installed)*

3. **Run the Spring Boot application**:
   ```bash
   ./mvnw spring-boot:run
   ```

4. **Access the application**:
   - **Web UI**: Open your browser at `http://localhost:8080`
   - **H2 DB Console**: Navigate to `http://localhost:8080/h2-console`
     - **JDBC URL**: `jdbc:h2:mem:twitterapp`
     - **Username**: `sa`
     - **Password**: `password`

---

## 🐳 Running with Docker

1. **Build the Docker Image**:
   ```bash
   docker build -t pranavbole/bloggingapp:latest .
   ```

2. **Run the Container**:
   ```bash
   docker run -p 8080:8080 --name bloggingapp pranavbole/bloggingapp:latest
   ```

3. Open `http://localhost:8080` in your web browser.

---

## ☸️ Kubernetes & Cloud Deployment

### Kubernetes Deployment
Apply the manifest to deploy 2 replicas behind a LoadBalancer service:
```bash
kubectl apply -f deployment-service.yml
```

### AWS EKS via Terraform
Provision an AWS EKS Cluster in region `ap-south-1`:
```bash
cd EKS_Terraform
terraform init
terraform plan
terraform apply
```

---

## 📤 How to Push This Repository to GitHub Under Your Name

To publish this project under your personal GitHub profile (**Pranav Bole**):

1. **Initialize Git Repository**:
   ```bash
   git init
   ```

2. **Set Your Git Signature**:
   ```bash
   git config user.name "Pranav Bole"
   git config user.email "your-email@example.com"
   ```

3. **Stage and Commit Files**:
   ```bash
   git add .
   git commit -m "Initial commit: DevPulse Spring Boot Blogging App by Pranav Bole"
   ```

4. **Link to GitHub Remote**:
   - Go to GitHub and create a new repository (e.g., `devpulse-blog` or `blogging-app`).
   - Run:
     ```bash
     git remote add origin https://github.com/<your-github-username>/devpulse-blog.git
     git branch -M main
     git push -u origin main
     ```

---

## 🌐 100% Free Live Deployment Guide

You can host this full-stack application live on the web for **FREE** using the following cloud platforms:

### Option 1: Deploying on Render.com (Recommended)
1. Push your repository to GitHub.
2. Sign up at [Render.com](https://render.com/).
3. Click **New +** -> **Web Service**.
4. Connect your GitHub repository.
5. Select **Docker** as the environment (Render will automatically detect the `Dockerfile`).
6. Click **Create Web Service**. Your application will be live with a free SSL certificate!

### Option 2: Deploying on Koyeb
1. Create a free account at [Koyeb.com](https://www.koyeb.com/).
2. Click **Create App** -> **GitHub**.
3. Select your repository and choose **Dockerfile**.
4. Set port to `8080` and deploy.

### Persistent Database Option (Free PostgreSQL)
If you want persistent storage instead of the default H2 in-memory database:
- Create a free PostgreSQL instance on **[Neon.tech](https://neon.tech/)** or **[Supabase.com](https://supabase.com/)**.
- Update `application.properties` with your database credentials:
  ```properties
  spring.datasource.url=jdbc:postgresql://<your-host>:5432/<dbname>
  spring.datasource.username=<username>
  spring.datasource.password=<password>
  spring.jpa.database-platform=org.hibernate.dialect.PostgreSQLDialect
  ```

---

## 📄 License & Attribution

Developed & Maintained by **Pranav Bole** © 2026. All rights reserved.
