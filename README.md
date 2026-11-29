# Project 2 — Inventory API

A containerized REST API for inventory management, built with Python Flask and PostgreSQL, running inside Docker containers.

This is my second hands-on DevOps project. The goal was to build a full-stack application and package it so it runs exactly the same on any machine using a single command, while practicing real Git workflows.


![Inventory API](https://raw.githubusercontent.com/jlm-world/devops1.2-inventoryapi/main/ss/api.png)

Inventory API returning live JSON data.

![Docker Containers](https://raw.githubusercontent.com/jlm-world/devops1.2-inventoryapi/main/ss/docker.png)
=======
<img src="sshots/api.png" width="520" alt="Inventory API returning JSON data" />

Inventory API returning live JSON data.

<img src="sshots/docker.png" width="820" alt="Docker containers running" />

Docker containers running locally.

<img src="sshots/test.png" width="820" alt="Automated tests passing" />
>>>>>>> bedd64c80dc8536775c4eea9f7fe3bc4ede37191

Docker containers running locally.

![Automated Tests](https://raw.githubusercontent.com/jlm-world/devops1.2-inventoryapi/main/ss/test.png)


All automated tests passing. 

## Overview

- **Infrastructure:** Docker, Docker Compose
- **Application:** Python 3.10, Flask (REST API, Full CRUD)
- **Database:** PostgreSQL 16, running in a container
- **Testing:** Pytest, automated via Makefile
- **Registry:** Docker Hub (`mfraj1/inventory-api:latest`)
- **Security:** `.env` file for database credentials, no secrets stored in code

## How It Works

1. A user sends an HTTP request (GET, POST, PUT, DELETE) to the Flask API on port `5000`.
2. The Flask API uses environment variables from the `.env` file to authenticate with the PostgreSQL container.
3. The PostgreSQL container reads and writes data to a persistent Docker volume.
4. The API returns the JSON response, and the entire stack can be spun up with one command: `docker compose up --build`.

## Project Structure

<<<<<<< HEAD
```text
=======
```
>>>>>>> bedd64c80dc8536775c4eea9f7fe3bc4ede37191
project-2-inventory/
├── sshots/
│   ├── api.png
│   ├── docker.png
│   └── test.png
├── tests/
│   └── test_app.py
├── .env
├── app.py
├── architecture.md
├── docker-compose.yml
├── Dockerfile
├── init.sql
├── Makefile
├── README.md
└── requirements.txt
```

## Setup & Run

```bash
# Start the containers
docker compose up --build -d

# Verify the API is running
curl http://localhost:5000/products
```

## Testing

The application includes automated tests to verify the API is running correctly. 

Run the tests using the Makefile:
```bash
make test
```

## Docker Hub

The image is publicly available:

```text
mfraj1/inventory-api:latest
```
Link: [https://hub.docker.com/r/mfraj1/inventory-api](https://hub.docker.com/r/mfraj1/inventory-api)

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/products` | Retrieve all products |
| GET | `/products/<id>` | Retrieve a single product |
| POST | `/products` | Create a new product |
| PUT | `/products/<id>` | Update an existing product |
| DELETE | `/products/<id>` | Delete a product |

## What I Learned

- Containerizing a multi-tier application using Dockerfiles
- Orchestrating multiple containers with Docker Compose
- Managing persistent data using Docker volumes
- Using `.env` files to keep database credentials out of the source code
- Writing automated tests using Pytest and running them via Makefile
- Practicing real-world Git: branching, Pull Requests, and resolving merge conflicts

## Notes

Most of the learning in this project came from debugging Docker networks, fixing Python indentation errors, and figuring out how to run tests inside a container. Fixing those issues made the concepts much clearer than just following a tutorial.

---
Status: Completed
<<<<<<< HEAD
```
=======
>>>>>>> bedd64c80dc8536775c4eea9f7fe3bc4ede37191
