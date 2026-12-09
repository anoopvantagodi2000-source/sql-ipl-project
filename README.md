# IPL Dataset Analytics

## Overview

This project analyzes historical Indian Premier League (IPL) data using PostgreSQL and SQL.

The objective is to extract meaningful insights from ball-by-ball records, match information and umpire data using SQL queries, filtering, grouping and aggregation.

## Project Structure
```text
.
├── 001_init
│   ├── create_database.sql
│   └── create_user.sql
├── output
│   ├── extra_run_conceded_by_each_team_in_2016.txt
│   ├── no_of_matches_played_per_year.txt
│   ├── top_10_batsman_for_rcb.txt
│   ├── top_10_bowlers_in_2015.txt
│   └── total_matches_won_by_each_team.txt
├── queries
│   ├── bowler_economy.sql
│   ├── extra_runs_conceded.sql
│   ├── top_10_run_getters_rcb.sql
│   ├── total_matches_played_per_year.sql
│   └── total_matches_won_each_team.sql
├── README.md
├── resources
│   ├── deliveries.csv
│   ├── matches.csv
│   └── umpires.csv
└── schemas
    ├── deliveries.sql
    └── matches.sql
```

## Prerequisites

- PostgreSQL
- PostgreSQL command-line client (`psql`)
- Git

## Database Configuration

| Property | Value |
|---|---|
| Database | `ipl` |
| Username | `anoop` |

## Setup Instructions

### 1. Clone the repository

```bash
git clone  https://github.com/anoopvantagodi2000-source/sql-ipl-project
```

### 2. Initialize the database

Create the database and user by executing the initialization scripts.

```bash
psql -U postgres -f 00_init/create_database.sql
psql -U postgres -f 00_init/create_user.sql
```

### 3. Create database tables

Execute the schema files:

```bash
psql -U anoop -d ipl -f schema/matches.sql
psql -U anoop -d ipl -f schema/deliveries.sql
```

### 4. Import CSV data

Import the following CSV files into their respective tables:

- `resources/matches.csv`
- `resources/deliveries.csv`

Ensure that the CSV column order and data types match the corresponding table definitions.

### 5. Execute SQL queries

Execute the SQL files individually:

```bash
psql -U anoop -d ipl -f total_matches_played_per_year.sql

psql -U anoop -d ipl -f queries/total_matches_won_each_team.sql

psql -U anoop -d ipl -f queries/querys/extra_runs_conceded.sql

psql -U anoop -d ipl -f queries/bowler_economy.sql

psql -U anoop -d ipl -f queries/top_10_run_getters_rcb.sql
```

## Analysis

The project covers the following analyses:

### 1. Matches Played by Team per Season

Analyzes the number of matches played by each team across different IPL seasons.

### 2. Matches Won by Each Team per Year

Analyzes the number of matches won by each team across different IPL seasons.

### 3. Extra Runs Conceded per Team in 2016

Identifies the extra runs conceded by each bowling team during the 2016 IPL season.

### 4. Top 10 Economical Bowlers in 2015

Identifies the top 10 most economical bowlers based on their bowling economy rates during the 2015 IPL season.

### 5. Top 10 Run Scorers for Royal Challengers Bangalore

Identifies the top 10 batsmen based on total runs scored while playing for Royal Challengers Bangalore (RCB).




## Data Sources

- [IPL Dataset – Kaggle](https://www.kaggle.com/manasgarg/ipl/version/5)
- Umpire country information: Additional source used to identify the country of origin of umpires.

## Technologies Used

- PostgreSQL
- SQL
- Git
- GitLab