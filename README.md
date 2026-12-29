
# GetJOBS — v0.7.0

GetJOBS is a web-based recruitment platform supporting job vacancy management, job applications, resume uploads and application document management.

## Features

- User registration and authentication
- User profile management
- Role-based access control
- Job listing and search
- Job vacancy management
- Job application submission
- Application status tracking
- Resume upload and replacement
- Resume download and deletion
- Application document attachments
- PDF file size restrictions
- Authorized recruiter access to application documents

## Architecture

- API Gateway
- Authentication Microservice
- User Management Microservice
- Recruitment Microservice
- File Management Microservice
- MySQL Database

## Technology Stack

| Component | Technology |
|-----------|------------|
| Frontend | HTML, CSS, JavaScript |
| Backend | Node.js, Express.js |
| Database | MySQL |
| File Management | Node.js File System |
| Containerization | Docker, Docker Compose |

## Prerequisites

- Git
- Node.js
- Docker Desktop

## Installation

```powershell
git clone https://github.com/IkanPausGit/GetJOBS_SSDev.git
cd GetJOBS
git checkout v0.7.0
node scripts/setup-lab.cjs
docker compose --env-file .env.docker up -d --build
```

## Access the Application

Open [http://localhost:3000](http://localhost:3000).

## Docker Management

```powershell
docker compose --env-file .env.docker ps
docker compose --env-file .env.docker logs -f
```

## Stop the Application

```powershell
docker compose --env-file .env.docker down
```
