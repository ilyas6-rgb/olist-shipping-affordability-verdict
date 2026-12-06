# olist-shipping-affordability-verdict
End-to-end e-commerce case study analyzing 100k Olist orders across Excel, MySQL, Power BI, and Python to evaluate shipping affordability vs. delivery speed.


# The Data Verdict: Shipping Affordability vs. Delivery Speed (Olist E-Commerce Case Study)

An end-to-end business analytics capstone examining nearly **100,000 real Brazilian e-commerce orders from Olist (2016–2018). Presented as a structured strategic debate, this project evaluates whether a marketplace with limited budget should invest in **faster delivery** or **more affordable shipping**.



### 📖 Read the Full Project Breakdown on Substack
* **Part 1 (Technical Workflow):** [How We Cleaned, Modeled, and Connected 100,000 E-Commerce Orders Across 4 Data Tools](https://ilyasbalogun.substack.com/p/how-we-cleaned-modeled-and-connected?r=6lp9v6)
* **Part 2 (Business Findings & Verdict):** *[The Results from Nearly 100,000 Real E-commerce Orders](https://ilyasbalogun.substack.com/p/the-results-from-nearly-100000-real?r=6lp9v6&utm_campaign=post&utm_medium=web)*




## 🎯 Executive Summary & Strategic Verdict

Using a trailing 12-month baseline (**R$11.8M** annual cash inflow), our team tested both sides of the debate:

1. **Delivery Reliability Is Already Strong (`93.34%` On-Time):** While late orders sharply reduce customer review scores, over nine in ten orders already arrive on schedule. Logistics reliability should be **protected**, not rebuilt from scratch.
2. **Budget Shoppers Face a Hidden "Shipping Tax":** Orders priced at **R$50 or less** carry an average shipping burden of **56.78%** (affecting **~17,600 orders/year**). Because these customers continue buying organically despite high freight ratios, lowering that barrier represents a business opportunity rather than damage control.
3. **Recommended Action — Targeted 20% Shipping Relief:** Instead of margin-destroying blanket free shipping, we recommend piloting a **20% freight discount** strictly for orders **≤ R$50** with a **> 30% shipping burden**.
4. **Break-Even & 3-Year Upside:** The targeted segment only requires a **7.7% order uplift** to break even on the subsidy, with realistic growth scenarios (10%–25% uplift) generating up to **R$175.7k in net additional value** over three years.



## 🛠️ Four-Tool Analytics Pipeline

| Tool | Role in Pipeline | Key Outputs |
| :--- | :--- | :--- |
| **Excel** | Initial data audit & profiling | Identified row-count mismatches across 9 raw CSV tables (`99,441` orders vs. `112,650` items and `99,224` reviews) |
| **MySQL** | Schema enforcement & grain control | Stripped hidden carriage-return characters (`TRIM`), cast strict types, and built one-row-per-order views (`order_base`: `99,441` rows; `order_analysis`: `95,824` completed reviewed orders) |
| **Power BI** | Star-schema modeling & executive BI | Built disconnected `DimState` and `DimDate` lookup tables to prevent double-counting across overlapping views; designed a 3-page interactive report |
| **Python** | Statistical modeling & forecasting | Built a 3-year break-even financial model, ran standardized OLS regression on freight drivers (`R² = 0.576` using Haversine distance & product weight), and mapped supply-demand gaps across all 27 Brazilian states |



## 📂 Repository Structure

* **`/python`** — Jupyter Notebook (`pandas`, `numpy`, `statsmodels`, `scikit-learn`, `matplotlib`) covering Haversine distance calculation, OLS freight regression, state supply-demand gaps, and the 3-year subsidy forecast.
* **`/powerbi`** — Data model schema and visual exports of the 3-page executive dashboard.
* **`/presentation`** — Final capstone slide deck (*The Data Verdict*).
* **`/sql`** — MySQL cleaning scripts, type-casting queries, and CTE-based `order_base` and `order_analysis` view definitions.



## 📊 Dataset Source

Raw marketplace data sourced from the public [Brazilian E-Commerce Public Dataset by Olist on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (9 relational CSV tables covering 2016–2018).
