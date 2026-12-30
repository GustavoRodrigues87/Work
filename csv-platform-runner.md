[← Portfolio](README.md)

# CSV Platform Runner

Python · Shell · Google Sheets · MySQL

This command-line tool turns spreadsheet edits into a reviewable import plan. Operators compare proposed changes with stored records and verify the database after applying updates.

## Fictional example

A fictional service code appears as `00017` in a sheet. Converting it to a number yields `17`, which can make an update look like a new record. The runner reads sheet values as text.

## What makes an import reviewable?

Check required columns and unique keys, then compare proposed inserts and updates with the intended edits. Preview the plan before execution. Afterward, query the affected keys and compare the stored values with the original sheet.
