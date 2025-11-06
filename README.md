# UserManagementAPI

## Description
This is a fully functional ASP.NET Core Web API for managing users. It includes CRUD endpoints, validation, and middleware for logging, authentication, and error handling.

## Prerequisites
- .NET 7.0 or later SDK installed
- Postman, curl, or similar HTTP client for testing

## Running the API

### Build the Project
```bash
dotnet build
```

### Run the API
```bash
dotnet run
```

The API will start on `http://localhost:5000` or `https://localhost:5001` (depending on your configuration).

## Authentication

**All requests require authentication:**
- Add header: `Authorization: Bearer valid-token`
- Requests without this header will return `401 Unauthorized`

## API Endpoints

### GET /users
Get all users.

**Example Request:**
```bash
curl -X GET http://localhost:5000/users \
  -H "Authorization: Bearer valid-token"
```

**Example Response:**
```json
[]
```

### GET /users/{id}
Get a user by ID.

**Example Request:**
```bash
curl -X GET http://localhost:5000/users/1 \
  -H "Authorization: Bearer valid-token"
```

**Example Response:**
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "age": 30
}
```

### POST /users
Create a new user.

**Example Request:**
```bash
curl -X POST http://localhost:5000/users \
  -H "Authorization: Bearer valid-token" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "age": 30
  }'
```

**Validation:**
- `name` is required (400 Bad Request if missing)
- `email` is required and must be valid email format (400 Bad Request if invalid)
- `age` must be greater than 0 (400 Bad Request if invalid)

### PUT /users/{id}
Update an existing user.

**Example Request:**
```bash
curl -X PUT http://localhost:5000/users/1 \
  -H "Authorization: Bearer valid-token" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Doe",
    "email": "jane@example.com",
    "age": 25
  }'
```

### DELETE /users/{id}
Delete a user by ID.

**Example Request:**
```bash
curl -X DELETE http://localhost:5000/users/1 \
  -H "Authorization: Bearer valid-token"
```

## Testing Checklist

### 1. Build Verification
```bash
dotnet build
```
- ✅ Should build without errors

### 2. Authentication Tests
- ✅ Request without `Authorization` header → `401 Unauthorized`
- ✅ Request with wrong token → `401 Unauthorized`
- ✅ Request with `Authorization: Bearer valid-token` → Should proceed

### 3. Validation Tests
- ✅ POST with missing `name` → `400 Bad Request` with validation errors
- ✅ POST with missing `email` → `400 Bad Request` with validation errors
- ✅ POST with invalid email format → `400 Bad Request` with validation errors
- ✅ POST with age ≤ 0 → `400 Bad Request` with validation errors

### 4. CRUD Operations Tests
- ✅ GET /users → Returns empty array initially
- ✅ POST /users → Creates user and returns `201 Created`
- ✅ GET /users/{id} → Returns created user
- ✅ GET /users/999 → Returns `404 Not Found` for non-existent user
- ✅ PUT /users/{id} → Updates user and returns `204 No Content`
- ✅ DELETE /users/{id} → Deletes user and returns `204 No Content`
- ✅ DELETE /users/999 → Returns `404 Not Found` for non-existent user

### 5. Middleware Tests
- ✅ **Logging Middleware**: Check console output for HTTP method, path, status code, and timing
- ✅ **Error Handling Middleware**: Simulate exception to see JSON error response `{ "error": "Internal server error." }`
- ✅ **Authentication Middleware**: Blocks unauthorized requests with `401 Unauthorized`

## Middleware Pipeline

The middleware executes in the following order:
1. **ErrorHandlingMiddleware** - Catches and handles exceptions
2. **AuthenticationMiddleware** - Validates authentication token
3. **LoggingMiddleware** - Logs request/response details

## Project Structure

```
UserManagementAPI/
├── Controllers/
│   └── UsersController.cs
├── Middleware/
│   ├── LoggingMiddleware.cs
│   ├── ErrorHandlingMiddleware.cs
│   └── AuthenticationMiddleware.cs
├── Models/
│   └── User.cs
├── Data/
│   └── UserRepository.cs
├── Program.cs
├── appsettings.json
├── UserManagementAPI.csproj
└── README.md
```

