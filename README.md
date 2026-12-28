
# GetJOBS — v0.3.0

GetJOBS is a web-based job recruitment platform that provides database-driven job listings and search functionality.

## Features

- Responsive homepage
- MySQL database integration
- Database-driven job listings
- Job search API
- Database connection health check
- Parameterized database queries
- Docker containerization

## Technology Stack

| Component | Technology |
|-----------|------------|
| Frontend | HTML, CSS, JavaScript |
| Backend | Node.js, Express.js |
| Database | MySQL |
| Containerization | Docker, Docker Compose |

## Prerequisites

- Git
- Node.js
- Docker Desktop

## Installation

```powershell
git clone https://github.com/IkanPausGit/GetJOBS_SSDev.git
cd GetJOBS
git checkout v0.3.0
node scripts/setup-lab.cjs
docker compose --env-file .env.docker up -d --build
```

Verify container status:

```powershell
docker compose --env-file .env.docker ps
```

## Access the Application

Open [http://localhost:3443](http://localhost:3443).

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /api/jobs | Retrieve and search jobs |
| GET | /api/health | Check database connectivity |

## Stop the Application

```powershell
docker compose --env-file .env.docker down
```
