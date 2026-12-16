npm install express jsonwebtoken bcrypt

Test 1: Register
- Method: POST
- URL: http://localhost:3000/register
- Body → raw → JSON
{
    "username": "admin",
    "password": "admin123"
}


Response:
{
    "message": "User registered successfully"
}


Test 2: Login
- Method: POST
- URL: http://localhost:3000/login
Same JSON body.

Response:
{
    "message": "Login successful",
    "token": "your_generated_token"
}


Copy the generated token.

Test 3: Access protected route
- Method: GET
- URL: http://localhost:3000/profile
- Authorization → Bearer Token
- Paste your generated token.
Response:
{
    "message": "Access granted",
    "user": {
        "username": "admin"
    }
}


Test 4: Access without token

GET http://localhost:3000/profile

Response:
{
    "message": "Access denied. Token missing."
}


Test 5: Invalid token

Enter an incorrect token.

Response:
{
    "message": "Invalid or expired token"
}
