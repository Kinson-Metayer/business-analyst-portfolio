# CRM Integration Architecture

## Project
Atlantic Shield Insurance — CRM Integration & APIs

## Architecture Overview

The proposed integration enables insurance agents to retrieve customer information from a simulated CRM system through a REST API.

The application uses a browser-based interface built with HTML, CSS, and JavaScript.

## System Architecture Diagram

```mermaid
flowchart TD
    A[Insurance Agent] --> B[HTML Customer Lookup Interface]
    B --> C[JavaScript Application Logic]
    C --> D[Customer ID Validation]
    D -->|Valid ID| E[Fetch API - HTTP GET Request]
    D -->|Invalid ID| J[Display Validation Message]
    E --> F[JSONPlaceholder CRM API]
    F --> G{HTTP Response}
    G -->|200 OK| H[Process JSON and Map Customer Data]
    G -->|404 Not Found| I[Display Customer Not Found Message]
    G -->|Other HTTP Error| K[Display General Error Message]
    E -->|Network Failure| K
    H --> L[Populate Customer Information Fields]
    L --> M[Display Success Message]
```

## System Components

| Component | Responsibility |
|---|---|
| Insurance Agent | Initiates customer lookup |
| HTML | Provides the application interface |
| CSS | Controls visual presentation |
| JavaScript | Handles validation, requests, responses, and data mapping |
| Fetch API | Sends HTTP requests to the external API |
| JSONPlaceholder | Provides simulated CRM customer records |
| JSON | Provides the data exchange format |

## Integration Details

| Attribute | Description |
|---|---|
| Integration Type | REST API |
| Communication Protocol | HTTPS |
| HTTP Method | GET |
| Data Format | JSON |
| Source System | Simulated CRM API |
| Target System | Customer Lookup Application |
| Data Flow | Customer information retrieved from source to target |
| Integration Trigger | User-initiated customer search |
| Authentication | Not required by the public demonstration API |

## Integration Endpoint

`https://jsonplaceholder.typicode.com/users/{id}`

## Error Handling

| Scenario | Application Behavior |
|---|---|
| Valid customer ID | Retrieve and display customer information |
| Invalid customer ID | Display input validation message |
| HTTP 404 | Display customer-not-found message |
| Other HTTP error | Display general error message |
| Network failure | Display general error message |

## Architecture Limitations

- The application uses a public simulated API.
- No production CRM connection has been established.
- No custom backend or database has been implemented.
- Production authentication and authorization are outside the scope of this demonstration.
- The application supports read-only customer retrieval.

## Conclusion

This architecture demonstrates how a browser-based application can communicate with an external system, process structured data, and present customer information through a user-friendly interface.
