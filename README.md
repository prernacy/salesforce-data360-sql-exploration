# Data Exploration with Data 360 SQL Queries

Hands-on SQL queries, practice notes, and Salesforce DX project files completed for the *Data Exploration with Data 360 SQL Queries* Trailhead badge.

## Topics Covered

- *Simple Queries:* Writing SELECT statements and querying Data 360 objects in Query Editor.
- *Filtering & Sorting:* Refining result sets using WHERE, ORDER BY, and LIMIT.
- *Aggregations:* Summarizing metrics with COUNT, SUM, AVG, MIN, MAX, and GROUP BY.
- *Joins:* Combining records across multiple Data 360 objects using JOIN.
- *Advanced SQL:* Applying subqueries and advanced analytical expressions for deeper exploration.

## Project Structure

text
data-360-sql-queries/
├── force-app/main/default/   # Retrieved Salesforce org metadata
├── manifest/package.xml      # Metadata manifest for Salesforce CLI retrieval
├── sql-queries/              # Practice SQL scripts and module notes
└── sfdx-project.json         # Salesforce DX project configuration


## Setup & Usage

1. *Clone the repository:*
   bash
   git clone [https://github.com/](https://github.com/)<your-username>/data-360-sql-queries.git
   cd data-360-sql-queries
   
2. *Authorize your Salesforce org in VS Code:*
   Run SFDX: Authorize an Org from the Command Palette (Ctrl+Shift+P) or run:
   bash
   sf org login web
   
3. *Retrieve metadata (optional):*
   bash
   sf project retrieve start --manifest manifest/package.xml
   

## Tech Stack

- Salesforce Data 360 (Query Editor & SQL)
- Salesforce CLI (sf) & Salesforce DX
- Visual Studio Code & GitHub