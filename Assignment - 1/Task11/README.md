# Task 11 – Recommended operating-system plan
|Environment and structure|Services, protection and I/O|Main risk and response
|---|---|---|
|Train – hard RTOS, microkernel|Fixed-priority control, protected tasks, sensor interrupts, bounded actuator writes and watchdog.|A stalled driver can hide a hazard. Use independent monitoring and test the entire 5 ms path.
|Display – modular embedded Linux|Single display app, local cache, read-only system image and event-driven graphics.|Old notices can mislead. Show update time and an explicit stale state.
|Kiosk – modular embedded Linux|Touch and card I/O, isolated payment process and durable transaction journal.|A retry could charge twice. Reuse the transaction ID and reconcile after restart.
|Handheld – Android on Linux|Sandboxed staff app, screen lock, sleep modes and queued radio sync.|The battery or link can fail mid-shift. Test a 10-hour shift with realistic radio use.
|Control room – clustered modular Linux|Replicated records, access roles, audit logs, disk and network DMA, quorum and fencing.|Shared power or storage can defeat failover. Separate failure domains and practise takeover.
|CCTV – SMP modular Linux|Pooled workers, DMA buffers, bounded queues and restricted recording access.|Bursts can fill disk or RAM. Monitor queue depth and apply a defined frame-retention policy.
|Inter-line – distributed gateways on Linux|Authenticated network I/O, durable message queues and duplicate checks.|Old or repeated messages can corrupt a view. Carry source, sequence and expiry on each update.
## What changes at five lines?
At three lines the system grows to 45 stations, 130 trains and 2,400 cameras. At the same camera rate, the CCTV input is four times the original, so scale ingest workers, disks and links together. At five interchanging lines, keep train control local. Give each line a gateway and share a replicated passenger-record service with unique transaction IDs and clear write ownership. Test the loss of a whole line, not just one server.
Task 9 gives a reason to cache the timetable: the rare SSD access contributed 100 ns of the 110.8 ns model average. Task 10 gives a reason to reuse CCTV workers: starting and collecting 1,000 empty child processes took 0.355 s in the median run. Neither test measures an actual train, camera load or cluster takeover.
## Alternative – one configurable RTOS family
A shared family can reuse training, build tools and update packaging. Keep separate approved profiles for the brake unit, display and kiosk. Install only required drivers and services on the smallest unit. RAM is the kernel plus that profile’s stacks, buffers and services. For 130 trains a rollout still needs 130 device checks, O(n), even if the base image is built once. A shared faulty update could affect every role. Stage updates by role and depot, keep a known-good image, and test rollback. Retain the dedicated train configuration and choose Linux where payment or graphics support is stronger.

## Executed demonstration

Run `python3 capacity.py`.

![Output](demonstration.png)
