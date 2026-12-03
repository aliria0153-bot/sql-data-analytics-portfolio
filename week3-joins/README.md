# Week 3: Chinook Customer and Orders Analysis

## Problem
After having a  looking at where Chinook's money comes from in Week 2, I wanted to know who the customers are and what they buy: who spends the most, whether there are repeat customers, which tracks sell best, and whether different countries buy different music.

## Approach
To do this, I used joins in PostgreSQL: plain `JOIN`s to link customers to invoices and purchases to tracks and genres, a `LEFT JOIN` to keep rows with no match, and a self-join on the employee table. I checked results against totals from previous  weeks as I went along.

## SQL files
- `top_10_customers.sql`: top 10 customers by total spend, with names
- `customers_not_7_orders.sql`: finds customers who don't have exactly 7 orders
- `customer_59_detail.sql`: the one customer who doesn't
- `best_selling_tracks.sql`: the 10 best-selling tracks
- `catalogue_coverage.sql`: how many different tracks were ever bought
- `usa_top_genres.sql`: top 5 genres by units sold in the USA
- `genre_share_usa_vs_world.sql`: total USA units, and total Rock units worldwide
- `tracks_per_genre.sql`: number of tracks per genre, using a `LEFT JOIN`
- `employee_managers.sql`: each employee next to their manager, using a self-join

## Findings
- Helena Holý (Czech Republic) is the top customer at $49.62, followed by Richard Cunningham (USA, $47.62), Luis Rojas (Chile, $46.62) and Hugh O'Reilly (Ireland) and Ladislav Kovács (Hungary), tied at $45.62.
- There are no real repeat-customer groups. All 59 customers have 6 or 7 orders, and only Puja Srivastava (India) has 6, with $36.64 spent. What varies between customers is how much they spend, not how often they buy.
- Spending is very even. The top 10 customers sit between $42.62 and $49.62, with no single big spender.
- There are no real best sellers. The top 10 tracks all sold exactly 2 copies.
- Sales are thinly spread across the catalogue. 1,984 of 3,503 tracks were bought, so 1,519 (about 43%) were never bought. 1,728 tracks sold once and 256 sold twice, which adds up to the 2,240 units sold in total.
- Rock is still the top genre in the USA, but it is a smaller share of USA purchases than elsewhere: 157 of 494 units (31.8%), compared with 38.8% in the rest of the world. Latin (91 units, about 18%) and Metal (64 units, about 13%) are the next two.
- Chinook has an employee hierarchy with Andrew Adams (General Manager) at the top. He is the only person with no manager.

## Things to be careful about
- The "top 10 customers" list has ties at 9th and 10th place ($42.62), so `LIMIT 10` could silently cut off someone with the same total.
- The "best-selling tracks" list is 10 tracks picked from a larger group tied at 2 copies, so it isn't a ranking.
- Customers could share a name, so I grouped by customer ID as well as name.

## What I learned
- A `JOIN` is a look-up: a purchase only stores a track number, and the track table says what that number is.
- A `LEFT JOIN` keeps rows that have no match, where a plain `JOIN` drops them. It's how you find what's missing.
- A self-join uses the same table twice under two nicknames, so an ID that points to another row (like `reports_to`) can be turned into a name.
- If a column name exists in more than one table, it needs a table nickname on both sides, or Postgres reports it as ambiguous.
- Predicting a result by doing a quick sum first (59 customers × 7 orders is 413, but there are 412 invoices) helps explain a result instead of just reading it.

## Why it matters
Chinook's customers are very alike: they order about as often as each other and spend similar amounts, so segmenting them by order count wouldn't work. Sales are also spread so thinly that a "best sellers" list is meaningless, and nearly half of the catalogue was never bought. A real analyst would report these findings, rather than force a ranking out of ties.
