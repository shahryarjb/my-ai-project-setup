# Performance

1. **Measure first.** Name the number that is too slow and how it is measured. Fix the biggest cause, and keep a change only when
   the number is clearly better and every test passes. The PR has both numbers.
2. **Count the queries a change adds.** A list page costs the same number for ten rows and for a thousand. Load what a row needs with
   the list, never one row at a time.
3. **Bound what is read.** Every read that can grow has a limit or a page. A sum over many rows is worked out in the database.
4. **A process many callers ask is a queue**: [processes.md](processes.md).
5. **Slow work leaves the request.** A call to the outside, a file or a mail is a job; the person sees that it is under way.
6. **A cache comes last**, after the query is right, and with it the line that says what clears it.

Not when: code that runs once a day on few rows. There the plain version stays.
