# 🎾 Game Analytics: Unlocking Tennis Data

## 📖 Project Overview
This project builds an end-to-end data pipeline to analyze tennis competitions, venues, and player rankings. It extracts real-time data from the **SportRadar API**, stores it in a **MySQL Database**, and visualizes insights using a **Streamlit Dashboard**.

## 🛠️ Tech Stack
* **Language:** Python (Pandas, Requests)
* **Database:** MySQL (SQLAlchemy)
* **Frontend:** Streamlit
* **API:** SportRadar (Tennis v3)

## 📂 Files Description
1.  **`etl_script.py`**: Python script that extracts data from the API and loads it into MySQL.
2.  **`analysis_queries.sql`**: SQL queries used to answer business questions (e.g., finding top players, venue distribution).
3.  **`app.py`**: The Streamlit web application code for the interactive dashboard.

## 🚀 How to Run
1.  **Setup Database:** Run the SQL schema setup in MySQL Workbench.
2.  **Run ETL Pipeline:**
    ```bash
    python3 etl_script.py
    ```
3.  **Launch Dashboard:**
    ```bash
    python3 -m streamlit run app.py
    ```

## 📊 Key Insights
* Analyzed player rankings distributions.
* Visualized top countries by number of competitors.
* Mapped venues and stadiums across different timezones.
