# Atlantic Shield Insurance – Business Intelligence Findings

## 1. Project Overview

This project analyzes 500 fictional insurance application records for Atlantic Shield Insurance covering January through December 2026.

The purpose is to evaluate application volume, conversion performance, agent sales, application processing time, and reasons for non-conversion.

## 2. Business Questions

1. How many applications does the company receive each month?
2. What percentage of applications result in issued policies?
3. Which agents generate the most issued policies and premium?
4. How long does it take to process applications?
5. Why are applications not converting into issued policies?

## 3. Key Findings

### Finding 1: Monthly Application Volume

- Total applications: 500.
- Average monthly volume: 41.7 applications.
- Highest month: December (57 applications).
- Lowest month: April (33 applications).

**Business insight:** Application volume varies throughout the year. Management can use monthly reporting to monitor demand and plan operational capacity.

### Finding 2: Application Conversion Rate

- Total applications: 500.
- Issued policies: 284.
- Not issued: 216.
- Issued share of all applications: 56.8%.

**Business insight:** Approximately 56.8% of submitted applications resulted in issued policies. Management can investigate opportunities to improve conversion.

**Measurement note:** This percentage uses all submitted applications as the denominator, including pending applications. It is not a completed-applications-only conversion rate.

### Finding 3: Agent Sales Performance

The analysis compared issued policy counts and associated premium amounts across 10 agents.

Top three agents by issued policy count:

| Agent | Issued Policies | Issued Premium |
|---|---:|---:|
| Taylor Brown | 38 | $70,327.84 |
| Casey Wilson | 33 | $55,667.59 |
| Morgan Davis | 29 | $47,035.17 |

**Business insight:** Taylor Brown led the group in issued policy count and associated premium. Management can use agent performance reporting to identify performance patterns and opportunities for coaching.

**Measurement note:** Issued premium represents the premium associated with issued policies, not necessarily premium revenue collected.

### Finding 4: Application Processing Time

| Product | Processed Applications | Average Processing Days |
|---|---:|---:|
| Renters | 55 | 9.89 |
| Auto | 260 | 9.44 |
| Home | 140 | 9.16 |

**Business insight:** Processing times were relatively consistent across product categories. Renters had the highest average at 9.89 days, while Home had the lowest at 9.16 days.

The analysis included 455 applications with a recorded decision date and measured calendar days from application submission to decision.

### Finding 5: Non-Conversion Reasons

The analysis identified 171 declined or withdrawn applications with recorded reasons.

| Reason | Applications | Percentage |
|---|---:|---:|
| Insufficient Information | 34 | 19.88% |
| Eligibility Criteria Not Met | 34 | 19.88% |
| Coverage Not Available | 27 | 15.79% |
| Risk Assessment | 22 | 12.87% |
| Customer Declined | 17 | 9.94% |
| Unable to Contact | 14 | 8.19% |
| No Longer Interested | 13 | 7.60% |
| Selected Another Provider | 10 | 5.85% |

**Business insight:** Insufficient information and eligibility criteria not met were the two leading recorded reasons for non-conversion. Together, they accounted for 39.76% of the 171 reason-coded applications.

Management could investigate application instructions, eligibility screening, and customer communication.

## 4. Consolidated Business Recommendations

Based on the five analyses, the following opportunities were identified:

1. Monitor monthly application volume to support operational planning.
2. Investigate factors affecting application conversion.
3. Review agent performance to identify trends and coaching opportunities.
4. Monitor processing times and investigate potential delays.
5. Improve application information collection and eligibility screening.
6. Review customer follow-up and communication practices.

## 5. Data Limitations and Assumptions

- The dataset contains 500 fictional application records.
- One row represents one application.
- Issued policies are treated as converted applications.
- Pending applications are included in the overall issued share calculation.
- Processing time is measured in calendar days.
- Processing-time analysis excludes records without a decision date.
- Non-conversion analysis includes only declined and withdrawn applications with recorded reasons.
- Issued premium is not equivalent to collected revenue.
- Findings identify patterns and opportunities; they do not establish causation.

## 6. Conclusion

The analysis provides a business overview of application volume, policy issuance, agent performance, processing efficiency, and non-conversion patterns.

The results highlight opportunities to improve operational visibility, monitor performance, investigate application delays, and understand why applications do not result in issued policies.

The next phase of this project is to translate these SQL findings into an interactive Power BI dashboard that supports business monitoring and management decision-making.
