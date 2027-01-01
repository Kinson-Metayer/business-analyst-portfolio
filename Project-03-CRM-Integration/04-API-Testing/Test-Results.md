# API and Functional Testing Results

## Project
Atlantic Shield Insurance — CRM Integration & APIs

## Testing Objective

Validate that the simulated CRM API responds as expected and that the Customer Lookup Application meets its defined functional requirements.

## Testing Environment

| Component | Technology |
|---|---|
| API Testing Tool | Postman |
| API Provider | JSONPlaceholder |
| Development Environment | Visual Studio Code |
| Application Environment | Local web server |
| Testing Methods | Manual functional testing and scripted API assertions |
| Test Data | Simulated customer records |

## 1. API Testing Results

| Test ID | HTTP Method | Endpoint | Expected Status | Actual Status | Result |
|---|---|---|---|---|---|
| API-001 | GET | /users | 200 | 200 | Pass |
| API-002 | GET | /users/1 | 200 | 200 | Pass |
| API-003 | POST | /users | 201 | 201 | Pass |
| API-004 | PUT | /users/1 | 200 | 200 | Pass |
| API-005 | PATCH | /users/1 | 200 | 200 | Pass |
| API-006 | DELETE | /users/1 | 200 | 200 | Pass |
| API-007 | GET | /users/999 | 404 | 404 | Pass |

## 2. Scripted API Validation

Postman test scripts were used to validate request methods, HTTP response codes, and selected response data.

### Positive Test

The following assertions were executed against GET /users/1:

- Request method equals GET.
- HTTP response status equals 200.
- Returned customer ID equals 1.
- Returned customer name equals Leanne Graham.

**Result: 4 of 4 assertions passed.**

### Negative Test

The following assertions were executed against GET /users/999:

- Request method equals GET.
- HTTP response status equals 404.

**Result: 2 of 2 assertions passed.**

### Sample Postman Test Script

```javascript
pm.test("Request method is GET", function () {
    pm.expect(pm.request.method).to.equal("GET");
});

pm.test("Customer not found - Status code is 404", function () {
    pm.response.to.have.status(404);
});
```

## 3. Application Functional Testing

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TC-001 | Search customer ID 1 | Display Leanne Graham's information | As expected | Pass |
| TC-002 | Search customer ID 2 | Display Ervin Howell's information | As expected | Pass |
| TC-003 | Search customer ID 10 | Display Clementina DuBuque's information | As expected | Pass |
| TC-004 | Search customer ID 999 | Clear previous information and display customer-not-found message | As expected | Pass |
| TC-005 | Submit empty customer ID | Display validation message | As expected | Pass |
| TC-006 | Submit negative customer ID | Display validation message | As expected | Pass |

## 4. Requirements Traceability

| Requirement ID | Requirement | Associated Test Cases |
|---|---|---|
| FR-001 | Customer ID input | TC-001, TC-002, TC-003 |
| FR-002 | Customer ID validation | TC-005, TC-006 |
| FR-003 | Customer retrieval through GET | API-002, TC-001 |
| FR-004 | JSON response processing | TC-001, TC-002, TC-003 |
| FR-005 | Automatic field population | TC-001, TC-002, TC-003 |
| FR-006 | Success message | TC-001 |
| FR-007 | Customer-not-found message | API-007, TC-004 |
| FR-008 | Clear previous customer information | TC-004 |

FR-009 and FR-010 are implemented but were not independently validated through dedicated test cases.

## 5. Troubleshooting and Resolution

| Issue | Resolution |
|---|---|
| POST request returned only an assigned ID | Moved customer information from query parameters to the raw JSON request body |
| Invalid API request protocol | Removed the HTTP method from the URL field |
| Negative test used the incorrect HTTP method | Corrected the request to GET and added a method assertion |
| Simulated updates were not retained | Confirmed that JSONPlaceholder does not permanently store write operations |

## 6. Testing Summary

| Testing Category | Total | Passed | Failed |
|---|---:|---:|---:|
| API endpoint scenarios | 7 | 7 | 0 |
| Scripted API assertions | 6 | 6 | 0 |
| Application functional tests | 6 | 6 | 0 |

All documented test scenarios and assertions passed following troubleshooting and correction.

## 7. Testing Evidence

[View the working application screenshot](../05-Application-Demo/Application-Screenshot.png)

[View application source code](../05-Application-Demo/)

## 8. Testing Limitations

- Testing was conducted against a simulated public API.
- Write operations do not permanently modify customer records.
- Production authentication and authorization were not validated.
- Performance, security, and load testing were not conducted.
- Network failure and unexpected API response structures were not independently tested.
- No formal business stakeholder UAT or production approval was performed.

## Conclusion

Testing confirmed that the Customer Lookup Application successfully retrieves customer information, maps API response data to application fields, validates the tested invalid inputs, and handles nonexistent customer records.

The results demonstrate functional validation of the defined proof-of-concept scenarios.
