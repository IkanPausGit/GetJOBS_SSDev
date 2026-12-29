
# GetJOBS — v0.6.0

GetJOBS is a web-based recruitment platform that enables employers to manage job vacancies and applicants to search and apply for available positions.

## Features

### General

- User registration and authentication
- User profile management
- Role-based access control
- Responsive dashboard
- Job listing and search

### Applicant

- Browse available jobs
- Submit job applications
- View submitted applications
- Track application status

### Employer

- Create job vacancies
- Manage job listings
- Review received applications
- Update application status

### Administrator

- Manage user accounts and roles

## Architecture

- API Gateway
- Authentication Microservice
- User Management Microservice
- Recruitment Microservice
- MySQL Database

## Technology Stack

- HTML, CSS and JavaScript
- Node.js and Express.js
- MySQL
- Docker and Docker Compose

## Prerequisites

- Git
- Node.js
- Docker Desktop

## Installation

```powershell
git clone https://github.com/IkanPausGit/GetJOBS_SSDev.git
cd GetJOBS
git checkout v0.6.0
node scripts/setup-lab.cjs
docker compose --env-file .env.docker up -d --build
```

## Access the Application

Open [http://localhost:3443](http://localhost:3443).

## Stop the Application

```powershell
docker compose --env-file .env.docker down
```
