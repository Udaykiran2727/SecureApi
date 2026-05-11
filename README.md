# Task Management REST API

A Spring Boot REST API with JWT authentication, Docker containerization, and CI/CD pipeline.

## Features
- JWT-based authentication (login endpoint)
- Task CRUD operations (protected routes)
- H2 in-memory database
- Unit tests with MockMvc
- Docker multi-stage build
- GitHub Actions CI/CD pipeline

## Tech Stack
- Java 17, Spring Boot 3.2.5
- Spring Security + JJWT
- H2 Database, Spring Data JPA
- JUnit 5, MockMvc
- Docker, GitHub Actions

## API Endpoints

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/auth/login` | No | Login and get JWT token |
| GET | `/api/tasks` | Yes | Get all tasks |
| GET | `/api/tasks/{id}` | Yes | Get task by ID |
| POST | `/api/tasks` | Yes | Create a new task |
| PUT | `/api/tasks/{id}` | Yes | Update a task |
| DELETE | `/api/tasks/{id}` | Yes | Delete a task |

## Running Locally

### With Maven
```bash
cd task-management-api
mvn spring-boot:run
```

### With Docker
```bash
cd task-management-api
docker build -t task-management-api .
docker run -p 8080:8080 task-management-api
```

## Testing the API

### 1. Login (get JWT token)
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password123"}'
```
Response: `{"token":"eyJhbGciOiJIUzI1NiJ9..."}`

### 2. Create a Task (use token from login)
```bash
curl -X POST http://localhost:8080/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <YOUR_TOKEN>" \
  -d '{"title":"My Task","description":"Task description","completed":false}'
```

### 3. Get All Tasks
```bash
curl http://localhost:8080/api/tasks \
  -H "Authorization: Bearer <YOUR_TOKEN>"
```

## Running Tests
```bash
mvn test
```

## Demo Credentials
- Username: `admin`
- Password: `password123`

## CI/CD Pipeline
The GitHub Actions workflow (`.github/workflows/ci-cd.yml`) runs on every push/PR to `main`:
1. Builds the project with Maven
2. Runs all unit tests
3. Packages the JAR
4. Builds the Docker image
5. Runs a smoke test against the container
