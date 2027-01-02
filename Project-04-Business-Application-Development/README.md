Atlantic Shield Insurance 

Project 04 — Full Stack Application & Systems Integration 

Technical Business Analyst Portfolio Project | Kinson Metayer 

Project Overview 

Atlantic Shield Insurance is a functional insurance application tracking system developed as a personal Technical Business Analyst portfolio project. It shows how business requirements can be translated into an integrated technical solution by connecting a frontend interface, backend server, REST APIs, a relational database and a simulated external CRM service. 

The primary objective was to develop practical knowledge of application architecture, client-side and server-side processing, systems integration, database connectivity, technical troubleshooting and requirements validation. 

Portfolio Purpose 

This project demonstrates my ability to connect different areas of an organization — business operations, business analysis and technology — and shows practical exposure to: 

Frontend development: user interface design and user interactions. 

Backend and server-side processing: request handling, validation and business rule enforcement. 

REST APIs and systems integration: internal endpoints and external CRM connectivity. 

Business requirements: defining, reviewing and validating what the system must do. 

Business analyst concepts: business rules, data mapping, testing and requirements traceability. 

Professional and operational leadership: operational objectives, performance metrics and cross-functional communication. 

Connecting Business and Technology 

Organizational Area 

How the Project Connects 

Project Evidence 

Business Operations 

Defines the operational problem and desired outcomes 

Business problem, business objectives and operational dashboard metrics 

Business Analysis 

Translates business needs into requirements and rules 

Requirements review, 11 business rules and requirements traceability 

Frontend (Client Side) 

Captures user actions and displays results 

HTML, CSS and JavaScript interface, application forms and dashboard 

Backend (Server Side) 

Processes requests and enforces business rules 

Node.js and Express server with validation logic 

APIs and Integration 

Connects internal components and external systems 

10 REST API endpoints and simulated CRM integration 

Data and Database 

Stores and protects business records 

SQLite tables, primary and foreign keys and SQL validation queries 

Quality Assurance 

Confirms the system behaves as required 

20 test scenarios using Postman, browser testing and SQL queries 

Business Problem 

Insurance agents require a centralized system to manage insurance applications, retrieve customer information, track application statuses and monitor operational activity. Manual processes can contribute to duplicate data entry, inconsistent application tracking and limited visibility. 

Business Objectives 

Centralize insurance application records. 

Improve visibility into application progress. 

Reduce manual customer data entry through CRM integration. 

Support consistent application business rules. 

Maintain data integrity and historical records. 

Provide operational dashboard metrics. 

Development Approach and Technical Contributions 

This project leveraged AI-generated frontend and backend code, SQL queries, database schemas, technical designs, requirements documentation, test scenarios, implementation commands and troubleshooting guidance. 

My hands-on contributions focused on: 

Defining business objectives and application functionality. 

Reviewing requirements and business rules. 

Configuring the local development environment. 

Implementing AI-generated application components. 

Establishing and validating frontend and backend connectivity. 

Running the Node.js server. 

Connecting backend services to the SQLite database. 

Implementing and validating CRM API integration. 

Executing API requests using Postman. 

Running SQL queries and examining database results. 

Investigating errors and applying guided corrections. 

Testing functionality and verifying business rules. 

Reviewing and organizing technical documentation. 

The project emphasizes practical technical understanding, systems integration and requirements validation rather than independent software engineering proficiency. 

System Architecture 

The application connects four layers. The backend acts as the central hub between the user interface, the database and the external CRM. 

From 

To 

Communication Method 

Application User 

Frontend (HTML, CSS, JavaScript) 

User interactions in the browser 

Frontend 

Backend (Node.js, Express) 

HTTP requests and JSON responses 

Backend 

SQLite Database 

SQL operations 

Backend 

Simulated External CRM 

REST API requests 

Technical Concepts Demonstrated 

Component 

Technology 

Purpose 

Frontend 

HTML, CSS, JavaScript 

Application interface and user interactions 

Client Side 

Browser and JavaScript 

Process user actions and send API requests 

Backend 

Node.js and Express 

Application logic and request processing 

Server Side 

Node.js server 

API routing, validation and business rules 

Database 

SQLite 

Persistent storage of application records 

SQL 

Structured Query Language 

Data retrieval and database validation 

REST APIs 

HTTP endpoints 

Communication between system components 

JSON 

Structured data format 

Information exchange between systems 

External CRM 

JSONPlaceholder 

Simulated external customer information 

API Testing 

Postman 

Validate requests, responses and status codes 

Development Environment 

Visual Studio Code 

Configure and operate the application 

Command Line 

PowerShell 

Execute commands and investigate issues 

Application Functionality 

Dashboard 

Count of non-deleted applications 

Policies issued 

New applications 

Reviewed applications 

Insurance Application Management 

Create insurance applications. 

Retrieve application records. 

Search and filter applications. 

Update application statuses. 

Soft-delete eligible applications. 

Validate required information. 

Enforce defined business rules. 

CRM Systems Integration 

Retrieve customer information from a simulated CRM. 

Map external customer fields to internal database fields. 

Import customers into the local database. 

Prevent duplicate CRM customer imports. 

Associate imported customers with insurance applications. 

Client-Side and Server-Side Processing 

The following workflow shows how the application processes a new insurance application: 

User → Frontend: The user submits the application form. 

Frontend → Backend API: The browser sends a POST request to /api/applications. 

Backend: The server validates the information and applies business rules. 

Backend → Database: The server inserts the application record. 

Database → Backend: The database confirms the operation. 

Backend → Frontend: The server returns HTTP 201 Created. 

Frontend → User: The interface displays a confirmation and refreshes application data. 

This workflow demonstrates the relationship between user interactions, API communication, server-side validation, database transactions and application responses. 

REST API Fundamentals 

HTTP Method 

Purpose 

Application Example 

GET 

Retrieve information 

Retrieve application records 

POST 

Create a resource 

Create an insurance application 

PATCH 

Partially update a resource 

Update application status 

DELETE 

Remove a resource 

Soft-delete an application 

API Endpoints 

Method 

Endpoint 

Function 

GET 

/api/health 

Verify server availability 

GET 

/api/customers 

Retrieve customer records 

GET 

/api/agents 

Retrieve agent records 

GET 

/api/applications 

Retrieve non-deleted applications 

GET 

/api/applications/:id 

Retrieve an individual application 

POST 

/api/applications 

Create an application 

PATCH 

/api/applications/:id 

Update application status 

DELETE 

/api/applications/:id 

Soft-delete an application 

GET 

/api/crm/customers/:id 

Retrieve external CRM customer 

POST 

/api/crm/customers/import 

Import CRM customer 

Database Design 

The application uses SQLite to store relational data across three primary tables. Each customer can submit many applications, and each agent can manage many applications. 

Table 

Purpose 

Customers 

Store internal and imported customer information 

Agents 

Store agent information 

Applications 

Store insurance application records 

Primary keys and foreign key relationships associate customers and agents with insurance applications. A separate CRM customer ID supports external customer identification without replacing the internal customer ID. 

SQL queries were executed to verify stored records, application statuses, customer relationships and soft-deletion functionality. 

Business Rules 

Valid customer and agent IDs are required. 

Supported products are Auto, Home and Renters. 

Premium amounts cannot be negative. 

Application statuses must follow allowed transitions. 

Follow-up statuses require a valid follow-up date. 

Denied and withdrawn applications require a reason. 

Policy issuance requires a valid policy issue date. 

Application deletion requires a reason. 

Issued applications cannot be deleted. 

Soft-deleted applications cannot be updated. 

Duplicate CRM customer imports are prevented. 

Testing and Validation 

Application functionality was validated through Postman, browser-based testing and SQL database queries. 

Test Scenario 

Observed Result 

Retrieve applications 

200 OK 

Create valid application 

201 Created 

Missing customer ID 

400 Bad Request 

Missing agent ID 

400 Bad Request 

Invalid insurance product 

400 Bad Request 

Negative premium amount 

400 Bad Request 

Nonexistent customer 

404 Not Found 

Nonexistent agent 

404 Not Found 

Invalid status transition 

400 Bad Request 

Successful status update 

200 OK 

Successful soft deletion 

200 OK 

Repeated deletion request 

409 Conflict 

Attempt to delete issued application 

409 Conflict 

Attempt to update deleted application 

409 Conflict 

Successful CRM customer lookup 

200 OK 

Successful CRM customer import 

201 Created 

Duplicate CRM customer import 

409 Conflict 

Nonexistent CRM customer 

404 Not Found 

Simulated CRM service failure 

502 Bad Gateway 

Simulated CRM service timeout 

504 Gateway Timeout 

The CRM failure and timeout scenarios were simulated during service-level testing. 

Technical Troubleshooting 

During guided implementation, I investigated application and system connectivity issues, including: 

Issue 

Investigation or Corrective Action 

Connection refused 

Checked server availability and restarted Node.js 

Incorrect HTTP request 

Verified request method and endpoint 

SQL query errors 

Applied query corrections and retested retrieval 

JavaScript functionality issues 

Inspected application behavior and applied guided corrections 

CRM integration issues 

Verified API responses and customer import functionality 

Duplicate records 

Tested unique CRM customer ID restrictions 

The troubleshooting process involved reproducing errors, reviewing diagnostic information, applying corrections with guidance and retesting application functionality. 

Technical Business Analyst Skills Demonstrated 

Skill Area 

Skills 

Business Analysis 

Business requirements analysis; functional requirements documentation; business rule verification; requirements traceability 

Technical Architecture 

Application architecture fundamentals; client-side and server-side concepts; REST API fundamentals; systems integration 

Data Management 

Database connectivity; relational database concepts; data mapping and validation 

Delivery and Quality 

Functional and integration testing; technical troubleshooting; software development lifecycle fundamentals 

Operational Leadership Exposure 

Although this is a technical project, it was approached from an operational leadership perspective — starting with business outcomes and working across functional areas to deliver them: 

Outcome focus: defined business objectives and application functionality before implementation. 

Operational visibility: included dashboard metrics for application volume, new and reviewed applications and policies issued. 

Process control: established business rules for status transitions, denials, withdrawals, policy issuance and deletions to support consistent operations. 

Data governance: protected data integrity and historical records through validation, soft deletion and duplicate prevention. 

Cross-functional communication: built the working vocabulary needed to communicate with developers, identify system dependencies and participate in the technology delivery lifecycle. 

Issue resolution: reproduced problems, reviewed diagnostic information and retested to confirm expected outcomes. 

[Optional: add one or two sentences about your professional operational leadership experience, such as the teams, functions or processes you have led, to connect this project to your work history.] 

Project Documentation 

Supporting documentation is organized into the following project sections: 

Business application requirements 

UI wireframes and application interface 

HTML and CSS interface 

JavaScript functionality 

Database design 

Application testing 

Technical documentation 

Running the Existing Local Application 

Open PowerShell or the Visual Studio Code terminal from the configured application directory. 

Start the backend server: node server.js 

Open the application in a browser: http://localhost:3000 

Note: The backend server must remain running while the application is in use. 

Project Status 

Functional local application with core features implemented and manually tested. This is a personal portfolio project using fictional business scenarios and synthetic or simulated data. 

Production deployment, authentication, role-based access control, enterprise security and performance testing remain outside the current project scope. 

Key Learning Outcomes 

Through this project, I developed practical exposure to: 

How frontend and backend components communicate. 

How servers process application requests. 

How REST APIs connect different systems. 

How databases store and retrieve information. 

How business requirements become application functionality. 

How technical errors can be investigated and resolved. 

How testing verifies expected business outcomes. 

This experience strengthens my ability to understand technical solutions, communicate with developers, identify system dependencies and participate in the technology delivery lifecycle — connecting business needs with the teams that deliver them. 

Author 

Kinson Metayer 

Master of Business Administration (MBA) 

University of Central Florida — Full Stack Web Development Certificate of Completion 

Business & Technical Analyst Portfolio 
