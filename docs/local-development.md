# Local Development Guide

## Start Full Stack

```bash
docker-compose up --build
```

Starts: 1 shared MongoDB + auth(4001) + patient(4002) + doctor(4003) + appointment(4004) + frontend(8080)

## Access

| URL | Service |
|---|---|
| http://localhost:8080 | Frontend |
| http://localhost:4001/health | Auth |
| http://localhost:4002/health | Patient |
| http://localhost:4003/health | Doctor |
| http://localhost:4004/health | Appointment |

## Common Commands

```bash
docker-compose logs -f auth-service     # Live logs
docker-compose restart patient-service  # Restart one service
docker-compose down                     # Stop all
docker-compose down -v                  # Stop + wipe MongoDB data
```

## Without Docker (Raw Node)

```bash
# Start MongoDB separately
docker run -d -p 27017:27017 mongo:7

# Then in separate terminals per service:
cd services/auth-service && cp .env.example .env && npm install && npm run dev
cd services/patient-service && cp .env.example .env && npm install && npm run dev
cd services/doctor-service && cp .env.example .env && npm install && npm run dev
cd services/appointment-service && cp .env.example .env && npm install && npm run dev
cd services/frontend && cp .env.example .env && npm install && npm start
```
