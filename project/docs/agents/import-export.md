# Import and export

Read this before rows leave {{NAME}} as a file or come in from one. The shape is the one of mishka_commerce
(`mishka_commerce/lib/mishka_commerce/io/`, its ADRs 0110 to 0112).

<!-- FIT: the lists that can go out and come in, and where each is mapped -->

## The parts

| Part | What it does |
|---|---|
| a run | a row with its states and its jobs: asked, taken under a lock, given up, done |
| a map of a list | one module a list: its key, label, permissions (those of the page), columns, what a row is found by, the query and the rows. With `find/2` and `write/3` it can be brought in too |
| cells | what a cell is, and whether it changed |
| the file | kept in parts, and opened only by who asked for it |
| the formats and the sources | plugin kinds with a contract and a test case each |

## A new list

1. A module for its map, and a line in the list of maps, in the order an empty site takes them in.
2. The button and the window on its page.
3. A test that takes rows out and brings them back: nothing may change. Compare the two files cell by cell; a count of rows
   sees nothing of a lost order.

## What must stay true

1. **A map writes through the actions of the pages**, with the person's own rights, never the system's.
2. What went out comes back unchanged and writes nothing. A cell is compared with what the record would write now.
3. A column that is not in the file is left alone. An empty cell clears.
4. A sentence of a problem names what was typed and what would be right. It is never an error of Ash.
5. An address in a file is only opened through the core's `SafeFetch`, and before the transaction of its row: a map names the
   addresses of its rows, so no slow server holds a lock.
6. Nothing of a row goes into a log, an event or telemetry.
7. Memory does not grow with the file: no `Enum.to_list/1` of its rows. What is left for later keeps the numbers of the rows that
   wait, not the rows.
8. A text that a spreadsheet would run as a formula gets one apostrophe before it, and the reader takes exactly one off again.
9. The day in the name of a file is the one of the site's clock, not of UTC.

## Measured (mishka_commerce, 2026-12-24)

100,000 rows out took 31 s with flat memory; new rows in took 37 to 101 ms each, 9 to 16 ms of it in the database. So the time of
an import is spent in the actions around the queries: look there first, not at the SQL. `Ash.stream!` reads as many rows at a time as
the action's largest page has, whatever `batch_size` says.
