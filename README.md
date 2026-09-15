# Week 1: Chinook Data Exploration Report

## Problem
Before doing any deeper analysis on a new database, I wanted to understand what I'm actually working with — how big each table is, what range of values the key numbers fall into, and whether there are any obvious data-quality issues I'd need to account for later. This is the Chinook sample database (a fictional digital music store), and this report is my first pass at profiling it using PostgreSQL.

## Approach
I used basic SQL — `COUNT`, `MIN`, `MAX`, `AVG`, and `NULL` checks — to answer three questions:
1. How many rows are in each table?
2. What's the range (min/max/average) of the key numeric and date columns?
3. Are there any obvious data-quality issues — missing values, duplicates, anything that looks off?

## SQL

```sql
SELECT COUNT(*) AS total_tracks FROM track;
SELECT COUNT(*) AS total_employees FROM employee;
SELECT COUNT(*) AS total_albums FROM album;
SELECT COUNT(*) AS total_artists FROM artist;
SELECT COUNT(*) AS total_customers FROM customer;
SELECT COUNT(*) AS total_genres FROM genre;
SELECT COUNT(*) AS total_invoices FROM invoice;
SELECT COUNT(*) AS total_invoice_lines FROM invoice_line;
SELECT COUNT(*) AS total_media_types FROM media_type;
SELECT COUNT(*) AS total_playlists FROM playlist;
SELECT COUNT(*) AS total_playlist_tracks FROM playlist_track;

SELECT MIN(total) AS min_invoice, MAX(total) AS max_invoice, AVG(total) AS avg_invoice
FROM invoice;

SELECT MIN(invoice_date) AS earliest_invoice, MAX(invoice_date) AS latest_invoice
FROM invoice;

SELECT MIN(bytes) AS smallest_file, MAX(bytes) AS largest_file
FROM track;

SELECT MIN(unit_price) AS cheapest_track, MAX(unit_price) AS priciest_track
FROM track;

SELECT AVG(milliseconds) AS avg_track_length_ms
FROM track;

SELECT COUNT(*) AS total_tracks, COUNT(composer) AS tracks_with_composer
FROM track;

SELECT COUNT(*) AS total_customers, COUNT(phone) AS with_phone,
       COUNT(fax) AS with_fax, COUNT(company) AS with_company
FROM customer;

SELECT name, COUNT(*)
FROM playlist
GROUP BY name
HAVING COUNT(*) > 1;

```

## Findings

**Table sizes**
`track: 3,503`
`playlist_track: 8,715`
`invoice_line: 2,240`
`invoice: 412`
`album: 347`
`artist: 275`
`genre: 25`
`customer: 59`
`playlist: 18`
`employee: 8`
`media_type: 5`

**Ranges**
Track prices: $0.99 – $1.99, only two price points exist — no continuous pricing
Track length: averages around 6.5 minutes
Track file size: ~38KB to ~1GB, a huge spread depending on media type
Invoice totals: $0.99 – $25.86, averaging around $5.65
Invoice dates: 1 Jan 2021 – 22 Dec 2025, so the dataset covers just under 5 years

**Data-quality issues**
Missing composers: 977 out of 3,503 tracks (about 28%) have no composer listed
Duplicate playlist names: several playlists share the exact same name (e.g. "Music", "Movies", "TV Shows", "Audiobooks" each appear twice) — worth checking playlist_id if I ever need to tell them apart
Sparse contact fields: of 59 customers, 58 have a phone number, but only 12 have a fax number and 10 have a company listed — phone is essentially required in practice, fax and company are mostly unused

## Why it matters
Knowing this upfront means I will be less likely to be caught out later — if I ever aggregate by composer, I need to account for the ~28% with no value, and the duplicate playlist names mean I can't safely treat playlist name as a unique identifier. It's also a reminder that "real" data is rarely clean, even in a sample database designed for practice.

