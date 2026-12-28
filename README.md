
# GetJOBS — v0.1.0

GetJOBS is a web-based job recruitment platform under development, designed to connect job applicants and employers.

## Features

- Initial Node.js project setup
- Express.js web server
- Basic homepage route
- Docker containerization
- Docker Compose configuration

## Technology Stack

- Node.js
- Express.js
- Docker
- Docker Compose

## Prerequisites

- Git
- Node.js
- Docker Desktop

## Installation

### 1. Clone the repository

```powershell
git clone https://github.com/IkanPausGit/GetJOBS_SSDev.git
cd GetJOBS
git checkout v0.1.0
```

### 2. Configure the environment

```powershell
node scripts/setup-lab.cjs
```

### 3. Build and start Docker

```powershell
docker compose --env-file .env.docker up -d --build
```

### 4. Access the application

Open [http://localhost:3443](http://localhost:3443).

## Stop the Application

```powershell
docker compose --env-file .env.docker down
```
