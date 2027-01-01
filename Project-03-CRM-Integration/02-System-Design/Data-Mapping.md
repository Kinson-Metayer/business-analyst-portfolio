# Source-to-Target Data Mapping

## Project
Atlantic Shield Insurance — CRM Integration & APIs

## Purpose

Define how customer information retrieved from the simulated CRM API is mapped to the Customer Lookup Application.

## System Identification

| Attribute | Description |
|---|---|
| Source System | JSONPlaceholder CRM API |
| Target System | Atlantic Shield Customer Lookup Application |
| Integration Method | REST API |
| Data Format | JSON |
| Mapping Direction | Source to target |
| Integration Trigger | Customer ID search |

## Source-to-Target Mapping

| Source JSON Field | Target Field ID | Display Label | Data Type | Transformation |
|---|---|---|---|---|
| name | customerName | Customer Name | String | Direct mapping |
| email | email | Email Address | String | Direct mapping |
| phone | phone | Phone Number | String | Direct mapping |
| address.street | street | Street Address | String | Extract nested field |
| address.city | city | City | String | Extract nested field |
| address.zipcode | zipcode | Postal Code | String | Extract nested field |

## Request Parameter Mapping

| Application Input | API Parameter | Data Type | Validation |
|---|---|---|---|
| customerId | /users/{id} | Positive integer | Required; must be a positive whole number |

## Business Rules

- Customer information is retrieved from the designated source system.
- Retrieved customer information is displayed in read-only fields.
- Postal codes and phone numbers are treated as strings to preserve their formatting.
- Nested address fields are extracted from the JSON response.
- Previously retrieved information is cleared when a new search begins.
- Invalid customer IDs are rejected before an API request is submitted.

## Sample Mapping Results

| Source Field | Source Value | Target Display Value |
|---|---|---|
| name | Leanne Graham | Leanne Graham |
| email | Sincere@april.biz | Sincere@april.biz |
| phone | 1-770-736-8031 x56442 | 1-770-736-8031 x56442 |
| address.street | Kulas Light | Kulas Light |
| address.city | Gwenborough | Gwenborough |
| address.zipcode | 92998-3874 | 92998-3874 |

## Technical Implementation

The JavaScript application processes the JSON response and assigns the retrieved values to the corresponding HTML input fields.

Example:

```javascript
document.getElementById("customerName").value = customer.name;

document.getElementById("street").value = customer.address.street;
```

## Mapping Validation

Customer information was successfully retrieved and displayed during manual functional testing using customer IDs 1, 2, and 10.

## Assumptions and Limitations

- The demonstration assumes that the API returns the expected customer fields and nested address structure.
- A single phone number field is used for this proof of concept.
- Production data mapping rules would require confirmation from business stakeholders and system owners.
- Missing-field handling and schema changes have not been independently tested.
- No actual insurance customer data is used.
