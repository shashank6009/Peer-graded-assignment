#!/bin/bash

# UserManagementAPI Testing Script
# This script helps verify all endpoints and middleware functionality

BASE_URL="http://localhost:5000"
AUTH_HEADER="Authorization: Bearer valid-token"

echo "=========================================="
echo "UserManagementAPI Testing Script"
echo "=========================================="
echo ""
echo "Make sure the API is running (dotnet run)"
echo "Press Enter to continue..."
read

echo ""
echo "1. Testing Authentication (should fail without token)..."
echo "   GET /users without Authorization header:"
curl -s -w "\n   Status: %{http_code}\n" -X GET "$BASE_URL/users"
echo ""

echo "2. Testing Authentication (should fail with wrong token)..."
echo "   GET /users with wrong token:"
curl -s -w "\n   Status: %{http_code}\n" -X GET "$BASE_URL/users" \
  -H "Authorization: Bearer wrong-token"
echo ""

echo "3. Testing GET /users (should return empty array)..."
echo "   GET /users with valid token:"
curl -s -X GET "$BASE_URL/users" -H "$AUTH_HEADER" | jq '.' 2>/dev/null || curl -s -X GET "$BASE_URL/users" -H "$AUTH_HEADER"
echo ""

echo "4. Testing POST /users (create user)..."
echo "   POST /users with valid data:"
RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/users" \
  -H "$AUTH_HEADER" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "age": 30
  }')
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | sed '$d')
echo "$BODY" | jq '.' 2>/dev/null || echo "$BODY"
echo "   Status: $HTTP_CODE"
echo ""

echo "5. Testing POST /users (validation - missing name)..."
echo "   POST /users without name:"
RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/users" \
  -H "$AUTH_HEADER" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "age": 25
  }')
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | sed '$d')
echo "$BODY" | jq '.' 2>/dev/null || echo "$BODY"
echo "   Status: $HTTP_CODE"
echo ""

echo "6. Testing POST /users (validation - invalid email)..."
echo "   POST /users with invalid email:"
RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/users" \
  -H "$AUTH_HEADER" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "invalid-email",
    "age": 25
  }')
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | sed '$d')
echo "$BODY" | jq '.' 2>/dev/null || echo "$BODY"
echo "   Status: $HTTP_CODE"
echo ""

echo "7. Testing GET /users/1 (should return created user)..."
echo "   GET /users/1:"
curl -s -X GET "$BASE_URL/users/1" -H "$AUTH_HEADER" | jq '.' 2>/dev/null || curl -s -X GET "$BASE_URL/users/1" -H "$AUTH_HEADER"
echo ""

echo "8. Testing GET /users/999 (should return 404)..."
echo "   GET /users/999:"
curl -s -w "\n   Status: %{http_code}\n" -X GET "$BASE_URL/users/999" -H "$AUTH_HEADER"
echo ""

echo "9. Testing PUT /users/1 (update user)..."
echo "   PUT /users/1:"
curl -s -w "\n   Status: %{http_code}\n" -X PUT "$BASE_URL/users/1" \
  -H "$AUTH_HEADER" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Doe",
    "email": "jane@example.com",
    "age": 25
  }'
echo ""

echo "10. Verifying update (GET /users/1)..."
echo "    GET /users/1:"
curl -s -X GET "$BASE_URL/users/1" -H "$AUTH_HEADER" | jq '.' 2>/dev/null || curl -s -X GET "$BASE_URL/users/1" -H "$AUTH_HEADER"
echo ""

echo "11. Testing DELETE /users/1..."
echo "    DELETE /users/1:"
curl -s -w "\n   Status: %{http_code}\n" -X DELETE "$BASE_URL/users/1" -H "$AUTH_HEADER"
echo ""

echo "12. Testing DELETE /users/999 (should return 404)..."
echo "    DELETE /users/999:"
curl -s -w "\n   Status: %{http_code}\n" -X DELETE "$BASE_URL/users/999" -H "$AUTH_HEADER"
echo ""

echo "=========================================="
echo "Testing Complete!"
echo "=========================================="
echo ""
echo "Check the console output of the API for:"
echo "  - Logging middleware output (HTTP method, path, status, timing)"
echo ""

