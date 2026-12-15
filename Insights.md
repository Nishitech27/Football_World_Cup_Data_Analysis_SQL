# ⚽ Football World Cup Data Analysis | SQL Project


Turning Football Data into Meaningful Insights Using SQL


---

## 📌 Project Overview

This project focuses on analyzing a comprehensive Football World Cup tournament dataset using **SQL** to uncover meaningful insights into team performance, player statistics, match events, stadium utilization, and tournament trends.

The analysis demonstrates how SQL can transform raw relational data into actionable insights that support data-driven decision-making in sports analytics.

## 🎯 Project Objectives

- Analyze overall tournament statistics and participation.
- Evaluate team performance using goals, possession, FIFA rankings, and Elo ratings.
- Explore player statistics, market values, and club representation.
- Analyze match events, including goals, assists, and disciplinary actions.
- Examine stadium utilization and referee assignments.
- Generate meaningful insights through SQL queries and analytical techniques.

---

## 📊 Dataset Overview

The project uses a normalized relational database consisting of **10 interconnected tables** covering different aspects of the tournament.

### 📁 Database Tables

| Table Name           | Description                             |
| :------------------- | :-------------------------------------- |
| `teams`              | Participating national teams            |
| `squads_and_players` | Player information and squad details    |
| `matches`            | Match results and scores                |
| `matches_detailed`   | Detailed match information              |
| `match_team_stats`   | Team performance statistics             |
| `match_events`       | Goals, assists, cards, and match events |
| `match_lineups`      | Starting XI and player minutes          |
| `venues`             | Stadium and venue information           |
| `referees`           | Match referee details                   |
| `tournament_stages`  | Tournament stages and structure         |

### 📈 Dataset Statistics

| Metric               |     Value |
| :------------------- | --------: |
| 🌍 Total Teams       |    **48** |
| 👤 Total Players     | **1,248** |
| ⚽ Total Matches      |    **89** |
| 🏟️ Total Venues     |    **16** |
| 🏆 Tournament Stages |     **7** |

---

# 💡 Key Findings & Insights

## 🏆 1. Tournament Overview

- 🌍 The tournament features 48 participating national teams.
- 👤 A total of 1,248 players are registered across all participating teams.
- ⚽ The dataset includes 89 completed matches.
- 🏟️ Matches were hosted across 16 different stadiums located in multiple host cities.
- 🏅 The competition consists of 7 tournament stages, including group and knockout rounds.

## 🌐 2. Confederation Analysis

- ⚽ Teams represent multiple football confederations, providing a diverse international competition.
- 🌍 Confederation-wise team distribution highlights participation from Europe, South America, Asia, Africa, North America, and Oceania.
- 📊 Average FIFA rankings vary across confederations, indicating differences in overall competitive strength.

## 🏅 3. Team Rankings

- 📈 Top-ranked teams entered the tournament with strong FIFA rankings and high Elo ratings.
- 🔍 Comparing FIFA rankings with Elo ratings provides additional insights into team strength and competitive performance.

## 🏟️ 4. Stadium Analysis

- 🏟️ Tournament matches were hosted in stadiums with varying seating capacities.
- 👥 Larger venues were primarily allocated for high-profile matches and later tournament stages.
- 📊 Average stadium capacity reflects the tournament's ability to accommodate large audiences.

---

## 💼 Business Value

The tournament overview analysis helps stakeholders:

- 🌍 Understand tournament scale and international participation.
- ⚽ Evaluate regional representation across football confederations.
- 🏅 Assess team strength using FIFA and Elo rankings.
- 🏟️ Analyze venue utilization and hosting capacity.
- 📊 Establish a foundation for deeper match, player, and performance analytics.

---

# ⚽ Match & Team Performance Analysis

## 🔥 1. Goal Statistics

- ⚽ A total of 216 goals were scored across 89 matches.
- 📊 The average goal-scoring rate was **2.43 goals per match**.
- 🏆 Germany vs. Curaçao was the highest-scoring match, ending 7–1 (8 goals).
- 🔥 Several matches featured six or more total goals, highlighting the tournament's attacking style of play.

## 📈 2. Team Performance

- ⚽ Germany, France, and the Netherlands finished among the tournament's highest-scoring teams, with 10 goals each.
- 🏅 France recorded the best overall goal difference (+8), demonstrating strong attacking and defensive performances.
- 📊 Most participating teams played between 3 and 5 matches, depending on their tournament progression.

## 🎯 3. Expected Goals (xG) Analysis

- 🔥 Germany vs. Curaçao also recorded the highest combined expected goals (xG).
- 📊 Comparing expected goals with actual goals provides deeper insights into finishing efficiency and attacking effectiveness.

## 🏟️ 4. Venue Analysis

- 🏟️ MetLife Stadium (New York/New Jersey) hosted the highest number of matches.
- 📊 Match distribution across venues reflects effective utilization of stadium infrastructure throughout the competition.

## 🧑‍⚖️ 5. Referee Analysis

- ⚖️ Match officiating responsibilities were distributed among referees, with several officials overseeing six matches each.
- 🤝 This allocation helps maintain fairness and consistency throughout the competition.

## ⚽ 6. Possession Analysis

- 📊 Spain recorded the highest average ball possession at **70.5%**.
- 🎯 Several top-performing teams consistently maintained possession above 55%, indicating strong midfield control and tactical discipline.

---

# 👤 Player & Match Event Analysis

## 👥 1. Player Distribution

The tournament features 1,248 registered players across four primary playing positions.

| Playing Position | Number of Players |
| :--------------- | ----------------: |
| 🛡️ Defenders    |               421 |
| 🎯 Midfielders   |               369 |
| 🔥 Forwards      |               313 |
| 🧤 Goalkeepers   |               145 |
| **Total**        |         **1,248** |

**Key Insights:**

- 🛡️ Defenders represent the largest group, with 421 players.
- 🎯 Midfielders account for 369 players.
- 🔥 Forwards account for 313 players.
- 🧤 Goalkeepers represent 145 players.

## 💰 2. Market Value Analysis

- 💎 Lamine Yamal and Erling Haaland are the highest-valued players in the tournament, each with a market value of €200 million.
-  🇫🇷 France possesses the highest overall squad market value, followed by England, Spain, and Portugal.
- 🔥 Forwards have the highest average market value among all playing positions, reflecting the premium placed on attacking talent.

## 🏟️ 3. Club Representation

- 🏆 Manchester City FC contributed the highest number of players to the tournament.
- ⚽ FC Bayern München and Paris Saint-Germain followed.
- 🌍 Several elite European clubs supplied a significant portion of the tournament's player pool, demonstrating their influence on international football.

## 🥅 4. Match Event Analysis

A breakdown of important match events recorded during the tournament:

| Match Event     | Total Count |
| :-------------- | ----------: |
| ⚽ Goals         |         216 |
| 🎯 Assists      |         146 |
| 🟨 Yellow Cards |          55 |
| 🟥 Red Cards    |           9 |

**Key Insights:**

- ⚽ A total of 216 goals and 146 assists were recorded.
- 🟨 Yellow cards (55) were significantly more common than red cards (9).
- 📺 A small number of VAR reviews were recorded, highlighting the use of technology in important match decisions.

## 🌟 5. Player Performance

- 🏅 Kylian Mbappé and Lionel Messi were involved in the highest number of recorded match events.
- ⚽ Several attacking players consistently contributed through goals and assists.

## 🏆 6. Team Event Analysis

- 📊 France recorded the highest number of match events, followed by Germany and Senegal.
- 🔥 Higher event involvement generally reflects increased attacking opportunities and overall match activity.

## ⏱️ 7. Playing Time Analysis

- 📊 Midfielders recorded the highest average playing time among all positions, followed by defenders.
- ⚽ This reflects the crucial role of midfield players in controlling possession and maintaining match tempo.

## 👥 8. Starting XI Analysis

- 📋 Most teams maintained a consistent starting lineup throughout the tournament.
- 🏆 Teams advancing further naturally accumulated more starting XI appearances due to playing additional matches.

---

# 🛠️ Technical Skills & SQL Concepts

This project demonstrates the practical application of SQL for relational database analysis and business intelligence.

| Skill / Concept                    | Application                                     |
| :--------------------------------- | :---------------------------------------------- |
| 🗄️ Relational Database Analysis   | Analyzing interconnected tournament tables      |
| 💻 SQL Query Development           | Extracting meaningful information               |
| 🔗 Joins                           | Combining data from multiple tables             |
| 📊 Aggregations                    | Calculating totals, averages, and distributions |
| 🧩 Common Table Expressions (CTEs) | Structuring complex analytical queries          |
| 📈 Window Functions                | Ranking and comparative analysis                |
| ⚽ Sports Analytics                 | Evaluating team and player performance          |
| 💡 Business Intelligence           | Converting data into actionable insights        |

---

# 📌 Project Summary

The **Football World Cup Tournament Analytics** project demonstrates how SQL can be used to analyze a large, normalized relational database containing team, player, match, event, venue, and referee information.

Throughout the project, SQL was used to transform raw tournament data into meaningful business insights by applying foundational and advanced analytical techniques.

### 🚀 Key Takeaways

- Developed practical experience in relational database analysis.
- Applied SQL joins, aggregations, CTEs, and window functions.
- Explored team performance and player statistics.
- Analyzed tournament trends and match events.
- Generated business-oriented insights from structured datasets.

## 🎯 Final Takeaway

This project showcases how SQL can be used not only for querying data but also for generating business intelligence, performance reports, and executive dashboards that support data-driven decision-making in sports analytics.

---

## ⭐ Explore the Project

⚽ Explore the SQL queries, discover the insights, and see how data brings football performance to life!

**If you find this project interesting, feel free to ⭐ the repository!**

---

\<p align="center">
&#x20; \<strong>📊 Data Analysis | 💻 SQL | ⚽ Football Analytics\</strong>
\</p>

