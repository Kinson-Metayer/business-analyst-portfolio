# REST API Endpoint Documentation

## Project
Atlantic Shield Insurance — CRM Integration & APIs

## Purpose

Document the REST API endpoints, HTTP methods, request formats, and response behavior explored during the CRM integration project.

## API Overview

| Attribute | Description |
|---|---|
| API Provider | JSONPlaceholder |
| Base URL | https://jsonplaceholder.typicode.com |
| API Type | REST |
| Communication Protocol | HTTPS |
| Data Format | JSON |
| Testing Tool | Postman |
| Authentication | Not required for the public API |

## API Endpoint Summary

| HTTP Method | Endpoint | CRUD Operation | Purpose | Observed Status |
|---|---|---|---|---|
| GET | /users | Read | Retrieve all customers | 200 OK |
| GET | /users/1 | Read | Retrieve a specific customer | 200 OK |
| POST | /users | Create | Simulate creating a customer | 201 Created |
| PUT | /users/1 | Update | Simulate replacing a customer record | 200 OK |
| PATCH | /users/1 | Update | Simulate updating selected customer fields | 200 OK |
| DELETE | /users/1 | Delete | Simulate deleting a customer | 200 OK |
| GET | /users/999 | Read | Request a nonexistent customer | 404 Not Found |

## GET — Retrieve Customer Information

**Endpoint:**

`GET /users/1`

**Purpose:** Retrieve an existing customer record using a unique customer ID.

**Expected Response:** 200 OK

The response contains customer information, including name, email, phone number, and nested address fields.

## POST — Create Customer

**Endpoint:**

`POST /users`

**Sample Request Body:**

```json
{
    "name": "Jordan Smith",
    "username": "JordanSmith",
    "email": "jordan@example.com",
    "phone": "555-0101"
}
```

**Observed Response:** 201 Created

The API returned the submitted customer information and an assigned ID of 11.

## PUT — Replace Customer Information

**Endpoint:**

`PUT /users/1`

**Sample Request Body:**

```json
{
    "name": "Leanne Graham",
    "username": "Bret",
    "email": "leanne@example.com",
    "phone": "555-0303"
}
```

**Observed Response:** 200 OK

This operation demonstrated replacing the customer record with the submitted information.

## PATCH — Update Selected Customer Information

**Endpoint:**

`PATCH /users/1`

**Sample Request Body:**

```json
{
    "phone": "555-0202"
}
```

**Observed Response:** 200 OK

The response reflected the updated phone number while retaining the other customer information.

## DELETE — Delete Customer

**Endpoint:**

`DELETE /users/1`

**Observed Response:** 200 OK

The API returned an empty JSON object, demonstrating a simulated deletion.

## HTTP Status Codes

| Status Code | Meaning | Business Interpretation |
|---|---|---|
| 200 | OK | Request completed successfully |
| 201 | Created | Resource creation acknowledged |
| 400 | Bad Request | Request contains invalid information |
| 401 | Unauthorized | Valid authentication credentials are required |
| 403 | Forbidden | Access is not permitted |
| 404 | Not Found | Requested customer does not exist |
| 500 | Internal Server Error | Server encountered an unexpected problem |

Status codes 200, 201, and 404 were observed during the Postman exercises. Other codes are included for reference.

## Authentication

Bearer Token configuration was explored in Postman.

However, JSONPlaceholder does not require authentication. Successful authentication against a protected API was not validated.

## Application Implementation

The Customer Lookup Application implements the following endpoint:

`GET /users/{id}`

JavaScript uses the Fetch API to send the request, process the JSON response, and populate the customer information fields.

## Limitations

- JSONPlaceholder is a public demonstration API.
- POST, PUT, PATCH, and DELETE operations are simulated and do not permanently modify stored records.
- The web application implements read-only customer retrieval.
- No production CRM integration or protected API authentication was performed.
