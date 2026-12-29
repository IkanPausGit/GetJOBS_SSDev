
# GetJOBS — v0.8.0

GetJOBS is a web-based recruitment platform featuring job management, applicant recruitment, document management and administrative audit monitoring.

## Features

### General

- User registration and authentication
- User profile management
- Role-based access control
- Session management
- Job listing and search

### Applicant

- Browse available job vacancies
- Submit job applications
- Upload and manage resumes
- Attach application documents
- Track application status

### Employer

- Create and manage job vacancies
- Review received applications
- Access authorized application documents
- Update application status

### Administrator

- Manage user accounts and roles
- View audit logs
- Monitor application activities
- Review security-related events

## Architecture

- API Gateway
- Authentication Microservice
- User Management Microservice
- Recruitment Microservice
- File Management Microservice
- Audit Logging Microservice
- MySQL Database

## Technology Stack

| Component | Technology |
|-----------|------------|
| Frontend | HTML, CSS, JavaScript |
| Backend | Node.js, Express.js |
| Database | MySQL |
| Authentication | bcrypt, Session Cookies |
| Monitoring | Application Audit Logging |
| Containerization | Docker, Docker Compose |
| Communication | REST API |

## Prerequisites

- Git
- Node.js
- Docker Desktop

## Installation and Setup

### 1. Clone the repository

```powershell
git clone https://github.com/IkanPausGit/GetJOBS_SSDev.git
cd GetJOBS
git checkout v0.8.0
```

### 2. Configure environment variables

```powershell
node scripts/setup-lab.cjs
```

### 3. Build and start the application

```powershell
docker compose --env-file .env.docker up -d --build
```

### 4. Verify container status

```powershell
docker compose --env-file .env.docker ps
```

### 5. Access the application

Open [http://localhost:3000](http://localhost:3000).

## Docker Management

### View logs

```powershell
docker compose --env-file .env.docker logs -f
```

### Restart containers

```powershell
docker compose --env-file .env.docker restart
```

### Stop the application

```powershell
docker compose --env-file .env.docker down
```

## Security Notice

This configuration is intended for local development. Keep environment variables and database credentials confidential.
