# Task 9 – Memory hierarchy and I/O
|Level|Illustrative access time|Typical capacity and metro use
|---|---|---|
|Registers|Around one CPU cycle, often below 1 ns|Hundreds of bytes to a few KB per core. Hold the current sensor value.
|CPU cache|About 1–30 ns|Tens of KB to tens of MB. Reuse frequently accessed instructions and timetable entries.
|Main memory|About 50–150 ns|GB to hundreds of GB on a server. Hold live timetables, camera buffers and recent transactions.
|SSD|About 50–200 µs for a small random read|Hundreds of GB to several TB. Keep the durable timetable and transaction journal.
|Hard disk|About 5–15 ms for a random read|Several TB per drive. Store large sequential CCTV recordings.
|Network storage|Sub-ms to tens of ms or more|TB to PB across servers. Replicate records and archive footage. Delay depends on the link and backend.
## Put each workload near the right device
Keep current brake readings in preallocated RAM. Use sensor interrupts for new events and small register reads for control. Keep active timetable entries in RAM with a version number and refresh them after changes. Journal smart-card transactions on durable storage before acknowledging payment. Protect records and reconcile retries by transaction ID. For CCTV, let the camera or NIC use DMA to fill RAM buffers and the storage controller transfer blocks to disk.
Programmed I/O makes the CPU check and move data. Interrupt-driven I/O wakes the CPU when a device needs attention. DMA lets a controller transfer a block after CPU setup, usually signalling block completion. It suits continuous video.
## Computed average access times
![Command output](results.png)
In case A the cache contributes 0.900 ns, memory contributes 9.900 ns and SSD contributes 100.000 ns. Only 0.1% of lookups reach the SSD, but its high latency dominates. Starting from A, raising cache hits by one percentage point saves 10.980 ns. Raising conditional memory hits by 0.1 percentage point saves 9.990 ns. The cache change wins by 0.990 ns for these inputs. The first three lines match the assignment.
## Alternative – interrupt for each four-byte word
For decimal 2 GB, 2,000,000,000 / 4 = 500,000,000 interrupts. At 2 µs each this costs 1,000 CPU-seconds, or 16 min 40 s. For 2 GiB the corresponding cost is 1,073.74 CPU-seconds. With 1 MiB DMA blocks, decimal 2 GB takes 1,908 blocks and about that many completions under a one-interrupt-per-block model. Streaming needs no entire-file buffer. Two 1 MiB buffers let one fill as the other drains. Word I/O still needs a queue if disk writes lag. CPU notifications scale as O(n/4) versus O(n/B) for B-byte blocks, with O(B) buffer space for fixed-depth DMA.
## Completed program
Source: [access.c](access.c)
