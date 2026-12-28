
# GetJOBS — v0.2.0

GetJOBS is a web-based job recruitment platform featuring a responsive homepage and job search interface.

## Features

- Express.js web server
- Responsive homepage
- Job listing interface
- Job search functionality
- HTML, CSS and JavaScript frontend
- Docker containerization

## Technology Stack

- HTML
- CSS
- JavaScript
- Node.js
- Express.js
- Docker

## Prerequisites

- Git
- Node.js
- Docker Desktop

## Installation

```powershell
git clone https://github.com/IkanPausGit/GetJOBS_SSDev.git
cd GetJOBS
git checkout v0.2.0
node scripts/setup-lab.cjs
docker compose --env-file .env.docker up -d --build
```

## Access the Application

Open [http://localhost:3443](http://localhost:3443).

## Stop the Application

```powershell
docker compose --env-file .env.docker down
```
