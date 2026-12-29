# Task 12 – Driverless trains and cloud ticketing
## A. Impact on the original plan
Driverless operation adds localisation, movement authority, automated driving and radio supervision. The train gains safety tasks that can compete for CPU and I/O. A delayed or lost radio message must have a defined outcome. The mobile ticketing app adds untrusted phones and public network requests. Shared cloud analytics adds new users of passenger data, including partner lines.
## B. Can the original design handle the change?
The local brake RTOS and clustered control room remain useful. The old design did not allocate time for autonomous driving or specify a safe response to lost movement authority. It also assumed a smaller trust boundary around fare records. A private server login alone cannot enforce which partner can read each cloud record. A cloud round trip has no guaranteed 5 ms bound.
## C. Revised design
|Part|Decision|What changes
|---|---|---|
|On-board train|Redesign|Use a qualified real-time safety partition for sensing, movement authority and braking. Reserve CPU, memory and I/O time. Isolate passenger services with hardware protection or a qualified partitioning hypervisor.
|Radio and control room|Modify|Authenticate, sequence and expire movement messages. Keep the last valid authority locally. When authority expires or required input becomes invalid, restrict movement and enter the approved safe state. Replicate the supervisory service.
|Ticketing and passenger data|Redesign|Use a mobile app with scoped credentials and a cloud ticket API. Keep a durable transaction ledger, deduplicate payment retries and isolate each partner’s access. Send minimised, pseudonymised events to separate analytics workers.
|Displays, staff and CCTV|Retain with interface changes|Use authorised status feeds and versioned messages. Keep cached notices and local recording during a cloud outage. Restrict staff queries to their line and role.
## D. Evidence and defence
Keep the 5 ms decision aboard the train. Task 8 shows that 5 ms polling could consume the entire deadline before braking even starts. Task 9 shows why caching helps routine lookups, but cached movement authority needs an explicit expiry. Task 10 shows that creating processes adds variable overhead, so prestart safety tasks and allocate their memory before service.
Partitioning adds integration work, and cloud replication adds cost and consistency choices. The benefit is that an analytics backlog or partner outage cannot consume the brake task’s reserved budget. Before service, test worst-case end-to-end hazard response under full load, radio loss and stale messages, control-room failover, duplicate payments, and denial of cross-line data access. Record maximum latency and recovery time on the target systems.

## Executed demonstration

Run `python3 tickets.py`.

![Output](demonstration.png)
