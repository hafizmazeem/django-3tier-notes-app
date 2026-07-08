# Secure 3-Tier Distributed Infrastructure for Django Notes App

## 🚀 Project Overview
I took a monolithic Django web application and engineered a production-ready, multi-container microservices infrastructure using Docker Compose. I redesigned the network architecture to decouple the frontend, application backend, and database layer for enhanced security, performance, and scalability.



## 🏗️ Architecture & Engineering Highlights
* **Edge Routing & Proxying:** Configured an **Nginx** reverse proxy to act as the single public gateway (Port 80), isolating internal service architectures.
* **Static Asset Optimization:** Engineered Nginx to bypass the application tier and serve static files directly via shared read-only Docker volumes, drastically minimizing server overhead.
* **Network Isolation & Security:** Designed an isolated virtual bridge network. The **Django application server** and **MySQL 8.0 database** operate entirely within this private network with zero exposed public ports.
* **Build Optimization:** Customized the Python Dockerfile using pure-Python drivers (`PyMySQL`) and integrated custom network timeouts to ensure resilient deployments under constrained network bandwidth.

## 🛠️ Deployment Instructions

1. **Clone this repository:**
   ```bash
   git clone [https://github.com/hafizmazeem/django-3tier-notes-app.git](https://github.com/hafizmazeem/django-3tier-notes-app.git)
   cd django-3tier-notes-app
