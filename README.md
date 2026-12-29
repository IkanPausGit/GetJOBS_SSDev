
# GetJOBS — v0.5.0

GetJOBS is a web-based job recruitment platform providing job searches, user authentication, profile management and role-based application functionality.

## Features

- Responsive homepage
- Database-driven job listings
- User registration and authentication
- Password hashing and session management
- User profile management
- Role-based access control
- Applicant and employer functionality
- Administrative user management
- User dashboard
- Docker containerization

## Architecture

- API Gateway
- Authentication Microservice
- User Management Microservice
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
git checkout v0.5.0
node scripts/setup-lab.cjs
docker compose --env-file .env.docker up -d --build
```

## Access the Application

Open [http://localhost:3443](http://localhost:3443).

## User Roles

- Applicant
- Employer
- Administrator

## Stop the Application

```powershell
docker compose --env-file .env.docker down
```
