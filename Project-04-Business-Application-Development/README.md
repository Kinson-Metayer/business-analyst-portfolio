## HTML and CSS Interface

## Project
Atlantic Shield Insurance — Application Tracking System

## 1. Objective

Develop a structured and readable user interface that
allows insurance agents to manage applications and
monitor application activity.

## 2. Frontend File Structure

```text
public/
├── index.html
├── style.css
└── script.js
```

| File | Responsibility |
|---|---|
| index.html | Defines the application interface structure |
| style.css | Controls appearance, layout and formatting |
| script.js | Controls interactions and API communication |

## 3. HTML Interface Components

| Component | Description |
|---|---|
| Header | Displays company and application name |
| Dashboard | Displays application KPI cards |
| CRM Lookup | Allows users to search for external customers |
| Search Input | Allows users to locate applications |
| Status Filter | Filters application records by status |
| Application Table | Displays insurance application records |
| New Application Form | Collects new application information |
| Update Form | Supports application status changes |
| Delete Dialog | Collects deletion reasons and confirmation |
| Status Messages | Displays success and error messages |

## 4. HTML Implementation Example

The following code from the application connects
dashboard elements to JavaScript through element IDs.

```html
<div class="card">
    <h3>Active Applications</h3>
    <p id="totalApplications">0</p>
</div>

<div class="card">
    <h3>Policies Issued</h3>
    <p id="issuedApplications">0</p>
</div>
```

JavaScript updates these elements after retrieving
application data from the backend.

## 5. CSS Design

CSS was used to provide consistent styling across
the application interface.

| Design Element | Purpose |
|---|---|
| Header styling | Establish application identity |
| Dashboard cards | Separate and highlight KPI metrics |
| Table styling | Improve record readability |
| Button styling | Differentiate available actions |
| Dialog styling | Present focused application forms |
| Responsive layout | Adjust selected interface components to screen size |
| Message styling | Communicate success and error conditions |

## 6. Frontend Integration

The Express server makes the frontend files available
through the public directory.

```javascript
app.use(express.static(__dirname + "/public"));
```

Users access the application through:

http://localhost:3000

The browser loads the HTML, CSS and JavaScript files
from the backend server.

## 7. Requirements Traceability

| Functional Requirement | Interface Component |
|---|---|
| FR-01 — Retrieve applications | Application table |
| FR-03 — Create application | New application form |
| FR-04 — Update status | Update dialog |
| FR-05 — Soft delete | Delete dialog |
| FR-06 — Search and filter | Search input and status dropdown |
| FR-07 — Dashboard metrics | Dashboard cards |
| FR-09 — CRM lookup | CRM search form |
| FR-10 — CRM import | Import customer button |

## 8. Skills Demonstrated

- HTML fundamentals
- CSS styling
- User interface design
- Frontend file organization
- Requirements translation
- Frontend and backend connectivity
- Application usability

## 9. Business Interpretation

A structured application interface helps users access
system functionality, manage information and complete
business processes consistently.

The interface translates documented functional requirements
into practical user interactions.

## 10. Project Status

The frontend interface has been implemented and manually
tested in a local development environment.

The frontend interface has been implemented and manually
tested in a local development environment.
