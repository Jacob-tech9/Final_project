# FixForward

**A data analytics project on spare-part access and e-waste prevention in Dutch Repair Cafés.**

A volunteer can diagnose a broken coffee maker and still send it home unrepaired if the right part is unavailable. FixForward uses repair records and a supplier catalogue snapshot to investigate where that happens and whether cafés could source verified parts together.

## Interactive Tableau dashboard

[Explore the FixForward dashboard on Tableau Public](https://public.tableau.com/app/profile/chiagoziem.nwobodo/viz/FixForwarddashboard/Fixforwaarddashboard) to compare monthly repair activity, category fix rates, and documented spare-part shortages.

## Findings at a glance

The analysis covers **50,016 repair attempts** recorded in the Netherlands from **2023 to 2025**. Of these, **30,591 were marked fixed**, an overall fix rate of **61.2%** across electrical and non-electrical products. The proposed pilot focuses on electrical appliances.

| Business question | Finding |
|---|---|
| Which product categories should Dutch Repair Cafés investigate first? | Coffee makers and vacuums had similar repair volumes (4,705 and 4,650 attempts), but coffee makers had a lower fix rate (48.3% vs. 58.8%). |
| In which categories are unavailable spare parts a common repair barrier? | Coffee makers had the most documented cases (103 across 30 reporting groups). Kettles had 60 cases but a higher share among cases with a recorded barrier (35.3% vs. 17.4% for coffee makers). |
| What parts can PartsNL supply for a small Senseo pilot, and at what prices? | The snapshot showed 86 of 88 listings marked in stock online. Identified listings included pad holders (€13.49–€26.49), water tanks (€11.99–€33.99), and seals (€7.49–€9.99). |

## Data and workflow

- **Repair records:** The [Open Repair Alliance dataset](https://openrepair.org/open-data/downloads/) provides the electrical and non-electrical repair records. The project combined these sources into a cleaned dataset of 130,724 records across the Netherlands, Belgium and Germany, then filtered to Dutch records for the main analysis. The source data is licensed under CC BY-SA 4.0.
- **Supplier snapshot:** The PartsNL Senseo catalogue provided a separate sample of listed parts, prices and stock status.
- **Python and Jupyter:** Cleaned and checked the data, compared repair outcomes and barriers, and summarised supplier prices and availability.
- **MySQL:** Built the relational database and measured how often shortages recurred across months and repair groups. A recurring shortage means at least one report in two or more distinct calendar months for the same group and product category.
- **Tableau:** Visualised monthly repair activity, category fix rates, and the difference between documented shortage counts and rates.

## Reproduce the notebook

1. Open `Fixforward_EDA_analysis.ipynb` in JupyterLab with `pandas`, `numpy` and `matplotlib` installed.
2. Place the cleaned inputs `all_repairs.csv` and `supplier_parts_clean.csv` in the notebook's working directory. These are the names the notebook expects.
3. Run the cells in order. The Dutch subset should contain **50,016 repair attempts**.

## Limitations

- **Missing reasons:** 9,312 of 13,806 Dutch cases marked end of life (67.4%) had no recorded barrier. Shortage rates describe cases with a recorded reason, and the ranking was not tested against a subset of groups with more complete reporting.
- **Part compatibility:** The repair-note preview included symptoms and suspected faults. Repeat demand for the same verified compatible part remains unconfirmed.
- **Supplier coverage:** A request to another supplier returned HTTP 403 (Forbidden), so the analysis used one PartsNL snapshot. Prices and stock status reflect the time of collection, and 53 of the 88 listings remained in a mixed review category.
- **Environmental impact:** The project identifies a barrier to extending appliance life. Estimating e-waste prevented would require follow-up on continued use, appliance weights, and evidence about what owners would have done without the repair.

## Recommendation

Pilot **case-by-case shared ordering for coffee makers**. Record the exact appliance model and part needed, verify compatibility, and combine confirmed orders where practical. Consider stocking a part once cafés see repeated requests for that same verified part.

Track the share of requests sourced, the share of part-dependent repairs completed, and whether repaired appliances remain in use at follow-up. Compare those outcomes with the cafés’ usual sourcing process where feasible.

## Author

Jacob Nwobodo
