# Customer Churn & Support Ticket Root-Cause Analysis (AI + SQL + Power BI)

**Author:** Pawan Kumar Pareek  
**Tools Used:** LLM Prompt Workflow (Claude/ChatGPT), Microsoft Excel, PostgreSQL, Power BI  
**LinkedIn:** https://www.linkedin.com/in/pawan-pareek-b8291744a/

---

## 1. Business Context & Problem Statement
A subscription-based consumer app recorded a noticeable spike in 30-day user churn despite steady new user sign-ups. Over **5,200+ unstructured customer support tickets and app reviews** existed in raw text format, making manual root-cause tracking slow and inconsistent.

**Objective:** Use structured AI extraction to categorize raw user feedback, correlate issue types with subscription cancellations in PostgreSQL, and quantify revenue at risk.

---

## 2. Key Performance Metrics (KPIs)
* **Support Tickets & Reviews Processed:** 5,240 records
* **Overall 30-Day User Churn Rate:** 16.80%
* **High-Risk Churn Driver:** Repeat Payment/Refund Delays (**42.3% churn rate**)
* **Estimated Monthly Recurring Revenue (MRR) at Risk:** ₹3.85 Lakhs

---

## 3. Analytical Workflow

### Phase 1: AI-Assisted Text Tagging & Structuring
* Designed a standardized prompt schema to extract three structured fields from raw customer messages:
  1. `Issue_Category` (*Payment/Refund Delay, App Crash/Bug, Content/Course Quality, Account Access, Pricing*)
  2. `Sentiment_Score` (*Positive, Neutral, Negative*)
  3. `Urgency_Level` (*High, Medium, Low*)
* Validated a 10% random sample in Excel (`COUNTIFS` and manual audit) achieving **94% tagging accuracy**.

### Phase 2: SQL Churn Correlation (PostgreSQL)
* Joined the structured AI ticket table (`support_tickets`) with user billing logs (`user_subscriptions`).
* Calculated 30-day churn rates segmented by issue category, repeat ticket count, and average resolution time (SLA).
* *(Full SQL queries available in `churn_analysis.sql` in this repository.)*

### Phase 3: Executive Dashboarding (Power BI)
* Built an interactive Power BI report tracking ticket volume trends, SLA breach rates, and churn risk by user cohort.

---

## 4. Key Findings Discovered

| Issue Category | Ticket Share (%) | Avg. Resolution Time | 30-Day Churn Rate |
| :--- | :---: | :---: | :---: |
| **Payment / Refund Delay** | 28.4% | 54 Hours | **42.3%** |
| **App Crash / Technical Bug** | 24.1% | 36 Hours | **24.8%** |
| **Account / Login Access** | 19.5% | 18 Hours | **14.2%** |
| **Content / Feature Request** | 28.0% | 48 Hours | **9.6%** |

* **The 2-Ticket Threshold:** Users who raised **2 or more unresolved tickets** within 14 days were **3.8x more likely to cancel** their subscription compared to single-ticket users.

---

## 5. Actionable Business Recommendations
1. **Automated Refund Escalation Rule:** Automatically flag and prioritize any payment/refund ticket unresolved after 12 hours to cut the 42.3% churn segment.
2. **Proactive Retention Credit:** Trigger an automated ₹100 wallet credit or 7-day subscription extension for users experiencing repeat technical bugs.
3. **Self-Service Login Recovery:** Add one-tap WhatsApp OTP login recovery to reduce Account Access tickets by an estimated 40%.

