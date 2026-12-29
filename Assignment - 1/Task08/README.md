# Task 8 – CPU modes, interrupts and memory protection
|Mechanism|What happens in the metro system
|---|---|
|User and kernel mode|Hardware records the current privilege level. An ordinary application runs in user mode. A controlled entry into the kernel permits privileged work.
|Privileged instructions|Only privileged code may change page tables, disable interrupts or halt a CPU. An attempted privileged operation by a user process causes a protection fault.
|Interrupt|A sensor raises an asynchronous signal. The CPU enters its handler and the RTOS wakes the brake task. Long-running work must stay outside the handler.
|Trap|A running instruction causes a synchronous entry, for example a system call. A protection fault also enters the kernel synchronously.
|Timer interrupt|A timer wakes scheduled work and lets the OS regain control from a CPU-bound task. Priority and bounded blocking determine when the brake task runs.
|Memory protection|With base and limit registers, hardware checks that an offset is below the limit before adding the base. With paging, each process sees only permitted pages. A read of another process’s private page faults.
If an ordinary display or diagnostic program could mask interrupts, the train might miss a hazard signal. If it could halt the CPU, the controller could stop processing entirely. Restrict these instructions and use an independent watchdog to trigger a defined safe state after controller failure.
## Polling versus an interrupt
A sensor change just after a 5 ms poll waits almost 5 ms for the next check, even before scheduling or brake work. At 200 checks per second, a check taking c microseconds uses 200c microseconds of CPU time per second. Busy-waiting can occupy an entire core. Sleeping between checks saves energy but introduces wake-up delay. With the question’s illustrative 20 µs interrupt latency, 4.98 ms of the 5 ms budget remains for all other work. An average or example latency is insufficient to certify a worst-case bound.
Over a duration T, polling does O(T / interval) checks. Interrupt handling does O(e) work for e events, assuming fixed handler cost. Both can use O(1) handler state. Bound event bursts and include interrupt masking in the timing test.

## Executed demonstration

Run `python3 polling.py`.

![Output](demonstration.png)
