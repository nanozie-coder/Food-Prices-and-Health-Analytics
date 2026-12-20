# IFPH — Impact of Food Prices on Health

**An evidence-based assessment of food affordability, nutritional vulnerability and strategic policy interventions in Nigeria and neighbouring countries.**

**Author:** Ndubuisi Anozie | **AMDOR Analytics Internship — Case Study 02** | December 2026

![Python](https://img.shields.io/badge/Python-Analytics-3776AB)
![SQL Server](https://img.shields.io/badge/SQL%20Server-Data%20Engineering-CC2927)
![Power BI](https://img.shields.io/badge/Power%20BI-Business%20Intelligence-F2C811)
![Deneb](https://img.shields.io/badge/Deneb-Vega--Lite-008080)

## Executive overview

IFPH integrates food market data, healthy diet affordability, undernourishment and employment indicators to support evidence-informed food security decisions. Nigeria is benchmarked against Benin, Cameroon, Chad and Niger.

![IFPH executive dashboard](visuals/IFPH_01_Executive_Overview.png)

### Key findings

| Nigeria indicator | Result |
|---|---:|
| Healthy diet unaffordability, 2024 | 79.3% |
| Population unable to afford a healthy diet, 2024 | 184.5 million |
| Share of affected population across five countries | 75.3% |
| Healthy diet cost growth, 2020–2024 | 38.4% |
| Increase in affected population, 2020–2024 | 19.7 million |
| Undernourishment, 2024 | 22.2% |
| Undernourishment change, 2020–2024 | +6.6 percentage points |

Nigeria recorded the largest absolute affordability burden and the largest increase in undernourishment among the study countries during 2020–2024. Niger had the highest unaffordability prevalence and Chad the highest undernourishment prevalence in 2024.

## Project objectives and scope

- Assess healthy diet affordability and regional disparities.
- Examine food price pressures and selected staple commodity trends.
- Investigate associations between food prices, affordability and undernourishment.
- Explore potential health implications and structural economic context.
- Propose actionable policy interventions and monitoring priorities.

Primary comparative period: **2020–2024**. Extended historical period: **2017–2024**. The originally intended 2025 endpoint was adjusted to match consistent affordability data availability.

## Regional benchmark — 2024

| Country | Diet cost (source units) | Unable to afford (%) | Affected population (millions) | Undernourishment (%) |
|---|---:|---:|---:|---:|
| Nigeria | 4.72 | 79.3 | 184.5 | 22.2 |
| Niger | 4.98 | 86.3 | 23.3 | 12.9 |
| Chad | 3.95 | 64.1 | 13.0 | 33.6 |
| Cameroon | 4.38 | 56.8 | 16.5 | 4.9 |
| Benin | 3.39 | 53.4 | 7.7 | 11.1 |

[Source: D05 country benchmark](reports/D05_2024_Country_Benchmark.csv)

## Analytical architecture

```mermaid
flowchart LR
 A[FAO / World Bank / OWID / ILO] --> B[Python ETL]
 B --> C[SQL Server]
 C --> D[Statistical analysis]
 C --> E[Power BI / DAX / Deneb]
 D --> F[Executive findings]
 E --> F
 F --> G[Policy recommendations]
```

The model separates annual country indicators, monthly inflation and market-level observations, using shared country and year dimensions. The integrated dataset contains 40 country-year records, including 25 primary-period observations, and 480 country-month records.

Market-level inflation is aggregated using monthly country medians, followed by annual averages of monthly medians. These estimates are not official national CPI rates; source units and scaling require metadata confirmation.

## Interactive Power BI dashboard

### 01 — Executive overview
See the dashboard at the top of this README.

### 02 — Food price dynamics
Monthly trends, regional market inflation and commodity pressure. Beans recorded the highest average inflation among the selected Nigerian commodity series in 2020–2024.

![Food price dynamics](visuals/IFPH_02_Food_Price_Dynamics.png)

### 03 — Healthy diet affordability
Historical cost growth, affordability gaps and affected population.

![Healthy diet affordability](visuals/IFPH_03_Healthy_Diet_Affordability.png)

### 04 — Nutrition and structural factors
Undernourishment trends, statistical associations and employment structure.

![Nutrition and structural factors](visuals/IFPH_04_Nutrition_Structural_Factors.png)

### 05 — Policy and strategic intelligence
Proposed risk screening, intervention priorities and phased implementation roadmap.

![Policy and strategic intelligence](visuals/IFPH_05_Policy_Strategic_Intelligence.png)

[Download Power BI project](powerbi/IFPH_Impact_of_Food_Prices_on_Health.pbix) | [Power BI theme](powerbi/IFPH_PowerBI_Theme.json)

## Statistical evidence

Nigeria, 2017–2024 (eight annual observations):

| Relationship | Pearson r | Nominal p-value |
|---|---:|---:|
| Healthy diet cost / unaffordability | 0.9543 | 0.0002 |
| Unaffordability / undernourishment | 0.9693 | 0.0001 |
| Food inflation / unaffordability | 0.6214 | 0.1001 |
| Food inflation / undernourishment | 0.6930 | 0.0567 |

![Affordability and nutrition relationship](visuals/D05_06_Affordability_Nutrition_Relationship.png)

The pooled regional Pearson association between unaffordability and undernourishment was much weaker (r = 0.0957). Findings are exploratory: shared trends, small samples, repeated country observations and omitted variables limit inference. Nominal p-values are not adjusted for multiple testing. Correlation does not establish causation.

[Full statistical findings](reports/D05_Consolidated_Analytical_Findings.txt) | [All analytical visuals](visuals/)

## Strategic recommendations

| Priority | Intervention |
|---|---|
| Immediate | Targeted food affordability support and nutrition assistance |
| High | Staple supply resilience, storage and distribution improvements |
| High | Agricultural productivity and post-harvest loss reduction |
| Ongoing | Food market intelligence and nutritional monitoring |

Proposed implementation horizons: immediate response (0–6 months), market stabilisation (6–18 months), structural resilience (18–36 months). Risk thresholds and timelines are project-specific proposals, not official classifications or commitments.

## Final deliverables

- [Final analytical report — PDF](reports/D09_IFPH_Final_Analytical_Report.pdf)
- [Final analytical report — Word](reports/D09_IFPH_Final_Analytical_Report.docx)
- [Executive presentation — PDF](reports/D09_IFPH_Executive_Presentation.pdf)
- [Executive presentation — PowerPoint](reports/D09_IFPH_Executive_Presentation.pptx)
- [Power BI dashboard](powerbi/IFPH_Impact_of_Food_Prices_on_Health.pbix)

## Repository structure

| Directory | Purpose |
|---|---|
| [data/raw](data/raw/) | Original source datasets and external download documentation |
| [data/processed](data/processed/) | Analysis-ready datasets |
| [notebooks](notebooks/) | Python extraction, integration and statistical analysis |
| [sql](sql/) | SQL Server database and reporting scripts |
| [powerbi](powerbi/) | Interactive dashboard and theme |
| [reports](reports/) | Quality reports, statistical outputs and final documents |
| [visuals](visuals/) | Seven analytical charts and five dashboard screenshots |

## Reproduction

1. Clone or download this repository.
2. Install Python/Jupyter, pandas, NumPy, SciPy, matplotlib, SQLAlchemy and pyodbc; configure SQL Server and an appropriate ODBC driver.
3. Adapt notebook project paths to your local directory structure and SQL Server connection settings.
4. Obtain the original World Bank archive if rebuilding the raw extraction. See [external dataset instructions](data/raw/external_downloads/README.md). The oversized global archive is intentionally excluded.
5. Run [D02 extraction](notebooks/D02_01_WorldBank_Food_Price_Data_Validation.ipynb), then [D03 integration and database loading](notebooks/D03_01_Data_Cleaning_and_Integration.ipynb).
6. Review the SQL scripts and run [D05 statistical analysis](notebooks/D05_01_Statistical_and_Exploratory_Analysis.ipynb).
7. Open the PBIX in Power BI Desktop; configure its SQL Server data source before refreshing. Deneb supports the custom visual specifications.

Existing processed datasets and reports can be used without downloading the entire global archive. Exact reproduction depends on source snapshot availability and local configuration.

## Data sources and limitations

- [FAOSTAT](https://www.fao.org/faostat/) — food security and nutrition.
- [World Bank Food Prices for Nutrition](https://www.worldbank.org/en/programs/icp/brief/foodpricesfornutrition) — healthy diet affordability.
- [World Bank Real-Time Food Prices](https://microdata.worldbank.org/index.php/catalog/4483/study-description) — market-level estimates.
- [Our World in Data](https://ourworldindata.org/) — harmonised indicators.
- [ILOSTAT](https://ilostat.ilo.org/data/) — employment estimates.
- AMDOR Analytics — initial case study datasets.

Market estimates may include modelled observations and uneven coverage. Healthy diet cost and inflation source units require metadata confirmation. National averages mask local variation; employment shares are contextual rather than direct measures of productivity or income. Clinical outcomes and intervention effectiveness were not measured. Source data remain subject to their respective licensing conditions.

## Project status

D01–D09 analytical work and final deliverables completed. D10 repository documentation completed; internship submission pending confirmation.

## Author

**Ndubuisi Anozie** — Applied data analytics, business intelligence and evidence-informed decision support.

Developed as part of the AMDOR Analytics Internship, December 2026.

---

## Intellectual Property & Commercial Licensing

© 2026 Ndubuisi Anozie. All rights reserved in original materials authored and owned by Ndubuisi Anozie. Third-party and contributor rights, existing licences and applicable law remain unaffected.

Educational, internship and collaborative materials remain subject to their respective ownership and authorisation requirements.

For authorised reuse or commercial licensing, contact the repository owner. See [LICENSE.md](LICENSE.md).
