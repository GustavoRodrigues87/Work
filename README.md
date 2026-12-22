# Gustavo Rodrigues

**Healthcare technology · SQL · Data quality**

At Wheel, I work with healthcare configuration data. I use SQL to reconcile records across related tables and prepare spreadsheets that teams can review. I check for missing records, duplicate rows and identifiers that change when a spreadsheet interprets them as numbers.

## SQL demonstration | Building a reading list

A book can have several authors and several subjects. Joining both lists directly can repeat the same book many times. My [standalone SQLite example](example.sql) groups each relationship separately before joining the results.

| Book | Catalog code | Authors | Subjects |
| --- | --- | --- | --- |
| The Glass Orchard | 00017 | Aster, Rowan | Art, Nature |
| Maps of Rain | 00042 | Linden | |

The first book appears once, even with two authors and two subjects. The second stays visible despite having no subject. Both catalog codes retain their leading zeros.

Run the example locally with SQLite installed.

```sh
sqlite3 -header -column :memory: < example.sql
```

All sample records are fictional. I wrote this example for the portfolio.

[View the page source](index.html) · [GitHub profile](https://github.com/GustavoRodrigues87)
