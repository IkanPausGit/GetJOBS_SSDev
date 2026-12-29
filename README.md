
# GetJOBS — v0.4.0

GetJOBS is a web-based job recruitment platform supporting database-driven job searches, user registration and authentication.

## Features

- Responsive homepage
- Database-driven job listings
- Job search functionality
- User registration
- User login and logout
- Authentication microservice
- Password hashing using bcrypt
- Session management
- Docker containerization

## Architecture

- API Gateway
- Authentication Microservice
- MySQL Database

## Technology Stack

| Component | Technology |
|-----------|------------|
| Frontend | HTML, CSS, JavaScript |
| Backend | Node.js, Express.js |
| Database | MySQL |
| Authentication | bcrypt, Session Cookies |
| Containerization | Docker, Docker Compose |

## Prerequisites

- Git
- Node.js
- Docker Desktop

## Installation

```powershell
git clone https://github.com/IkanPausGit/GetJOBS_SSDev.git
cd GetJOBS
git checkout v0.4.0
node scripts/setup-lab.cjs
docker compose --env-file .env.docker up -d --build
```

## Access the Application

Open [http://localhost:3443](http://localhost:3443).

## Stop the Application

```powershell
docker compose --env-file .env.docker down
```
