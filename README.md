# Inventory API

<div align="center">

**Containerized Flask REST API with PostgreSQL and Automated CI/CD**

A hands-on DevOps project focused on building, testing, containerizing, and deploying a REST API using Docker, PostgreSQL, GitHub Actions, and AWS EC2.

[Overview](#overview) · [Architecture](#architecture) · [Screenshots](#screenshots) · [Setup](#setup--run) · [API](#api-endpoints) · [CI/CD](#cicd-pipeline)

</div>

---

## Overview

This project is a containerized inventory management REST API built with Flask and PostgreSQL.

I built it to practise backend deployment and DevOps workflows, including Docker containerization, database persistence, automated testing, Docker image publishing, and deployment to an AWS EC2 instance through GitHub Actions.

### Technology Stack

| Component | Technology |
|---|---|
| Language | Python |
| Framework | Flask |
| Database | PostgreSQL 16 |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| Testing | Pytest |
| CI/CD | GitHub Actions |
| Container Registry | Docker Hub |
| Cloud Platform | AWS EC2 |
| Server OS | Amazon Linux 2023 |

---

## Architecture

The application uses Docker Compose to run the Flask API and PostgreSQL database as separate containers.

GitHub Actions automates the build and deployment process whenever changes are pushed to the `main` branch.

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Run Application Check]
    D --> E[Build Docker Image]
    E --> F[Push Image to Docker Hub]
    F --> G[Connect to AWS EC2]
    G --> H[Pull Latest Image]
    H --> I[Docker Compose]
    I --> J[Flask API Container]
    J --> K[PostgreSQL Container]
```

---

## How It Works

1. Flask provides REST API endpoints for managing inventory products.
2. PostgreSQL stores product records.
3. Docker packages the application into a container image.
4. Docker Compose runs the API and database containers together.
5. Pytest is used to test the application.
6. GitHub Actions checks the application, builds the Docker image, and pushes it to Docker Hub.
7. The workflow connects to AWS EC2 and updates the running containers using Docker Compose.

---

## Screenshots

<img src="sshots/api.png" width="520" alt="Inventory API returning JSON data" />

Inventory API returning live JSON data.

<img src="sshots/docker.png" width="820" alt="Docker containers running" />

Docker containers running locally.

<img src="sshots/test.png" width="820" alt="Automated tests passing" />

All automated tests passing.



## Project Structure

```text
project-2-inventory/
├── .github/
│   └── workflows/
│       └── deploy.yml
├── sshots/
│   ├── api.png
│   ├── docker.png
│   └── test.png
├── tests/
│   └── test_app.py
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── init.sql
├── Makefile
├── README.md
├── app.py
└── requirements.txt
```

Local-only files such as `.env`, `venv/`, and `docker-compose.override.yml` are excluded from Git.

---

## Setup & Run

### Prerequisites

- Docker
- Docker Compose
- Git

### Clone the Repository

```bash
git clone https://github.com/jlm-world/devops1.2-inventoryapi.git

cd devops1.2-inventoryapi
```

### Configure Environment Variables

Create a `.env` file in the project directory:

```env
DB_HOST=db
POSTGRES_DB=inventory
POSTGRES_USER=inventory
POSTGRES_PASSWORD=your_password
```

Use your own database password. The `.env` file is excluded from version control.

### Start the Application

```bash
docker compose up -d
```

Check the running containers:

```bash
docker compose ps
```

View application logs:

```bash
docker compose logs -f web
```

The API is available at:

```text
http://localhost:5000
```

---

## API Endpoints

The API supports CRUD operations for inventory products.

| Method | Endpoint | Description |
|---|---|---|
| GET | `/products` | Retrieve all products |
| GET | `/products/<id>` | Retrieve a product by ID |
| POST | `/products` | Create a product |
| PUT | `/products/<id>` | Update a product |
| DELETE | `/products/<id>` | Delete a product |

### Example Requests

Retrieve all products:

```bash
curl http://localhost:5000/products
```

Retrieve a specific product:

```bash
curl http://localhost:5000/products/1
```

---

## Testing

The application was tested locally using Docker Compose and Pytest.

### Run Tests

```bash
pytest
```

### Manual API Testing

The following operations were tested:

| Test | Result |
|---|---|
| Retrieve all products | Passed |
| Retrieve product by ID | Passed |
| Create a product | Passed |
| Update a product | Passed |
| Delete a product | Passed |
| Database persistence after container restart | Passed |
| Pytest application test | Passed |

Database persistence was checked by restarting the containers and verifying that the original product records remained available.

---

## CI/CD Pipeline

GitHub Actions automates the application deployment process.

The workflow is stored in:

```text
.github/workflows/deploy.yml
```

### Pipeline Workflow

| Stage | Action |
|---|---|
| Trigger | Push to `main` |
| Checkout | Retrieves repository code |
| Application Check | Installs dependencies and checks that the Flask app loads |
| Build | Builds the Docker image |
| Publish | Pushes the image to Docker Hub |
| Deploy | Connects to AWS EC2 through SSH |
| Update | Pulls the latest image and restarts containers |

### Docker Hub

The application image is published to:

`mfraj1/inventory-api:latest`

### Deployment Environment

| Component | Configuration |
|---|---|
| Cloud Provider | AWS |
| Compute | EC2 |
| Operating System | Amazon Linux 2023 |
| Container Runtime | Docker |
| Deployment | GitHub Actions over SSH |

---

## Security

- Database configuration is stored in a local `.env` file.
- `.env` is excluded from Git using `.gitignore`.
- GitHub Actions credentials are stored as GitHub repository secrets.
- EC2 access is handled through SSH.
- The application uses separate containers for the API and database.

---

## What I Learned

Through this project, I gained hands-on experience with:

- Building REST APIs using Flask.
- Connecting a Python application to PostgreSQL.
- Containerizing applications with Docker.
- Running multi-container applications with Docker Compose.
- Managing database persistence with Docker volumes.
- Testing application functionality using Pytest.
- Publishing Docker images to Docker Hub.
- Automating deployment with GitHub Actions.
- Deploying containerized applications to AWS EC2.

---

## Project Status

**Completed**

The API, database integration, Docker setup, application tests, Docker Hub publishing, and automated EC2 deployment workflow have been implemented and tested.

This project is part of my hands-on DevOps portfolio.
