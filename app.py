import streamlit as st
import pandas as pd
from sqlalchemy import create_engine

# --- CONFIGURATION ---
# UPDATE YOUR PASSWORD HERE IF NEEDED
DB_PASS = 'root1234'
DB_CONNECTION_STR = f'mysql+mysqlconnector://root:{DB_PASS}@localhost/tennis_analytics'
db_connection = create_engine(DB_CONNECTION_STR)

# --- PAGE SETUP ---
st.set_page_config(page_title="Tennis Analytics", layout="wide")
st.title("🎾 Tennis Rankings Explorer")

# --- SIDEBAR FILTERS ---
st.sidebar.header("Filters")
rank_range = st.sidebar.slider("Select Rank Range", 1, 200, (1, 50))
search_name = st.sidebar.text_input("Search Competitor Name")

# --- MAIN DATA: RANKINGS ---
st.subheader(f"Top Rankings (Ranks {rank_range[0]} - {rank_range[1]})")

# SQL Query
query = f"""
    SELECT 
        r.rank_position as 'Rank',
        c.name as 'Player',
        c.country as 'Country',
        r.points as 'Points',
        r.movement as 'Movement'
    FROM Competitor_Rankings r
    JOIN Competitors c ON r.competitor_id = c.competitor_id
    WHERE r.rank_position BETWEEN {rank_range[0]} AND {rank_range[1]}
"""

# Add search filter if user typed something
if search_name:
    query += f" AND c.name LIKE '%%{search_name}%%'"

query += " ORDER BY r.rank_position ASC"

# Run Query and Show Table
try:
    df_rankings = pd.read_sql(query, db_connection)
    st.dataframe(df_rankings, use_container_width=True)
except Exception as e:
    st.error(f"Error connecting to database: {e}")

# --- CHARTS SECTION ---
st.divider()
col1, col2 = st.columns(2)

with col1:
    st.subheader("🌍 Players per Country")
    # SQL Query for Country Chart
    country_query = """
        SELECT country, COUNT(*) as count 
        FROM Competitors 
        GROUP BY country 
        ORDER BY count DESC 
        LIMIT 10
    """
    try:
        df_countries = pd.read_sql(country_query, db_connection)
        st.bar_chart(df_countries.set_index("country"))
    except:
        st.write("No country data found.")

with col2:
    st.subheader("📊 Points Distribution")
    # Simple line chart of points
    if not df_rankings.empty:
        st.line_chart(df_rankings.set_index("Player")['Points'])