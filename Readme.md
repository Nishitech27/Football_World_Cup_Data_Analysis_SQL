# ⚽ Football World Cup Data Analysis

**Transforming football tournament data into meaningful insights using PostgreSQL.**

---

## 📌 Project Overview

This project analyzes a **Football World Cup tournament dataset** using SQL to uncover insights into team performance, player statistics, match events, stadium utilization, and overall tournament trends.

The project demonstrates how SQL can be used to transform raw sports data into meaningful business intelligence through data exploration, aggregation, joins, Common Table Expressions (CTEs), window functions, and executive reporting.

---

## 🎯 Project Objectives

- 🏆 Analyze tournament participation and structure.
- ⚽ Evaluate team performance throughout the tournament.
- 👤 Analyze player statistics and squad market values.
- 📈 Study match events and playing patterns.
- 🏟️ Perform stadium and referee analysis.

---

## 🗂️ Dataset Description

The project uses a normalized football tournament dataset consisting of **10 relational tables**.

| 📋 Table Name | 📝 Description |
|---|---|
| `teams` | Participating national teams |
| `squads_and_players` | Player information and squad details |
| `matches` | Match results and scores |
| `matches_detailed` | Detailed match information |
| `match_team_stats` | Team performance statistics |
| `match_events` | Goals, assists, cards, and match events |
| `match_lineups` | Starting XI and player minutes |
| `venues` | Stadium information |
| `referees` | Referee details |
| `tournament_stages` | Tournament stages |

---

## 📁 Project Structure

```text
Football-World-Cup-Tournament-Analytics/
│
├── 📂 Dataset/
│   └── CSV dataset files
│
├── 📂 SQL/
│   ├── schema.sql
│   ├── import_data.sql
│   ├── queries.sql
│   └── advanced_queries.sql
│
├── 📄 insights.md
│
└── 📄 README.md
```

---

## 🛠️ Tools & Technologies

- 🐘 **PostgreSQL** – Database management and SQL analysis.
- 💻 **VS Code** – Code editor for SQL development.
- 🐙 **GitHub** – Version control and project management.

---

## 💻 SQL Concepts Demonstrated

### 🔹 SQL Fundamentals
- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- Aggregate Functions
- CASE WHEN

### 🔹 Joins & Data Integration
- INNER JOIN
- Multiple Table Joins
- UNION ALL

### 🔹 Advanced SQL Analytics
- Common Table Expressions (CTEs)
- Window Functions
- Ranking Functions
- Data Aggregation
- Analytical Queries

---

## 🔍 Business Questions Solved

### 🏆 1. Tournament Overview
- 🌍 Total participating teams
- 🏅 Tournament stages
- 🏟️ Stadium analysis
- 🌐 Confederation analysis
- 📊 FIFA ranking analysis

### ⚽ 2. Match & Team Performance
- 🔥 Highest-scoring matches
- ⚽ Goal statistics
- 📈 Goal difference analysis
- 🎯 Expected Goals (xG)
- 📊 Team possession analysis
- 🏟️ Stadium utilization
- 🧑‍⚖️ Referee analysis

### 👤 3. Player Analytics
- ⚽ Position-wise player distribution
- 💰 Squad market value analysis
- 🏟️ Club representation
- 📋 Match event analysis
- ⏱️ Playing time analysis
- 👥 Starting XI analysis

---

## 📊 Project Statistics

| 📌 Metric | 🔢 Count |
|---|---:|
| 🗂️ Relational Tables | **10** |
| 📄 CSV Datasets | **10** |
| 💻 SQL Analytical Queries | **39** |
| 🌍 National Teams | **48** |
| 👤 Players | **1,248** |
| ⚽ Tournament Matches | **89** |
| 🏟️ Stadiums | **16** |

---

## 💡 Key Insights

- 🌍 Analyzed performance across **48 national teams**.
- 👤 Evaluated **1,248 players** participating in the tournament.
- ⚽ Analyzed **89 tournament matches** hosted across **16 stadiums**.
- 📊 Performed team performance analysis using goals, possession, and expected goals (xG).
- 🏅 Identified top-performing players based on market value, playing time, and match events.
- 📈 Developed analytical reports using advanced SQL techniques.

📌 **For detailed findings and analytical results, refer to the [Insights Report](insights.md).**

---

## 🎓 Learning Outcomes

This project strengthened practical knowledge of:

- 🗄️ Relational Database Analysis
- 🔎 Data Exploration Using SQL
- 📊 Business-Oriented Reporting
- ⚽ Sports Analytics
- 💡 Data-Driven Decision Making

---

## 🚀 Conclusion

This project demonstrates how SQL can be applied to analyze a real-world football tournament database and generate meaningful insights for coaches, analysts, tournament organizers, and decision-makers.

Through this project, I gained practical experience in handling relational datasets, writing analytical SQL queries, and transforming raw data into meaningful business insights.

---

⭐ **If you find this project interesting, feel free to explore the SQL queries and analytical findings!**
