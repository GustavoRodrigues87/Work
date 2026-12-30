# Gustavo Rodrigues

**Healthcare technology · SQL · Data quality**

At Wheel, I work with healthcare configuration data. I use SQL to reconcile records across related tables and prepare spreadsheets that teams can review. I check for missing records, duplicate rows and identifiers that change when a spreadsheet interprets them as numbers.

## Tools I help develop and maintain

These are team projects at Wheel. Each overview includes a fictional example and a practical check for reviewing changes. The implementation and client data stay private.

| Project | What it does | Technologies |
| --- | --- | --- |
| [Client Management Tool](client-management-tool.md) | Teams use this web app to create client profiles, manage shared settings and investigate webhook deliveries. | Next.js · React · TypeScript |
| [Workflow Engine](workflow-engine.md) | This service tracks work across multiple steps. I contribute to workflow templates, including intake and refill flows, and maintain environment-specific settings. | TypeScript · NestJS · PostgreSQL · Kafka |
| [Horizon CSV Runner](horizon-csv-runner.md) | This command-line tool turns spreadsheet edits into a reviewable import plan. Operators compare proposed changes with stored records and verify the database after applying updates. | Python · Shell · Google Sheets · MySQL |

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
