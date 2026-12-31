# Data Requirements – Insurance Sales Performance

## 1. Purpose

Define the data fields required to analyze insurance application volume, policy conversion, agent sales performance, application processing time, and reasons for non-conversion.

## 2. Required Data Fields

| Field Name | Description | Example |
|---|---|---|
| Application_ID | Unique identifier for each application | APP-1001 |
| Application_Date | Date the application was submitted | 2026-01-05 |
| Agent_ID | Unique identifier for the assigned agent | AG-101 |
| Agent_Name | Name of the assigned agent | John Smith |
| Product_Type | Type of insurance requested | Auto |
| Application_Status | Current or final application status | Approved |
| Decision_Date | Date the application received a final decision | 2026-01-08 |
| Policy_Issue_Date | Date the policy became active, if issued | 2026-01-09 |
| Premium_Amount | Premium associated with the policy, if issued | 1250.00 |
| Non_Conversion_Reason | Reason an application did not become a policy, if applicable | Customer Declined |

## 3. Data Requirements and Business Questions

| Business Question | Required Fields |
|---|---|
| How many applications are received monthly? | Application_ID, Application_Date |
| What percentage convert into policies? | Application_ID, Application_Status |
| Which agents generate the most sales? | Agent_ID, Agent_Name, Application_Status |
| How long does processing take? | Application_Date, Decision_Date |
| Why do applications fail to convert? | Application_Status, Non_Conversion_Reason |

## 4. Data Quality Considerations

The dataset should meet these requirements:

- Every application must have a unique Application_ID.
- Application dates must be valid.
- Agent identifiers must be consistently recorded.
- Application statuses must use standardized values.
- Decision dates cannot occur before application dates.
- Policy issue dates should only exist for issued policies.
- Non-conversion reasons should be recorded for applications that do not become policies.
- Missing values should be reviewed before analysis.

## 5. Assumptions

- Each record represents one insurance application.
- Applications can have different final statuses.
- Only issued policies count as converted applications.
- Applications without a final decision should not be treated as failed conversions.
- Processing time is measured from application submission to final decision.

## 6. Project Note

This document defines the proposed structure for a fictional practice dataset. Actual analysis and business findings will be based on the dataset created for this portfolio project.
