# CRM Analytics | SQL, Excel & Power BI

## 1. Project Overview

This project analyses CRM data to evaluate lead generation performance, lead conversion, sales opportunities, pipeline health and closed-lost outcomes.

The objective is to transform CRM records into actionable business insights that can help sales and marketing teams understand where leads originate, which sources generate stronger conversion outcomes, how opportunities progress through the sales pipeline, and why potential deals are lost.

The project uses SQL, Excel and Power BI to support data preparation, analysis, KPI reporting and business recommendations.

## 2. Business Objectives

- Evaluate lead generation and conversion performance across different lead sources.
- Identify industries with comparatively stronger lead conversion.
- Analyse opportunity distribution across sales pipeline stages.
- Evaluate closed-won and closed-lost outcomes.
- Identify recurring reasons for lost opportunities.
- Assess the value of the active sales pipeline.
- Recommend improvements to lead management and sales operations.

## 3. Dataset Overview

The analysis uses CRM datasets containing:

**Lead data**
- Lead source and industry
- Lead status and conversion indicator
- Converted account and opportunity references
- Lead creation and activity information

**Opportunity data**
- Opportunity stage and status
- Expected amount and probability
- Industry and lead source
- Closed-won and closed-lost information
- Recorded reasons for lost opportunities

The opportunity workbook also includes account, product and user-related tables.

## 4. Tools and Technologies

- **SQL:** Data retrieval, joins, aggregations and analytical queries.
- **Microsoft Excel:** Data inspection, preparation, pivot analysis and reporting.
- **Power BI:** Dashboard development, KPI visualisation and business reporting.

## 5. Lead Analysis: Key Findings

<img width="1363" height="843" alt="image" src="https://github.com/user-attachments/assets/32b3b931-2a61-4c96-8550-34431405de15" />


The raw lead dataset contains 10,000 records.

- 1,033 leads are marked as converted.
- 8,967 leads are marked as not converted.
- 16 records have no recorded lead source.

The overall conversion proportion based on the raw `Converted` field is **10.33%**.

### 5.1 Lead Source Performance

| Lead Source | Leads | Converted | Conversion Rate |
|---|---:|---:|---:|
| Field Sales | 577 | 163 | 28.25% |
| Website | 2,195 | 506 | 23.05% |
| Sales Seminar | 207 | 23 | 11.11% |
| Eblast | 299 | 29 | 9.70% |
| Webinar | 1,091 | 81 | 7.42% |
| Prospecting Journey | 440 | 31 | 7.05% |
| Trade Show | 1,616 | 94 | 5.82% |
| Advertisement | 625 | 9 | 1.44% |
| Inside Sales | 2,786 | 35 | 1.26% |

### Business Insights

**1. Strong performance from Field Sales and Website**

Field Sales and Website have the strongest conversion rates among the major lead sources with substantial lead volumes.

These channels could provide useful benchmarks for evaluating lead quality and acquisition practices.

**2. High lead volume but low conversion from Inside Sales**

Inside Sales contributes the largest number of leads, with 2,786 records, but only 35 are marked as converted.

This indicates an opportunity to investigate lead qualification, prospect targeting and follow-up effectiveness.

**3. Low conversion from Advertisement**

Advertisement generated 625 leads, of which only nine were marked as converted.

The result warrants further investigation into campaign targeting, audience relevance and lead quality before increasing investment in this channel.

### Recommended Business Actions

- Review the qualification and follow-up processes used by Inside Sales.
- Investigate the practices behind stronger Field Sales and Website conversion.
- Evaluate advertising campaigns based on conversion outcomes rather than lead volume alone.
- Introduce regular lead-source performance reviews.
- Improve tracking of lead status and follow-up activity.

## 6. Industry-Level Lead Analysis

The raw lead records also show differences in conversion performance across industries.

| Industry | Leads | Converted | Conversion Rate |
|---|---:|---:|---:|
| Life Sciences | 4,120 | 561 | 13.62% |
| Safety and Security | 5,357 | 395 | 7.37% |
| Biotechnology | 47 | 10 | 21.28% |
| Banking | 41 | 9 | 21.95% |
| Agriculture | 32 | 2 | 6.25% |

### Business Insights

- Life Sciences contributes a large share of the lead database and has a higher conversion rate than Safety and Security.
- Safety and Security represents a substantial lead volume but has a comparatively lower conversion rate.
- Smaller industry groups show higher conversion percentages in some cases, but their sample sizes are limited.

### Recommended Business Actions

- Investigate the factors contributing to stronger Life Sciences conversion.
- Review lead qualification and targeting strategies for Safety and Security.
- Use industry-level performance to support segmentation and campaign planning.
- Avoid making large investment decisions based solely on conversion percentages from very small samples.

## 7. Opportunity Analysis: Key Findings

<img width="1371" height="852" alt="image" src="https://github.com/user-attachments/assets/634dbde3-b828-4a7b-b104-983944d3133a" />

The opportunity dataset contains 4,651 records.

| Opportunity Metric | Count |
|---|---:|
| Closed Won | 1,441 |
| Closed Lost | 1,931 |
| Active / Open | 1,272 |
| Other / Unclassified | 7 |

The dashboard reports an active pipeline expected amount of approximately **47.88 million**.

### 7.1 Win and Loss Performance

Based on closed-won and closed-lost opportunities:

- Win rate: **42.73%**
- Loss rate: **57.27%**

The loss rate is higher than the win rate, indicating an opportunity to investigate sales qualification, engagement and deal progression.

### 7.2 Reasons for Lost Opportunities

The closed-lost records contain the following reasons:

| Lost Opportunity Reason | Count |
|---|---:|
| Non Responsive | 471 |
| Duplicate opportunity | 418 |
| Other | 315 |
| Lost or No Budget | 236 |
| Contact has moved | 119 |
| Incompatible Mass Spec | 23 |
| Competitive product | 23 |
| Demo data not compelling | 18 |
| Price | 15 |
| Missing reason | 293 |

### Business Insights

**1. Non-responsive prospects**

Non-responsiveness is the most frequently recorded loss reason.

This suggests a need to examine prospect engagement, follow-up frequency and communication effectiveness.

**2. Duplicate opportunity records**

A significant number of closed-lost records are labelled as duplicate opportunities.

This highlights the importance of stronger CRM record management and duplicate identification.

**3. Budget-related losses**

Budget constraints are another recurring reason for lost opportunities.

Early budget qualification and a better understanding of customer purchasing constraints may help sales teams manage these opportunities.

**4. Incomplete loss-reason tracking**

293 closed-lost opportunities do not have a recorded reason.

This limits the ability to identify the underlying causes of lost deals and make informed sales decisions.

### Recommended Business Actions

- Introduce structured follow-up schedules for prospects.
- Improve duplicate opportunity detection and CRM data-entry practices.
- Include budget qualification earlier in the sales process.
- Maintain updated contact information and identify alternative decision-makers.
- Make loss-reason documentation a required part of closing an opportunity.
- Review recurring loss reasons periodically to identify improvement areas.

## 8. Data Quality and Analytical Considerations

Several data considerations were identified during the analysis:

- The raw lead dataset contains 10,000 records, with 16 missing lead-source values.
- The raw `Converted` field identifies 1,033 converted leads.
- The separate lead KPI summary reports 699 converted accounts and 375 converted opportunities. These are different conversion-related measures and should not be treated as equivalent to the raw converted-lead count.
- A separate lead-status summary reports 907 records under the Converted status. This differs from the raw Boolean conversion field and requires clarification of the underlying status definitions.
- The opportunity dataset includes records with missing closed-lost reasons.
- Opportunity records should be checked for duplicates and missing identifiers before detailed reporting.

These considerations are important when interpreting KPIs and comparing results across different CRM tables.

## 9. Business Recommendations

Based on the analysis, the following actions could improve CRM and sales operations:

1. **Improve lead qualification:** Review the quality and conversion outcomes of leads generated by high-volume, low-conversion channels.
2. **Optimise lead-source strategy:** Use conversion performance alongside lead volume when evaluating acquisition channels.
3. **Strengthen prospect engagement:** Introduce consistent follow-up practices for prospects who are difficult to reach.
4. **Improve CRM data quality:** Reduce duplicate records and incomplete opportunity information.
5. **Strengthen sales pipeline monitoring:** Review active opportunities and identify deals that may require additional attention.
6. **Improve loss-reason reporting:** Use consistent and mandatory loss-reason categories to support future analysis.

## 10. Conclusion

This CRM analytics project demonstrates how SQL, Excel and Power BI can be used together to examine lead performance, sales opportunities and pipeline outcomes.

The analysis highlights differences in lead-source conversion, industry-level performance and recurring reasons for lost opportunities.

More importantly, it demonstrates how CRM data can support practical business decisions around lead qualification, marketing channel evaluation, prospect engagement, pipeline management and data quality.

The findings provide a foundation for improving the effectiveness of sales and marketing operations through data-driven decision-making.
