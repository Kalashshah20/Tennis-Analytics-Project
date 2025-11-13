import requests
import pandas as pd
from sqlalchemy import create_engine

# --- CONFIGURATION ---
# PASTE YOUR KEY HERE
API_KEY = 'gAcwmWjmbFldq8yrQ5tigS2nBWYIHEmfh0SW25io' 

# DATABASE PASSWORD
DB_PASS = 'root1234' 

# --- SETUP ---
DB_CONNECTION_STR = f'mysql+mysqlconnector://root:{DB_PASS}@localhost/tennis_analytics'
db_connection = create_engine(DB_CONNECTION_STR)

def fetch_data(endpoint):
    url = f"https://api.sportradar.com/tennis/trial/v3/en/{endpoint}.json?api_key={API_KEY}"
    print(f"Attempting to fetch: {endpoint}...")
    response = requests.get(url)
    
    if response.status_code == 200:
        print(f"✅ Success! Found data for {endpoint}")
        return response.json()
    else:
        print(f"❌ Failed to fetch {endpoint}. Error Code: {response.status_code}")
        return None

def load_rankings():
    data = fetch_data("double_competitors_rankings")
    
    if data:
        competitors, rankings = [], []
        
        for r in data.get('rankings', []):
            comp = r.get('competitor', {})
            
            # --- THE FIX: Skip players with no ID ---
            c_id = comp.get('id')
            if not c_id:
                continue 

            # Prepare Competitor Data
            competitors.append({
                'competitor_id': c_id,
                'name': comp.get('name'),
                'country': comp.get('country', 'Unknown'),
                'country_code': comp.get('country_code', 'UNK'),
                'abbreviation': comp.get('abbreviation', 'UNK')
            })
            
            # Prepare Ranking Data
            rankings.append({
                'rank_position': r.get('rank'),
                'movement': r.get('movement'),
                'points': r.get('points'),
                'competitions_played': r.get('competitions_played'),
                'competitor_id': c_id
            })
            
        print(f"Saving {len(rankings)} valid rankings to database...")
        
        # Save to SQL (ignore duplicates)
        pd.DataFrame(competitors).drop_duplicates('competitor_id').to_sql('Competitors', db_connection, if_exists='append', index=False)
        pd.DataFrame(rankings).to_sql('Competitor_Rankings', db_connection, if_exists='append', index=False)
        print("🎉 Rankings Data Successfully Loaded!")
    else:
        print("⚠️ No data found to save.")

if __name__ == "__main__":
    load_rankings()