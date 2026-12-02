# Student Segmentation for Social-Media-Based Study Support

A simulated consulting engagement for a hypothetical EdTech firm: which college
students should it serve first with a study-support product built on messaging and
social platforms? Based on a survey of 200 college students in Maharashtra.

> This is a simulated engagement. All figures are proposed or estimated. No revenue, cost or business impact is claimed.

## Proposed answer
A staged launch: first wave Connected group learners (est. 39% of students) and
Comfortable, not yet active (26%); second wave Sceptical of college tools (15%);
Keen but hesitant to ask (21%) later.

## Key results
- 85% of students want their college to use digital tools more; 53% already use
  social media for study often or daily.
- Recalled 2020-22 access is the clearest divide: rural students 29.9 versus urban 67.0
  on a 0-100 index; laptop ownership 14.5% versus 63.7%.
- Recalled dropout consideration: 59.7% (lowest access) versus 24.2% (highest); in a
  logistic regression only rural residence stood out (odds ratio 3.2).
- Four personas found with k-means (k = 4); 12 pre-planned tests with Holm correction.
- BA deliverables: charter, stakeholder map and RACI, as-is and to-be, traceability matrix, options analysis, RAID log, roadmap with decision gates, KPI plan.

## What is in this repository
| Folder | Contents |
| --- | --- |
| report/ | Four-page report (with limitations) and a one-page requirements summary |
| deck/ | 10-slide recommendation deck |
| dashboard/ | Power BI file, PDF export and screenshots |
| sql/ | MySQL scripts: load and checks, indices, test cross-checks, segment view |
| data/ | Summary tables (no respondent-level data) |
| ba deliverables/ | Eight page PDF |

## Method in brief
Data cleaning; a difficulty index (Cronbach's alpha 0.80) and an
access index; rank-based and chi-square tests; logistic regression (solved in Excel);
k-means clustering; requirements with MoSCoW priorities. Tools: Excel, MySQL, Power BI.

## Limitations
Self-selected sample of 200; 2020-22 answers are recalled; associations, not causes;
the dropout question is tied to 2020-22 difficulties and is not current risk; personas
are descriptions and moderately stable. Details are in the report.

## Author
Ms. Alisha Liz Varghese, economics professor moving into business analysis.
alisha.liz1195@gmail.com
