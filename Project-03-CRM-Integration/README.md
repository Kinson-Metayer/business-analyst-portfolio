# Atlantic Shield Insurance — CRM Integration & APIs

## Project Status

Completed — Functional Proof of Concept

## Project Overview

This project demonstrates business systems analysis, REST API integration, data mapping, application development, and functional testing through a fictional insurance business scenario.

Atlantic Shield Insurance seeks to improve operational efficiency by reducing duplicate customer data entry between its CRM and insurance application tracking systems.

## Application Preview

![CRM Customer Lookup Application](05-Application-Demo/Application-Screenshot.png)

## Business Problem

Insurance agents manually transferring customer information between disconnected systems can experience:

- Duplicate data entry
- Increased risk of human error
- Inconsistent customer information
- Increased application processing time
- Reduced employee productivity

## Proposed Solution

Develop an API-connected Customer Lookup Application that allows insurance agents to retrieve existing customer information using a unique customer ID.

The application automatically populates customer information fields and provides appropriate success, validation, and error messages.

## Business Objectives

- Reduce repetitive manual tasks.
- Improve customer data consistency.
- Streamline customer information retrieval.
- Improve operational efficiency.
- Support future system integration initiatives.

## Technologies and Tools

| Technology | Purpose |
|---|---|
| HTML | Application structure |
| CSS | User interface styling |
| JavaScript | Application logic and data mapping |
| Fetch API | HTTP requests |
| REST API | System integration |
| JSON | Structured data exchange |
| JSONPlaceholder | Simulated CRM data source |
| Postman | API testing and validation |
| Visual Studio Code | Application development |
| Mermaid | System architecture documentation |
| GitHub | Portfolio documentation and source code management |

## System Architecture

```mermaid
flowchart LR
    A[Insurance Agent] --> B[Customer Lookup Interface]
    B --> C[JavaScript and Fetch API]
    C -->|HTTP GET Request| D[Simulated CRM API]
    D -->|JSON Response| C
    C -->|Mapped Customer Data| B
```

## Application Features

- Customer search by unique ID
- Automatic customer information retrieval
- Source-to-target data mapping
- Customer ID validation
- Read-only customer information fields
- Customer-not-found error handling
- Success and general error messages
- Clearing previous customer information during new searches

## API Operations Explored

| HTTP Method | CRUD Operation |
|---|---|
| GET | Read |
| POST | Create |
| PUT | Update or replace |
| PATCH | Partial update |
| DELETE | Delete |

All five HTTP methods were explored using Postman. The application itself implements GET for read-only customer retrieval.

## Project Deliverables

| Deliverable | Documentation |
|---|---|
| Business Problem Analysis | [View Document](01-Business-Analysis/Business-Problem.md) |
| Integration Requirements | [View Document](01-Business-Analysis/Integration-Requirements.md) |
| Integration Architecture | [View Document](02-System-Design/Integration-Architecture.md) |
| Source-to-Target Data Mapping | [View Document](02-System-Design/Data-Mapping.md) |
| API Endpoint Documentation | [View Document](03-API-Documentation/API-Endpoints.md) |
| API and Functional Testing | [View Document](04-API-Testing/Test-Results.md) |
| Application Demo | [View Application Files](05-Application-Demo/) |

## Testing Results

| Testing Category | Total | Passed |
|---|---:|---:|
| API Endpoint Scenarios | 7 | 7 |
| Scripted API Assertions | 6 | 6 |
| Application Functional Tests | 6 | 6 |

The documented test scenarios passed following troubleshooting and correction.

## How to Run the Application

1. Download or clone the repository.
2. Navigate to the 05-Application-Demo folder.
3. Open the folder in Visual Studio Code.
4. Launch index.html using a local web server, such as Live Server.
5. Enter a customer ID between 1 and 10.
6. Click Search Customer.

An internet connection is required to access the public API.

To demonstrate error handling, search for customer ID 999 or submit an empty customer ID.

## Business Systems Analysis Skills Demonstrated

- Business problem identification
- Business and functional requirements documentation
- Stakeholder identification
- Systems integration analysis
- System architecture documentation
- Source-to-target data mapping
- REST API and CRUD concepts
- HTTP request and response analysis
- JSON data processing
- Frontend application development
- API and functional testing
- Requirements traceability
- Technical troubleshooting
- Technical documentation

## Expected Business Benefits

- Reduced duplicate data entry
- Improved customer data accuracy
- Faster customer information retrieval
- Improved employee productivity
- Reduced repetitive administrative work

These benefits are anticipated outcomes and have not been measured in a production environment.

## Project Scope and Limitations

This project is a fictional business case and educational proof of concept.

- No actual insurance customer information is used.
- JSONPlaceholder serves as a simulated CRM API.
- API write operations are simulated and do not permanently modify records.
- The application supports read-only customer retrieval.
- No custom backend or database has been implemented.
- Production authentication, security, and performance testing are outside the project scope.
- No formal stakeholder approval or production deployment was performed.

## Conclusion

This project demonstrates the relationship between business requirements, system integration, application development, and functional validation.

It illustrates how a Business Systems Analyst can translate a business problem into a functional technical proof of concept and document the solution throughout its development lifecycle.
