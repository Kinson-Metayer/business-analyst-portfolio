# CRM Integration Requirements

## Project
Atlantic Shield Insurance — CRM Integration & APIs

## Business Objective

Reduce duplicate data entry and improve operational efficiency by enabling automatic retrieval of customer information from a CRM system.

## Proposed Business Stakeholders

| Stakeholder | Responsibility |
|---|---|
| Insurance Agents | Retrieve and review customer information |
| Operations Management | Define operational needs and business rules |
| CRM System Owner | Provide source system and data requirements |
| Application System Owner | Define target system requirements |
| IT Integration Team | Support technical integration and implementation |
| Business Systems Analyst | Gather requirements, document mappings, and validate functionality |

## Business Requirements

| ID | Requirement |
|---|---|
| BR-001 | Reduce duplicate customer data entry. |
| BR-002 | Improve customer data consistency across systems. |
| BR-003 | Enable efficient retrieval of existing customer information. |
| BR-004 | Provide clear feedback when customer information cannot be retrieved. |

## Functional Requirements

| ID | Requirement |
|---|---|
| FR-001 | The system shall allow users to enter a unique customer ID. |
| FR-002 | The system shall validate the customer ID before sending an API request. |
| FR-003 | The system shall retrieve customer information using an HTTP GET request. |
| FR-004 | The system shall process the JSON response returned by the API. |
| FR-005 | The system shall automatically populate the customer name, email, phone number, street address, city, and postal code. |
| FR-006 | The system shall display a success message when customer information is retrieved. |
| FR-007 | The system shall display a customer-not-found message when the API returns HTTP 404. |
| FR-008 | The system shall clear previously displayed customer information when a new search begins. |
| FR-009 | The retrieved customer information fields shall be read-only. |
| FR-010 | The system shall display an appropriate error message when an API request fails. |

## Non-Functional Requirements

| ID | Requirement |
|---|---|
| NFR-001 | The application shall provide a clear and user-friendly interface. |
| NFR-002 | API communication shall use HTTPS. |
| NFR-003 | The portfolio demonstration shall not contain actual insurance customer information. |

## Business Rules

- Customer IDs must be positive whole numbers.
- Customer information is retrieved from the designated source system.
- Retrieved customer information cannot be edited through the lookup interface.
- A nonexistent customer shall produce the message: "This customer does not exist in our database."

## Acceptance Criteria

- Valid customer IDs return the corresponding customer information.
- Customer information is correctly mapped to the application fields.
- Invalid customer IDs produce a validation message.
- Nonexistent customer IDs produce a customer-not-found message.
- Previous customer information is cleared when a new search begins.

## Scope and Assumptions

The application demonstration supports read-only customer retrieval.

Additional CRUD operations were explored separately using Postman and a simulated REST API.

These requirements represent a fictional business scenario and have not been formally approved by actual business stakeholders.
