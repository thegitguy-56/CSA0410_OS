# Task 2 – OS types for seven environments
|Environment|Recommended OS type|Alternative considered and decision
|---|---|---|
|Train control|Embedded hard real-time OS (RTOS)|Soft real-time permits occasional late results. One missed brake deadline is unacceptable.
|Platform display|Embedded Linux with soft timing targets|A hard RTOS adds validation work for a screen that can tolerate a late refresh. Cache notices locally and mark stale information.
|Ticket kiosk|Locked-down embedded Linux|A full desktop supports touch but adds general applications and maintenance. The kiosk needs one sales interface and controlled recovery.
|Staff handheld|Mobile OS such as Android|A desktop assumes more power and screen space. Mobile sleep, app isolation and managed updates fit a shift.
|Control room|Two or more clustered Linux servers|A standalone mainframe can handle many transactions but leaves one machine-level failure domain. A standby can take over while its partner is repaired.
|CCTV analytics|Multiprocessor Linux using symmetric multiprocessing (SMP)|With SMP the scheduler can distribute busy camera streams across cores. Fixed roles in asymmetric multiprocessing can leave one core overloaded while another idles.
|Inter-line link|Distributed services on gateway servers|One central process makes partner lines dependent on a single connection. Local gateways can queue, authenticate and retry messages.
## Mainframe or failover cluster?
For a cluster, replicate the database, monitor the active node and fence a failed node before promoting the standby. Fencing prevents two writers. Failover in seconds is a target to test, including client reconnection. Dedicated power and network paths reduce shared failures. A mainframe can have redundant components and high throughput, but loss of the entire machine still needs external recovery.
For W independent jobs and p processors, ideal time is O(W/p) plus serial work, I/O and coordination. An active standby improves availability but adds little normal write throughput. A mainframe pools RAM in one machine. Two full replicas each need space for the data, about 2M for a dataset of size M, plus working memory. Compare mainframe purchase and support costs with the cluster’s extra nodes, networking and operating effort before choosing.

## Executed demonstration

Run `python3 workers.py`.

![Output](demonstration.png)
