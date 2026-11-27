# Week 2: Chinook Sales and Revenue Summary

## Problem
After profiling the Chinook database in Week 1, I wanted to answer the questions a business would actually ask: where does the money come from, which products and artists earn the most, and is revenue growing?

## Approach
To do this, I used `SUM`, `GROUP BY`, `EXTRACT` and my first `JOIN` queries in PostgreSQL to break revenue down by country, year, month, customer, genre and artist. After each breakdown I checked that the pieces added up to the total, which is $2,328.60.

## SQL files
- `revenue_by_country_and_year.sql`: revenue per country, and per year
- `top_5_months.sql`: the five highest-revenue months
- `revenue_by_genre.sql`: revenue per genre (joins invoice_line, track and genre)
- `top_5_artists.sql`: top five artists (joins invoice_line, track, album and artist)

## Findings
- Total revenue is $2,328.60, from invoices dated 1 Jan 2021 to 22 Dec 2025.
- The USA brings in the most at $523.06 (about 22.5% of the total), followed by Canada ($303.96), France ($195.10), Brazil ($190.10) and Germany ($156.48).
- Revenue is flat year to year, between about $450 and $480, with a peak in 2022 ($481.45). There is no growth trend.
- Most months earn exactly $37.62, which looks artificial. The highest months were Jan 2022 ($52.62), Apr 2023 ($51.62) and Jun 2023 ($50.62).
- Customer spending is very even. The top customer spent $49.62 and the fifth $45.62, so there is no single big spender.
- Rock earns $826.65, about 35% of revenue, and the top four genres (Rock, Latin, Metal, Alternative and Punk) make up nearly three quarters.
- The top artists are Iron Maiden ($138.60), U2 ($105.93), Metallica ($90.09), Led Zeppelin ($86.13) and Lost ($81.59).

## Data quirks I found
- "Lost" is actually a TV series stored in the artist table, so the "top artists" list mixes bands and TV shows, which I found interesting.
- Opera is not included in the genre results because no Opera track was ever bought. A plain JOIN only keeps rows that have a match.

## What I learned
- A JOIN is a look-up: a purchase only stores a track number, and the track table says what that number is.
- When Postgres reports a syntax error "near" a word, the real mistake is usually on the line before it.
- Checking a breakdown against the known total catches mistakes early.

## Why it matters
Revenue is concentrated in a few countries and genres, with Rock alone making up about 35%, but it is spread fairly evenly across artists and customers, and it is flat over time. A real analyst would flag these facts, and would also flag the data quirks before anyone trusted a "top artists" ranking.
